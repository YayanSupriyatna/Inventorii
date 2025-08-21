import 'package:flutter/material.dart';
import 'login_page.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../utils/helpers.dart';

class UserDetailPage extends StatefulWidget {
  final String userEmail;
  const UserDetailPage({super.key, required this.userEmail});

  @override
  State<UserDetailPage> createState() => _UserDetailPageState();
}

class _UserDetailPageState extends State<UserDetailPage> {
  String? _profilePath;

  Future<void> _pickProfile() async {
    final XFile? f = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (f != null) setState(() => _profilePath = f.path);
  }

  @override
  Widget build(BuildContext context) {
    final displayName = displayNameFromEmail(widget.userEmail);

    return SafeArea(
      minimum: const EdgeInsets.all(16),
      child: ListView(
        children: [
          Center(
            child: Image.asset(
              'assets/logo/logo_bl.png',
              height: 56,
            ),
          ),
          const SizedBox(height: 20),

          // Profile Picture
          Center(
            child: Stack(
              children: [
                _profilePath != null
                    ? CircleAvatar(
                        radius: 48,
                        backgroundImage: FileImage(File(_profilePath!)),
                      )
                    : CircleAvatar(
                        radius: 48,
                        child: Text(
                          displayName.isNotEmpty ? displayName[0] : '?',
                          style: const TextStyle(fontSize: 28),
                        ),
                      ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: InkWell(
                    onTap: _pickProfile,
                    child: Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.edit,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Name
          const Text('Name'),
          TextField(
            readOnly: true,
            decoration: InputDecoration(hintText: displayName),
          ),
          const SizedBox(height: 12),

          // Email
          const Text('Email'),
          TextField(
            readOnly: true,
            decoration: InputDecoration(hintText: widget.userEmail),
          ),
          const SizedBox(height: 12),

          // Reset Password
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Silakan Logout dan Reset password via Login page',
                    ),
                  ),
                );
              },
              child: const Text('Reset Password'),
            ),
          ),
          const SizedBox(height: 12),

          // Logout
          Center(
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.black),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                  (r) => false,
                );
              },
              child: const Text('Log Out'),
            ),
          ),
        ],
      ),
    );
  }
}
