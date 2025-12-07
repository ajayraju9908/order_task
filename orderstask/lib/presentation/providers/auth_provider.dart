import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AuthProvider with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => _user != null;

  AuthProvider() {
    _auth.authStateChanges().listen((User? user) {
      _user = user;
      notifyListeners();
    });
  }

  // LOGIN METHOD
  Future<void> login(String email, String password) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      // Show success toast
      _showToast('Login successful!', Colors.green);
    } on FirebaseAuthException catch (e) {
      print("FirebaseAuthException: ${e.code} - ${e.message}");
      _error = _getErrorMessage(e);
      _showToast(_error!, Colors.red); // Show error toast
    } catch (e) {
      print("General error: $e");
      _error = 'An unexpected error occurred. Please try again.';
      _showToast(_error!, Colors.red); // Show error toast
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // SIGN UP METHOD
  Future<void> signUp(String email, String password, String name) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      // Create user in Firebase Auth
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      // Update user display name
      await userCredential.user?.updateDisplayName(name);

      // Store additional user info in Firestore (optional)
      await _storeUserData(userCredential.user!.uid, email, name);

      // Show success toast
      _showToast('Account created successfully!', Colors.green);

      
    } on FirebaseAuthException catch (e) {
      print("FirebaseAuthException (signup): ${e.code} - ${e.message}");
      _error = _getSignUpErrorMessage(e);
      _showToast(_error!, Colors.red); // Show error toast
    } catch (e) {
      print("General error (signup): $e");
      _error = 'An unexpected error occurred during sign up';
      _showToast(_error!, Colors.red); // Show error toast
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _storeUserData(String uid, String email, String name) async {
    await FirebaseFirestore.instance.collection('users').doc(uid).set({
      'email': email,
      'name': name,
      'createdAt': DateTime.now(),
    });
  }

  Future<void> logout() async {
    await _auth.signOut();
    _showToast('Logged out successfully', Colors.red);
  }

  // Helper method to show toast messages
  void _showToast(String message, Color backgroundColor) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 2,
      backgroundColor: backgroundColor,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  String _getErrorMessage(FirebaseAuthException e) {
    print("Error code: ${e.code}");
    print("Error message: ${e.message}");

    switch (e.code) {
      case 'invalid-credential':
        return 'Invalid email or password. Please try again.';
      case 'invalid-email':
        return 'Invalid email format. Please check your email.';
      case 'user-disabled':
        return 'This account has been disabled. Contact support.';
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'network-request-failed':
        return 'Network error. Please check your connection.';
      case 'internal-error':
        return 'Internal server error. Please try again.';
      default:
        return 'Login failed: ${e.message ?? "Unknown error"}';
    }
  }

  String _getSignUpErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'This email is already registered. Try logging in.';
      case 'invalid-email':
        return 'Invalid email format. Please enter a valid email.';
      case 'operation-not-allowed':
        return 'Email/password sign-up is not enabled. Contact support.';
      case 'weak-password':
        return 'Password is too weak. Use at least 6 characters.';
      case 'network-request-failed':
        return 'Network error. Please check your connection.';
      default:
        return 'Sign up failed: ${e.message ?? "Unknown error"}';
    }
  }
}
