import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_constant.dart';
import 'models.dart';
import 'security_page.dart';
import 'edit_profile_page.dart';

class ProfilePage extends StatelessWidget {
  final User user;
  final Function(User) onUpdateUser;

  const ProfilePage({
    super.key, 
    required this.user,
    required this.onUpdateUser,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profile',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: AppConstant.TEXT_PRIMARY,
          ),
        ),
        backgroundColor: AppConstant.BACKGROUND_COLOR,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstant.PADDING_MEDIUM),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(user.avatarUrl),
              backgroundColor: AppConstant.PRIMARY_COLOR,
            ),
            const SizedBox(height: AppConstant.PADDING_MEDIUM),
            Text(
              user.name,
              style: GoogleFonts.poppins(
                fontSize: AppConstant.FONT_HEADLINE,
                fontWeight: FontWeight.bold,
                color: AppConstant.TEXT_PRIMARY,
              ),
            ),
            Text(
              user.email,
              style: GoogleFonts.poppins(
                fontSize: AppConstant.FONT_SUBTITLE,
                color: AppConstant.TEXT_SECONDARY,
              ),
            ),
            const SizedBox(height: AppConstant.PADDING_LARGE),
            const Divider(color: Colors.white24),
            _buildProfileMenuItem(
              context,
              icon: Icons.edit,
              text: 'Edit Profile',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => EditProfilePage(user: user, onUpdate: onUpdateUser)));
              },
            ),
            _buildProfileMenuItem(
              context,
              icon: Icons.security,
              text: 'Security',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const SecurityPage()));
              },
            ),
            _buildProfileMenuItem(
              context,
              icon: Icons.notifications,
              text: 'Notifications',
              onTap: () {},
            ),
            _buildProfileMenuItem(
              context,
              icon: Icons.settings,
              text: 'Settings',
              onTap: () {},
            ),
            const Divider(color: Colors.white24),
            _buildProfileMenuItem(
              context,
              icon: Icons.logout,
              text: 'Logout',
              isLogout: true,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileMenuItem(
    BuildContext context, {
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    final color = isLogout ? AppConstant.ERROR_COLOR : AppConstant.TEXT_PRIMARY;
    final iconColor = isLogout ? AppConstant.ERROR_COLOR : AppConstant.TEXT_SECONDARY;

    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(
        text,
        style: GoogleFonts.poppins(
          color: color,
          fontSize: AppConstant.FONT_SUBTITLE,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, color: AppConstant.TEXT_SECONDARY, size: 16),
      onTap: onTap,
    );
  }
}