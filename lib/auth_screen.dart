import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'app_constant.dart';
import 'home_page.dart';
import 'user_service.dart';
import 'models.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final PageController _pageController = PageController();

  final _loginFormKey = GlobalKey<FormState>();
  final _signupFormKey = GlobalKey<FormState>();

  final _loginEmailController = TextEditingController();
  final _loginPasswordController = TextEditingController();

  final _signupNameController = TextEditingController();
  final _signupEmailController = TextEditingController();
  final _signupPasswordController = TextEditingController();

  bool _isPasswordVisibleLogin = false;
  bool _isPasswordVisibleSignup = false;
  bool _isLoading = false;

  final UserService _userService = UserService();

  void _handleLogin() async {
    if (_isLoading) return;
    if (_loginFormKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      final user = await _userService.login(
        _loginEmailController.text,
        _loginPasswordController.text,
      );
      setState(() => _isLoading = false);

      if (user != null && mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => HomePage(user: user)),
        );
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Invalid email or password.'),
            backgroundColor: AppConstant.ERROR_COLOR,
          ),
        );
      }
    }
  }

  void _handleSignup() async {
    if (_isLoading) return;
    if (_signupFormKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      final result = await _userService.signUp(
        fullName: _signupNameController.text,
        email: _signupEmailController.text,
        password: _signupPasswordController.text,
      );
      setState(() => _isLoading = false);

      if (result['user'] != null && mounted) {
        final User newUser = result['user'];
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => HomePage(user: newUser)),
        );
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['error'] ?? 'An unknown error occurred.'),
            backgroundColor: AppConstant.ERROR_COLOR,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _loginEmailController.dispose();
    _loginPasswordController.dispose();
    _signupNameController.dispose();
    _signupEmailController.dispose();
    _signupPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: PageView(
          controller: _pageController,
          children: [
            _buildAuthPage(isLogin: true),
            _buildAuthPage(isLogin: false),
          ],
        ),
      ),
    );
  }

  Widget _buildAuthPage({required bool isLogin}) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstant.PADDING_LARGE),
      child: Form(
        key: isLogin ? _loginFormKey : _signupFormKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * 0.1),
            const Icon(Icons.wallet, size: 80, color: AppConstant.SECONDARY_COLOR)
                .animate()
                .scale(duration: 500.ms),
            const SizedBox(height: AppConstant.PADDING_SMALL),
            Text(
              isLogin ? 'Welcome Back!' : 'Create Account',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: AppConstant.FONT_HEADLINE,
                fontWeight: FontWeight.bold,
                color: AppConstant.TEXT_PRIMARY,
              ),
            ),
            Text(
              isLogin ? 'Sign in to continue' : 'Join us to manage your finances',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: AppConstant.FONT_SUBTITLE,
                color: AppConstant.TEXT_SECONDARY,
              ),
            ),
            const SizedBox(height: AppConstant.PADDING_LARGE * 2),
            if (!isLogin)
              _buildTextFormField(
                controller: _signupNameController,
                label: 'Full Name',
                icon: Icons.person,
              ),
            if (!isLogin) const SizedBox(height: AppConstant.PADDING_MEDIUM),
            _buildTextFormField(
              controller: isLogin ? _loginEmailController : _signupEmailController,
              label: 'Email',
              icon: Icons.email,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: AppConstant.PADDING_MEDIUM),
            _buildTextFormField(
              controller: isLogin ? _loginPasswordController : _signupPasswordController,
              label: 'Password',
              icon: Icons.lock,
              isPassword: true,
              isLogin: isLogin,
            ),
            const SizedBox(height: AppConstant.PADDING_LARGE),
            ElevatedButton(
              onPressed: _isLoading ? null : (isLogin ? _handleLogin : _handleSignup),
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
                      isLogin ? 'Login' : 'Sign Up',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: AppConstant.FONT_SUBTITLE,
                        color: AppConstant.TEXT_PRIMARY,
                      ),
                    ),
            ),
            const SizedBox(height: AppConstant.PADDING_MEDIUM),
            TextButton(
              onPressed: () {
                _pageController.animateToPage(
                  isLogin ? 1 : 0,
                  duration: 300.ms,
                  curve: Curves.easeInOut,
                );
              },
              child: Text(
                isLogin ? "Don't have an account? Sign Up" : "Already have an account? Login",
                style: GoogleFonts.poppins(color: AppConstant.SECONDARY_COLOR),
              ),
            ),
          ].animate(interval: 100.ms).fadeIn(duration: 300.ms).slideY(begin: 0.2),
        ),
      ),
    );
  }

  TextFormField _buildTextFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
    bool isLogin = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    bool isVisible = isLogin ? _isPasswordVisibleLogin : _isPasswordVisibleSignup;
    return TextFormField(
      controller: controller,
      obscureText: isPassword && !isVisible,
      keyboardType: keyboardType,
      style: const TextStyle(color: AppConstant.TEXT_PRIMARY),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppConstant.TEXT_SECONDARY),
        prefixIcon: Icon(icon, color: AppConstant.TEXT_SECONDARY),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  isVisible ? Icons.visibility : Icons.visibility_off,
                  color: AppConstant.TEXT_SECONDARY,
                ),
                onPressed: () {
                  setState(() {
                    if (isLogin) {
                      _isPasswordVisibleLogin = !_isPasswordVisibleLogin;
                    } else {
                      _isPasswordVisibleSignup = !_isPasswordVisibleSignup;
                    }
                  });
                },
              )
            : null,
        filled: true,
        fillColor: AppConstant.SURFACE_COLOR,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
          borderSide: const BorderSide(color: AppConstant.PRIMARY_COLOR, width: 2),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your $label';
        }
        if (label == 'Email' && !value.contains('@')) {
          return 'Please enter a valid email';
        }
        if (label == 'Password' && value.length < 6) {
          return 'Password must be at least 6 characters';
        }
        return null;
      },
    );
  }
}