import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'app_constant.dart';
import 'user_service.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _userService = UserService();
  bool _isLoading = false;

  void _handleSendResetLink() async {
    if (_isLoading) return;
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      final emailExists = await _userService.checkEmailExists(_emailController.text);
      setState(() => _isLoading = false);
      
      if (!mounted) return;

      if (emailExists) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: AppConstant.SURFACE_COLOR,
            title: Text('Success', style: GoogleFonts.poppins(color: AppConstant.TEXT_PRIMARY)),
            content: Text(
              'If an account with that email exists, a password reset link has been sent.',
              style: GoogleFonts.poppins(color: AppConstant.TEXT_SECONDARY),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pop();
                },
                child: Text('OK', style: GoogleFonts.poppins(color: AppConstant.SECONDARY_COLOR)),
              ),
            ],
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No account found with this email.'),
            backgroundColor: AppConstant.ERROR_COLOR,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reset Password', style: GoogleFonts.poppins(color: AppConstant.TEXT_PRIMARY)),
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
              const SizedBox(height: 20),
              const Icon(Icons.lock_reset, size: 80, color: AppConstant.SECONDARY_COLOR),
              const SizedBox(height: AppConstant.PADDING_MEDIUM),
              Text(
                'Forgot Your Password?',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: AppConstant.FONT_HEADLINE,
                  fontWeight: FontWeight.bold,
                  color: AppConstant.TEXT_PRIMARY,
                ),
              ),
              const SizedBox(height: AppConstant.PADDING_SMALL),
              Text(
                'Enter your email address and we will send you a link to reset your password.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: AppConstant.FONT_SUBTITLE,
                  color: AppConstant.TEXT_SECONDARY,
                ),
              ),
              const SizedBox(height: AppConstant.PADDING_LARGE * 2),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                style: const TextStyle(color: AppConstant.TEXT_PRIMARY),
                decoration: InputDecoration(
                  labelText: 'Email',
                  labelStyle: const TextStyle(color: AppConstant.TEXT_SECONDARY),
                  prefixIcon: const Icon(Icons.email, color: AppConstant.TEXT_SECONDARY),
                  filled: true,
                  fillColor: AppConstant.SURFACE_COLOR,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || !value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppConstant.PADDING_LARGE),
              ElevatedButton(
                onPressed: _isLoading ? null : _handleSendResetLink,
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
                        'Send Reset Link',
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
}