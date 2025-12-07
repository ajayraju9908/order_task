
import 'package:flutter/material.dart';
import 'package:orderstask/core/constants/app_colors.dart';
import 'package:orderstask/core/constants/strings.dart';
import 'package:orderstask/presentation/providers/auth_provider.dart';
import 'package:orderstask/presentation/screens/login_screen.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.user;
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;
    final isPortrait = mediaQuery.orientation == Orientation.portrait;
    
    // Calculate responsive values
    final avatarRadius = isPortrait
        ? screenHeight * 0.08  // 8% of screen height
        : screenHeight * 0.1;  // 10% of screen height
    
    final titleFontSize = isPortrait
        ? screenHeight * 0.024  // 2.4% of screen height
        : screenHeight * 0.028; // 2.8% of screen height
    
    final textFontSize = isPortrait
        ? screenHeight * 0.02   // 2% of screen height
        : screenHeight * 0.024; // 2.4% of screen height
    
    final buttonFontSize = isPortrait
        ? screenHeight * 0.018  // 1.8% of screen height
        : screenHeight * 0.022; // 2.2% of screen height
    
    final buttonHeight = isPortrait
        ? screenHeight * 0.06   // 6% of screen height
        : screenHeight * 0.07;  // 7% of screen height

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: AppColors.iconWhite,
        ),
        backgroundColor: AppColors.greyBackground,
        title: Text(
          AppStrings.myProfile,
          style: TextStyle(
            color: AppColors.textWhite,
            fontWeight: FontWeight.bold,
            fontSize: titleFontSize,
          ),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            size: isPortrait ? screenHeight * 0.028 : screenHeight * 0.032,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: user == null
          ? Center(
              child: Text(
                AppStrings.noUserLoggedIn,
                style: TextStyle(
                  fontSize: textFontSize,
                  color: AppColors.textGrey,
                ),
              ),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.05,
                  vertical: screenHeight * 0.03,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Avatar
                    Center(
                      child: CircleAvatar(
                        radius: avatarRadius,
                        backgroundColor: AppColors.primaryBlue.shade100,
                        backgroundImage: user.photoURL != null
                            ? NetworkImage(user.photoURL!)
                            : null,
                        child: user.photoURL == null
                            ? Icon(
                                Icons.person,
                                size: avatarRadius * 1.2,
                                color: AppColors.primaryBlue,
                              )
                            : null,
                      ),
                    ),
                    
                    SizedBox(height: screenHeight * 0.04),
                    
                    // User Info Card
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(screenWidth * 0.05),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(screenHeight * 0.015),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Name
                          Row(
                            children: [
                              Icon(
                                Icons.person_outline,
                                color: AppColors.primaryBlue,
                                size: textFontSize * 1.5,
                              ),
                              SizedBox(width: screenWidth * 0.03),
                              Expanded(
                                child: Text(
                                  "${AppStrings.name}: ${user.displayName ?? AppStrings.notSet}",
                                  style: TextStyle(
                                    fontSize: textFontSize,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          
                          SizedBox(height: screenHeight * 0.02),
                          
                          Divider(
                            color: AppColors.grey300,
                            height: 1,
                          ),
                          
                          SizedBox(height: screenHeight * 0.02),
                          
                          // Email
                          Row(
                            children: [
                              Icon(
                                Icons.email_outlined,
                                color: AppColors.primaryBlue,
                                size: textFontSize * 1.5,
                              ),
                              SizedBox(width: screenWidth * 0.03),
                              Expanded(
                                child: Text(
                                  "${AppStrings.email}: ${user.email ?? AppStrings.dash}",
                                  style: TextStyle(
                                    fontSize: textFontSize,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    
                    SizedBox(height: screenHeight * 0.06),
                    
                    // Logout Button
                    Center(
                      child: SizedBox(
                        width: isPortrait ? screenWidth * 0.5 : screenWidth * 0.4,
                        height: buttonHeight,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.buttonRed,
                            foregroundColor: AppColors.textWhite,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                isPortrait 
                                    ? screenHeight * 0.01  // 1% of screen height
                                    : screenHeight * 0.012, // 1.2% of screen height
                              ),
                            ),
                            elevation: 4,
                            shadowColor: AppColors.buttonRed.withOpacity(0.3),
                          ),
                          onPressed: () async {
                            await authProvider.logout();
                            await Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginScreen(),
                              ),
                              (route) => false,
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.logout,
                                size: buttonFontSize * 1.3,
                              ),
                              SizedBox(width: screenWidth * 0.03),
                              Text(
                                AppStrings.logoutButton,
                                style: TextStyle(
                                  fontSize: buttonFontSize,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}