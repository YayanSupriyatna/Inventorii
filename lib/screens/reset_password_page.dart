import 'package:flutter/material.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _form = GlobalKey<FormState>();
  bool _loading = false;

  Future<void> _doReset() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 600));
    setState(() => _loading = false);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password updated (dummy)')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reset Password')),
      body: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: Form(
          key: _form,
          child: Column(
            children: [
              TextFormField(controller: _email, decoration: const InputDecoration(labelText: 'Email'), validator: (v) => (v==null||!v.contains('@'))?'Email tidak valid':null),
              const SizedBox(height: 12),
              TextFormField(controller: _pass, decoration: const InputDecoration(labelText: 'New Password'), obscureText: true, validator: (v) => (v==null||v.length<6)?'Min 6 karakter':null),
              const SizedBox(height: 20),
              FilledButton(onPressed: _loading ? null : _doReset, child: _loading ? const CircularProgressIndicator() : const Text('Send')),
            ],
          ),
        ),
      ),
    );
  }
}
