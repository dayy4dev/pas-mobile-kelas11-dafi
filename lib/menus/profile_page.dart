import 'package:dafi_23/components/profile/custom_profile_item.dart';
import 'package:dafi_23/components/profile/custom_profile_photo.dart';
import 'package:dafi_23/theme/app_theme.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                child: Column(
                  children: const [
                    Center(
                      child: CustomProfilePhoto(
                        imageUrl:
                            "https://media1.tenor.com/m/m11vauEEbcUAAAAd/meow-neko-arc.gif",
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Muhammad Dafi Ristiansyah",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.inkPrimary,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "11 PPLG 1 / Absen 23",
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.inkSecondary,
                      ),
                    ),
                    SizedBox(height: 20),
                    Divider(),
                    CustomProfileItem(
                      icon: Icons.person_outline,
                      title: "Nama Lengkap",
                      value: "Muhammad Dafi Ristiansyah",
                    ),
                    CustomProfileItem(
                      icon: Icons.class_outlined,
                      title: "Kelas / Absen",
                      value: "11 PPLG 1 / 23",
                    ),
                    CustomProfileItem(
                      icon: Icons.info_outline,
                      title: "Bio",
                      value: "Halo nama saya Dafi dari 11 PPLG",
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}