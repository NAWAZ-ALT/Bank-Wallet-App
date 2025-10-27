import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'app_constant.dart';

class SecurityPage extends StatefulWidget {
  const SecurityPage({super.key});

  @override
  _SecurityPageState createState() => _SecurityPageState();
}

class _SecurityPageState extends State<SecurityPage> {
  bool _biometricEnabled = true;
  bool _twoFactorEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Security',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: AppConstant.TEXT_PRIMARY,
          ),
        ),
        backgroundColor: AppConstant.BACKGROUND_COLOR,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppConstant.TEXT_PRIMARY),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstant.PADDING_MEDIUM),
        children: [
          _buildSecurityOption(
            icon: Icons.pin,
            title: 'Change PIN',
            subtitle: 'Update your login and transaction PIN',
            onTap: () {
              // TODO: Implement Change PIN flow
            },
          ),
          const Divider(color: Colors.white24),
          _buildSwitchOption(
            icon: Icons.fingerprint,
            title: 'Biometric Authentication',
            subtitle: 'Use your fingerprint or face to login',
            value: _biometricEnabled,
            onChanged: (value) {
              setState(() => _biometricEnabled = value);
            },
          ),
          const Divider(color: Colors.white24),
          _buildSwitchOption(
            icon: Icons.phonelink_lock,
            title: 'Two-Factor Authentication',
            subtitle: 'Add an extra layer of security to your account',
            value: _twoFactorEnabled,
            onChanged: (value) {
              setState(() => _twoFactorEnabled = value);
            },
          ),
        ].animate(interval: 100.ms).fadeIn(duration: 300.ms).slideX(begin: -0.1),
      ),
    );
  }

  Widget _buildSecurityOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppConstant.TEXT_SECONDARY),
      title: Text(
        title,
        style: GoogleFonts.poppins(color: AppConstant.TEXT_PRIMARY, fontSize: AppConstant.FONT_SUBTITLE),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.poppins(color: AppConstant.TEXT_SECONDARY),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, color: AppConstant.TEXT_SECONDARY, size: 16),
      onTap: onTap,
    );
  }

  Widget _buildSwitchOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      secondary: Icon(icon, color: AppConstant.TEXT_SECONDARY),
      title: Text(
        title,
        style: GoogleFonts.poppins(color: AppConstant.TEXT_PRIMARY, fontSize: AppConstant.FONT_SUBTITLE),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.poppins(color: AppConstant.TEXT_SECONDARY),
      ),
      value: value,
      onChanged: onChanged,
      activeColor: AppConstant.SECONDARY_COLOR,
    );
  }
}