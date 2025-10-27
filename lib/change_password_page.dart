import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'app_constant.dart';
import 'user_service.dart';

class ChangePasswordPage extends StatefulWidget {
  final String userEmail;
  const ChangePasswordPage({super.key, required this.userEmail});

  @override
  _ChangePasswordPageState createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _userService = UserService();

  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isCurrentPasswordVisible = false;
  bool _isNewPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleChangePassword() async {
    if (_isLoading) return;
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final result = await _userService.changePassword(
        email: widget.userEmail,
        oldPassword: _currentPasswordController.text,
        newPassword: _newPasswordController.text,
      );

      setState(() => _isLoading = false);

      if (!mounted) return;

      if (result) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Password changed successfully!'),
            backgroundColor: AppConstant.SUCCESS_COLOR,
          ),
        );
        Navigator.of(context).pop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to change password. Please check your current password.'),
            backgroundColor: AppConstant.ERROR_COLOR,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Change Password', style: GoogleFonts.poppins(color: AppConstant.TEXT_PRIMARY)),
        backgroundColor: AppConstant.BACKGROUND_COLOR,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppConstant.TEXT_PRIMARY),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstant.PADDING_LARGE),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.lock_outline, size: 60, color: AppConstant.SECONDARY_COLOR),
              const SizedBox(height: AppConstant.PADDING_MEDIUM),
              Text(
                'Secure Your Account',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: AppConstant.FONT_HEADLINE,
                  fontWeight: FontWeight.bold,
                  color: AppConstant.TEXT_PRIMARY,
                ),
              ),
              const SizedBox(height: AppConstant.PADDING_SMALL),
              Text(
                'Enter your current and new password below.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(color: AppConstant.TEXT_SECONDARY),
              ),
              const SizedBox(height: AppConstant.PADDING_LARGE * 2),
              _buildPasswordField(
                controller: _currentPasswordController,
                label: 'Current Password',
                isVisible: _isCurrentPasswordVisible,
                onVisibilityToggle: () {
                  setState(() => _isCurrentPasswordVisible = !_isCurrentPasswordVisible);
                },
              ),
              const SizedBox(height: AppConstant.PADDING_MEDIUM),
              _buildPasswordField(
                controller: _newPasswordController,
                label: 'New Password',
                isVisible: _isNewPasswordVisible,
                onVisibilityToggle: () {
                  setState(() => _isNewPasswordVisible = !_isNewPasswordVisible);
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a new password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppConstant.PADDING_MEDIUM),
              _buildPasswordField(
                controller: _confirmPasswordController,
                label: 'Confirm New Password',
                isVisible: _isConfirmPasswordVisible,
                onVisibilityToggle: () {
                  setState(() => _isConfirmPasswordVisible = !_isConfirmPasswordVisible);
                },
                validator: (value) {
                  if (value != _newPasswordController.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppConstant.PADDING_LARGE * 2),
              ElevatedButton(
                onPressed: _isLoading ? null : _handleChangePassword,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstant.PRIMARY_COLOR,
                  padding: const EdgeInsets.symmetric(vertical: AppConstant.PADDING_MEDIUM),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
                  ),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                        'Update Password',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: AppConstant.FONT_SUBTITLE,
                          color: AppConstant.TEXT_PRIMARY,
                        ),
                      ),
              ),
            ].animate(interval: 100.ms).fadeIn(duration: 300.ms).slideY(begin: 0.2),
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required bool isVisible,
    required VoidCallback onVisibilityToggle,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: !isVisible,
      style: const TextStyle(color: AppConstant.TEXT_PRIMARY),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppConstant.TEXT_SECONDARY),
        prefixIcon: const Icon(Icons.lock, color: AppConstant.TEXT_SECONDARY),
        suffixIcon: IconButton(
          icon: Icon(
            isVisible ? Icons.visibility : Icons.visibility_off,
            color: AppConstant.TEXT_SECONDARY,
          ),
          onPressed: onVisibilityToggle,
        ),
        filled: true,
        fillColor: AppConstant.SURFACE_COLOR,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
          borderSide: BorderSide.none,
        ),
      ),
      validator: validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your $label';
            }
            return null;
          },
    );
  }
}