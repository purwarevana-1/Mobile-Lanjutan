import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/widgets/monogram.dart';
import '../../auth/controllers/auth_controller.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  void _comingSoon(String feature) {
    AppSnackbar.info('$feature sedang disiapkan.', title: 'Segera hadir');
  }

  Future<void> _confirmLogout() async {
    final ok = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Keluar dari akun?', style: TextStyle(fontWeight: FontWeight.w700)),
        content: const Text('Kamu perlu masuk kembali untuk mengakses aplikasi.'),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            style: TextButton.styleFrom(foregroundColor: AppColors.muted),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            style: TextButton.styleFrom(foregroundColor: AppColors.danger),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
    if (ok == true) await controller.logout();
  }

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    return ColoredBox(
      color: AppColors.canvas,
      child: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
              children: [
                Obx(() {
                  final u = auth.user.value;
                  if (controller.isLoading.value && u == null) return const _Loading();
                  if (controller.errorMessage.value.isNotEmpty && u == null) {
                    return _Error(
                      message: controller.errorMessage.value,
                      onRetry: controller.loadProfile,
                    );
                  }
                  final role = u?.role ?? '';
                  return Column(
                    children: [
                      Monogram(name: u?.name ?? '', size: 88),
                      const SizedBox(height: 16),
                      Text(u?.name ?? '-',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text(u?.email ?? '-',
                          style: const TextStyle(color: AppColors.muted, fontSize: 14)),
                      if (role.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                          decoration: BoxDecoration(
                            color: AppColors.accentSoft,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            role[0].toUpperCase() + role.substring(1),
                            style: const TextStyle(
                              color: AppColors.accent,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ],
                  );
                }),
                const SizedBox(height: 32),
                const _GroupTitle('Akun saya'),
                _Group(children: [
                  _Item(Icons.person_outline, 'Informasi pribadi', onTap: () => _comingSoon('Informasi pribadi')),
                  _Item(Icons.lock_outline, 'Keamanan akun', onTap: () => _comingSoon('Keamanan akun')),
                  _Item(Icons.notifications_none, 'Notifikasi', onTap: () => _comingSoon('Pengaturan notifikasi')),
                ]),
                const SizedBox(height: 24),
                const _GroupTitle('Dukungan'),
                _Group(children: [
                  _Item(Icons.help_outline, 'Pusat bantuan', onTap: () => _comingSoon('Pusat bantuan')),
                  _Item(Icons.info_outline, 'Tentang aplikasi',
                      trailing: '1.0.0', onTap: () => _comingSoon('Informasi aplikasi')),
                ]),
                const SizedBox(height: 28),
                Obx(() => OutlinedButton(
                      onPressed: auth.isLoading.value ? null : _confirmLogout,
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFFFEECEC),
                        foregroundColor: AppColors.danger,
                      ),
                      child: auth.isLoading.value
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.danger),
                            )
                          : const Text('Logout'),
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GroupTitle extends StatelessWidget {
  const _GroupTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 10),
      child: Text(text,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.muted)),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const Divider(height: 1, indent: 70),
            children[i],
          ],
        ],
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item(this.icon, this.label, {required this.onTap, this.trailing});

  final IconData icon;
  final String label;
  final String? trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.tile,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 20, color: AppColors.accent),
            ),
            const SizedBox(width: 14),
            Expanded(child: Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500))),
            if (trailing != null) ...[
              Text(trailing!, style: const TextStyle(color: AppColors.muted, fontSize: 13)),
              const SizedBox(width: 6),
            ],
            const Icon(Icons.chevron_right, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 40),
      child: Center(child: CircularProgressIndicator(color: AppColors.accent)),
    );
  }
}

class _Error extends StatelessWidget {
  const _Error({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text('Profil belum bisa dimuat',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17)),
        const SizedBox(height: 6),
        Text(message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.muted, fontSize: 14)),
        const SizedBox(height: 4),
        TextButton(onPressed: onRetry, child: const Text('Coba lagi')),
      ],
    );
  }
}
