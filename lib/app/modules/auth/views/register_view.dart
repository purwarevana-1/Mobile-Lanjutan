import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../controllers/auth_controller.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _auth = Get.find<AuthController>();
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hidePassword = true;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    _auth.register(_name.text, _email.text, _password.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const Text('Register',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.text)),
                        const SizedBox(height: 8),
                        const Text('Isi nama, email, dan password untuk membuat akun baru.',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 15, height: 1.4, color: AppColors.muted)),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(() => TextFormField(
                                controller: _name,
                                textCapitalization: TextCapitalization.words,
                                textInputAction: TextInputAction.next,
                                decoration: InputDecoration(
                                  labelText: 'Nama',
                                  errorText: _auth.fieldErrors['name'],
                                ),
                                validator: (v) => (v ?? '').trim().isEmpty ? 'Nama wajib diisi' : null,
                              )),
                          const SizedBox(height: 16),
                          Obx(() => TextFormField(
                                controller: _email,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                decoration: InputDecoration(
                                  labelText: 'Email',
                                  errorText: _auth.fieldErrors['email'],
                                ),
                                validator: (v) {
                                  final t = (v ?? '').trim();
                                  if (t.isEmpty) return 'Email wajib diisi';
                                  if (!GetUtils.isEmail(t)) return 'Format email tidak valid';
                                  return null;
                                },
                              )),
                          const SizedBox(height: 16),
                          Obx(() => TextFormField(
                                controller: _password,
                                obscureText: _hidePassword,
                                textInputAction: TextInputAction.done,
                                onFieldSubmitted: (_) => _submit(),
                                decoration: InputDecoration(
                                  labelText: 'Password',
                                  helperText: 'Minimal 8 karakter',
                                  errorText: _auth.fieldErrors['password'],
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _hidePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                      size: 20,
                                      color: AppColors.muted,
                                    ),
                                    onPressed: () => setState(() => _hidePassword = !_hidePassword),
                                  ),
                                ),
                                validator: (v) {
                                  final t = v ?? '';
                                  if (t.isEmpty) return 'Password wajib diisi';
                                  if (t.length < 8) return 'Minimal 8 karakter';
                                  return null;
                                },
                              )),
                          const SizedBox(height: 28),
                          Obx(() => FilledButton(
                                onPressed: _auth.isLoading.value ? null : _submit,
                                child: _auth.isLoading.value
                                    ? const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                      )
                                    : const Text('Daftar'),
                              )),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text('Sudah punya akun?', style: TextStyle(color: AppColors.muted)),
                              TextButton(
                                onPressed: Get.back,
                                child: const Text('Masuk', style: TextStyle(fontWeight: FontWeight.w700)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
