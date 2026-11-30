import 'package:dafi_23/controllers/list_teams_controller.dart';
import 'package:dafi_23/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeatPage extends StatelessWidget {
  FeatPage({super.key});

  final controller = Get.put(ListTeamsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.teams.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.sports_soccer_outlined,
                    size: 56,
                    color: AppTheme.inkSecondary,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Belum ada data tim',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Periksa koneksi internet Anda lalu coba muat ulang.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppTheme.inkSecondary),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: controller.getTeams,
                    child: const Text('Muat Ulang'),
                  ),
                ],
              ),
            ),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: controller.teams.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final team = controller.teams[index];
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceWarm,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: team.strBadge.isNotEmpty
                          ? Image.network(
                              team.strBadge,
                              fit: BoxFit.contain,
                              errorBuilder: (_, _, _) =>
                                  const Icon(Icons.sports_soccer),
                            )
                          : const Icon(Icons.sports_soccer),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            team.strTeam,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.inkPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            team.strStadium,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppTheme.inkSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
