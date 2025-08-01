import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'UserRepository.dart';

class ProfilePage extends StatefulWidget {
  final String username;

  const ProfilePage({super.key, required this.username});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final UserRepository _repository = UserRepository();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();

    firstNameController.addListener(_saveData);
    lastNameController.addListener(_saveData);
    phoneController.addListener(_saveData);
    emailController.addListener(_saveData);
  }

  Future<void> _loadData() async {
    final data = await _repository.loadData();
    setState(() {
      firstNameController.text = data['firstName'] ?? '';
      lastNameController.text = data['lastName'] ?? '';
      phoneController.text = data['phone'] ?? '';
      emailController.text = data['email'] ?? '';
    });
  }

  Future<void> _saveData() async {
    await _repository.saveData(
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      phone: phoneController.text,
      email: emailController.text,
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      _showUnsupportedDialog(url);
    }
  }

  void _showUnsupportedDialog(String action) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Unsupported Action"),
        content: Text("Your device does not support this: $action"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile Page")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Welcome Back, ${widget.username}', style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 20),
            TextField(
              controller: firstNameController,
              decoration: const InputDecoration(labelText: 'First Name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: lastNameController,
              decoration: const InputDecoration(labelText: 'Last Name'),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: phoneController,
                    decoration: const InputDecoration(labelText: 'Phone Number'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.phone),
                  onPressed: () => _launchUrl('tel:${phoneController.text}'),
                ),
                IconButton(
                  icon: const Icon(Icons.message),
                  onPressed: () => _launchUrl('sms:${phoneController.text}'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: emailController,
                    decoration: const InputDecoration(labelText: 'Email Address'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.email),
                  onPressed: () => _launchUrl('mailto:${emailController.text}'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
