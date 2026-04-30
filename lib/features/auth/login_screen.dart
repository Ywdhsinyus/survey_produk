import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/user_repository.dart';
import '../home/home_screen.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/input_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _userRepo = UserRepository();

  bool _isLoading = false;

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      final UserModel? user = await _userRepo.login(
        _usernameCtrl.text.trim(),
        _passwordCtrl.text,
      );

      if (!mounted) return;

      if (user == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Username atau password salah'),
            backgroundColor: AppTheme.error,
          ),
        );
      } else {
        // Simpan sesi login
        final prefs = await SharedPreferences.getInstance();
        await prefs.setInt(AppConstants.keyLoggedInUserId, user.id!);
        await prefs.setString(AppConstants.keyLoggedInUsername, user.username);
        await prefs.setString(AppConstants.keyLoggedInNama, user.nama);
        await prefs.setString(
            AppConstants.keyLoginTime, DateTime.now().toIso8601String());

        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primary,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ── Logo ──────────────────────────────────
                const Icon(Icons.assignment_turned_in,
                    size: 72, color: Colors.white),
                const SizedBox(height: 12),
                const Text(
                  AppConstants.appName,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const Text(
                  'Verifikasi Distribusi',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 40),

                // ── Card Form ─────────────────────────────
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'Masuk ke Akun',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Username
                        CustomTextField(
                          controller: _usernameCtrl,
                          label: 'Username',
                          icon: Icons.person_outline,
                          validator: (v) =>
                          (v == null || v.isEmpty) ? 'Username wajib diisi' : null,
                        ),
                        const SizedBox(height: 16),

                        // Password
                        PasswordTextField(
                          controller: _passwordCtrl,
                          label: 'Password',
                          validator: (v) =>
                          (v == null || v.isEmpty) ? 'Password wajib diisi' : null,
                        ),
                        const SizedBox(height: 24),

                        // BUTTON MASUK ASLI
                        PrimaryButton(
                          text: _isLoading ? 'Memproses...' : 'MASUK',
                          isLoading: _isLoading,
                          onPressed: _login,
                        ),

                        const SizedBox(height: 16),

                        /*
                        // NORMAL
                        PrimaryButton(
                          text: 'Normal',
                          onPressed: () {},
                        ),

                        const SizedBox(height: 10),

                        // CUSTOM WARNA HIJAU
                        PrimaryButton(
                          text: 'Custom Size',
                          onPressed: () {},
                          height: 40,
                          width: 200,
                          backgroundColor: Colors.green,
                        ),

                        const SizedBox(height: 10),

                        // LOADING
                        PrimaryButton(
                          text: 'Loading',
                          onPressed: () {},
                          isLoading: true,
                        ),

                        const SizedBox(height: 10),

                        // DISABLED
                        PrimaryButton(
                          text: 'Disabled',
                          onPressed: null,
                        ),*/

                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'v${AppConstants.appVersion}',
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
