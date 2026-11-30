import 'package:dafi_23/components/custom_appbar.dart';
import 'package:dafi_23/components/profile/custom_profile_item.dart';
import 'package:dafi_23/components/profile/custom_profile_photo.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 255, 255),
      appBar: CustomAppbar(title: "Profile"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: const [
                SizedBox(height: 12),
                Center(
                  child: CustomProfilePhoto(
                    imageUrl:
                        "https://media1.tenor.com/m/m11vauEEbcUAAAAd/meow-neko-arc.gif",
                  ),
                ),
                SizedBox(height: 28),
                Divider(),
                CustomProfileItem(
                  icon: Icons.person_outline,
                  title: "Name",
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
      ),
    );
  }
}