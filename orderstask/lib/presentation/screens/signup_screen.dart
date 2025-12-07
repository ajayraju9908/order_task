


import 'package:flutter/material.dart';
import 'package:orderstask/core/constants/app_colors.dart';
import 'package:orderstask/core/constants/strings.dart';
import 'package:orderstask/presentation/providers/auth_provider.dart';
import 'package:provider/provider.dart';

import 'order_list_screen.dart';
import 'login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;
    final isPortrait = mediaQuery.orientation == Orientation.portrait;
    
    // Calculate responsive values
    final paddingValue = isPortrait 
        ? screenHeight * 0.02 
        : screenWidth * 0.02;  
    
    final buttonHeight = isPortrait
        ? screenHeight * 0.065  
        : screenHeight * 0.08;  
    
    final buttonFontSize = isPortrait
        ? screenHeight * 0.02   
        : screenHeight * 0.025; 
    
    final textFontSize = isPortrait
        ? screenHeight * 0.018  
        : screenHeight * 0.022; 
    
    final titleFontSize = isPortrait
        ? screenHeight * 0.03   
        : screenHeight * 0.035; 
    
    final subtitleFontSize = isPortrait
        ? screenHeight * 0.019 
        : screenHeight * 0.023; 
    
    final inputBorderRadius = BorderRadius.circular(isPortrait 
        ? screenHeight * 0.012  
        : screenHeight * 0.015); 
    
    final inputContentPadding = EdgeInsets.symmetric(
      horizontal: screenWidth * 0.04,
      vertical: screenHeight * 0.02,
    );

    // Auto navigate if already logged in
    if (authProvider.isLoggedIn) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const OrderListScreen()),
        );
      });
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.05,  
              vertical: isPortrait 
                  ? screenHeight * 0.02  
                  : screenHeight * 0.01, 
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back Button
                  IconButton(
                    icon: Icon(
                      Icons.arrow_back,
                      size: isPortrait 
                          ? screenHeight * 0.03  
                          : screenHeight * 0.035, 
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  
                  SizedBox(height: screenHeight * 0.02), 
                  
                  // Title
                  Text(
                    AppStrings.createAccount,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: titleFontSize,
                    ),
                  ),
                  
                  SizedBox(height: screenHeight * 0.01), 
                  
                  // Subtitle
                  Text(
                    AppStrings.signUpToManageYourOrders,
                    style: TextStyle(
                      fontSize: subtitleFontSize,
                      color: AppColors.textGrey,
                    ),
                  ),
                  
                  SizedBox(height: screenHeight * 0.04), 

                  // Name Field
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: AppStrings.fullName,
                      prefixIcon: Icon(
                        Icons.person,
                        size: isPortrait 
                            ? screenHeight * 0.025  
                            : screenHeight * 0.03,   
                      ),
                      border: OutlineInputBorder(
                        borderRadius: inputBorderRadius,
                      ),
                      contentPadding: inputContentPadding,
                    ),
                    validator: (value) => value == null || value.isEmpty
                        ? AppStrings.enterYourFullName
                        : null,
                  ),
                  
                  SizedBox(height: screenHeight * 0.025), 

                  // Email Field
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: AppStrings.emailLabel,
                      prefixIcon: Icon(
                        Icons.email,
                        size: isPortrait 
                            ? screenHeight * 0.025  
                            : screenHeight * 0.03,   
                      ),
                      border: OutlineInputBorder(
                        borderRadius: inputBorderRadius,
                      ),
                      contentPadding: inputContentPadding,
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return AppStrings.enterEmail;
                      if (!value.contains('@'))
                        return AppStrings.invalidEmailFormat;
                      return null;
                    },
                  ),
                  
                  SizedBox(height: screenHeight * 0.025), 

                  // Password Field
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: AppStrings.passwordLabel,
                      prefixIcon: Icon(
                        Icons.lock,
                        size: isPortrait 
                            ? screenHeight * 0.025  
                            : screenHeight * 0.03,   
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                          size: isPortrait 
                              ? screenHeight * 0.025  
                              : screenHeight * 0.03,   
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                      border: OutlineInputBorder(
                        borderRadius: inputBorderRadius,
                      ),
                      contentPadding: inputContentPadding,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return AppStrings.enterPassword;
                      if (value.length < 6) return AppStrings.passwordMinLength;
                      return null;
                    },
                  ),
                  
                  SizedBox(height: screenHeight * 0.025), 

                  // Confirm Password Field
                  TextFormField(
                    controller: _confirmPasswordController,
                    obscureText: _obscureConfirmPassword,
                    decoration: InputDecoration(
                      labelText: AppStrings.confirmPassword,
                      prefixIcon: Icon(
                        Icons.lock_outline,
                        size: isPortrait 
                            ? screenHeight * 0.025  
                            : screenHeight * 0.03,   
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureConfirmPassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                          size: isPortrait 
                              ? screenHeight * 0.025  
                              : screenHeight * 0.03,   
                        ),
                        onPressed: () {
                          setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          });
                        },
                      ),
                      border: OutlineInputBorder(
                        borderRadius: inputBorderRadius,
                      ),
                      contentPadding: inputContentPadding,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return AppStrings.confirmPasswordError;
                      if (value != _passwordController.text)
                        return AppStrings.passwordsDoNotMatch;
                      return null;
                    },
                  ),
                  
                  SizedBox(height: screenHeight * 0.035), 

                  // Error Message
                  if (authProvider.error != null)
                    Padding(
                      padding: EdgeInsets.only(bottom: screenHeight * 0.02),
                      child: Text(
                        authProvider.error!,
                        style: TextStyle(
                          color: AppColors.textRed,
                          fontSize: textFontSize,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),

                  // Sign Up Button
                  SizedBox(
                    width: double.infinity,
                    height: buttonHeight,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.buttonBlue,
                        foregroundColor: AppColors.textWhite,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(isPortrait 
                              ? screenHeight * 0.01  
                              : screenHeight * 0.012), 
                        ),
                      ),
                      onPressed: authProvider.isLoading
                          ? null
                          : () async {
                              if (_formKey.currentState!.validate()) {
                                await authProvider.signUp(
                                  _emailController.text,
                                  _passwordController.text,
                                  _nameController.text,
                                );
                              }
                            },
                      child: authProvider.isLoading
                          ? CircularProgressIndicator(
                              color: AppColors.white,
                              strokeWidth: 2.5,
                            )
                          : Text(
                              AppStrings.signUp,
                              style: TextStyle(
                                fontSize: buttonFontSize,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                  
                  SizedBox(height: screenHeight * 0.03), 

                  // Sign In Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppStrings.alreadyHaveAccount,
                        style: TextStyle(
                          color: AppColors.textGrey,
                          fontSize: textFontSize,
                        ),
                      ),
                      SizedBox(width: screenWidth * 0.01), 
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginScreen(),
                            ),
                          );
                        },
                        child: Text(
                          AppStrings.signIn,
                          style: TextStyle(
                            fontSize: textFontSize,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}