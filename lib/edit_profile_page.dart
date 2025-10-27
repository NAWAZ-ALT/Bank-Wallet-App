import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'app_constant.dart';
import 'models.dart';

class EditProfilePage extends StatefulWidget {
  final User user;
  final Function(User) onUpdate;

  const EditProfilePage({super.key, required this.user, required this.onUpdate});

  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late String _avatarUrl;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.name);
    _emailController = TextEditingController(text: widget.user.email);
    _avatarUrl = widget.user.avatarUrl;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      final updatedUser = widget.user.copyWith(
        name: _nameController.text,
        email: _emailController.text,
        avatarUrl: _avatarUrl,
      );
      widget.onUpdate(updatedUser);
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully!'),
          backgroundColor: AppConstant.SUCCESS_COLOR,
        ),
      );
    }
  }

  void _changeAvatar() {
    // In a real app, this would open an image picker.
    // Here, we'll just generate a new random avatar.
    final randomSeed = DateTime.now().millisecondsSinceEpoch;
    final newName = _nameController.text.replaceAll(' ', '+');
    setState(() {
      _avatarUrl = 'https://ui-avatars.com/api/?name=$newName&background=673AB7&color=fff&size=128&r=$randomSeed';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Profile', style: GoogleFonts.poppins(color: AppConstant.TEXT_PRIMARY)),
        backgroundColor: AppConstant.BACKGROUND_COLOR,
        iconTheme: const IconThemeData(color: AppConstant.TEXT_PRIMARY),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _saveProfile,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstant.PADDING_MEDIUM),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(_avatarUrl),
                    backgroundColor: AppConstant.PRIMARY_COLOR,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      backgroundColor: AppConstant.SECONDARY_COLOR,
                      child: IconButton(
                        icon: const Icon(Icons.camera_alt, color: Colors.white),
                        onPressed: _changeAvatar,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstant.PADDING_LARGE * 2),
              TextFormField(
                controller: _nameController,
                style: const TextStyle(color: AppConstant.TEXT_PRIMARY),
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  labelStyle: const TextStyle(color: AppConstant.TEXT_SECONDARY),
                  prefixIcon: const Icon(Icons.person, color: AppConstant.TEXT_SECONDARY),
                  filled: true,
                  fillColor: AppConstant.SURFACE_COLOR,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppConstant.PADDING_MEDIUM),
              TextFormField(
                controller: _emailController,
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
              const SizedBox(height: AppConstant.PADDING_LARGE * 2),
              ElevatedButton(
                onPressed: _saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstant.PRIMARY_COLOR,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
                  ),
                ),
                child: Text(
                  'Save Changes',
                  style: GoogleFonts.poppins(
                    color: AppConstant.TEXT_PRIMARY,
                    fontWeight: FontWeight.bold,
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