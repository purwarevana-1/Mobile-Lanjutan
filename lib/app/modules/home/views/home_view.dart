import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/monogram.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../main/controllers/main_controller.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: ColoredBox(
        color: AppColors.canvas,
        child: Obx(() {
          final name = auth.user.value?.name ?? '';

          if (controller.isLoading.value && !controller.hasData.value) {
            return _Frame(name: name, loading: true, children: const []);
          }
          if (!controller.hasData.value && controller.errorMessage.value.isNotEmpty) {
            return _Frame(
              name: name,
              children: [
                _Error(message: controller.errorMessage.value, onRetry: controller.loadDashboard),
              ],
            );
          }

          final s = controller.stats.value;
          final ratio = s.totalRuangan == 0
              ? 0.0
              : (s.ruanganTersedia / s.totalRuangan).clamp(0.0, 1.0);

          return RefreshIndicator(
            color: AppColors.accent,
            onRefresh: controller.loadDashboard,
            child: _Frame(
              name: name,
              children: [
                _Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Ruangan tersedia',
                          style: TextStyle(color: AppColors.muted, fontSize: 14)),
                      const SizedBox(height: 6),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '${s.ruanganTersedia}',
                            style: const TextStyle(
                              color: AppColors.accent,
                              fontSize: 52,
                              height: 1.05,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text('dari ${s.totalRuangan} ruangan',
                              style: const TextStyle(color: AppColors.muted, fontSize: 14)),
                        ],
                      ),
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: ratio,
                          minHeight: 8,
                          color: AppColors.accent,
                          backgroundColor: AppColors.tile,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const SectionLabel('Ringkasan'),
                const SizedBox(height: 12),
                _Card(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      _StatRow(Icons.domain_outlined, 'Total ruangan', s.totalRuangan),
                      const Divider(height: 1),
                      _StatRow(Icons.calendar_today_outlined, 'Total booking', s.totalBooking),
                      const Divider(height: 1),
                      _StatRow(Icons.people_outline, 'Total pengguna', s.totalUser),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _Frame extends StatelessWidget {
  const _Frame({required this.name, required this.children, this.loading = false});

  final String name;
  final List<Widget> children;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: ListView(
          physics: loading ? const NeverScrollableScrollPhysics() : const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          children: [
            Stack(
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  height: top + 170,
                  child: const DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(20, top + 20, 20, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Halo,',
                                    style: TextStyle(color: Colors.white70, fontSize: 14)),
                                const SizedBox(height: 2),
                                Text(
                                  name.isEmpty ? '-' : name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          GestureDetector(
                            onTap: () => Get.find<MainController>().changeTab(2),
                            child: Monogram(name: name, onDark: true),
                          ),
                        ],
                      ),
                      const SizedBox(height: 44),
                      if (loading)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 64),
                          child: Center(child: CircularProgressIndicator(color: AppColors.accent)),
                        )
                      else
                        ...children,
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child, this.padding = const EdgeInsets.all(20)});

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: child,
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow(this.icon, this.label, this.value);

  final IconData icon;
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Padding(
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
          Expanded(child: Text(label, style: const TextStyle(fontSize: 15))),
          Text('$value', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _Error extends StatelessWidget {
  const _Error({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Data belum bisa dimuat',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(message, style: const TextStyle(color: AppColors.muted, height: 1.4)),
          const SizedBox(height: 18),
          FilledButton(onPressed: onRetry, child: const Text('Coba lagi')),
        ],
      ),
    );
  }
}
