import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/borrower/borrower_profile_controller.dart';
import '../../../core/constant/app_routs.dart';
import '../../../core/constant/library_theme.dart';
import '../../widget/library/library_app_bar.dart';

class BorrowerProfile extends StatelessWidget {
  const BorrowerProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BorrowerProfileController>();
    final profile = controller.profile;
    final isArabic = Get.locale?.languageCode == 'ar';
    return Scaffold(
      appBar: LibraryAppBar(title: 'Profile'.tr),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: LibraryTheme.navy,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person_rounded,
                    size: 36,
                    color: LibraryTheme.navy,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isArabic
                            ? profile['name_ar'] ?? 'Borrower account'.tr
                            : profile['name_en'] ?? 'Borrower account'.tr,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Manage your library account'.tr,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.78),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.email_outlined),
                  title: Text('Email'.tr),
                  subtitle: Text(profile['email'] ?? ''),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.phone_outlined),
                  title: Text('Phone'.tr),
                  subtitle: Text(profile['phone'] ?? ''),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.badge_outlined),
                  title: Text('National Number'.tr),
                  subtitle: Text(profile['national_number'] ?? ''),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.language_rounded),
                  title: Text('Language'.tr),
                  subtitle: Text(
                    Get.locale?.languageCode == 'ar'
                        ? 'Arabic'.tr
                        : 'English'.tr,
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    controller.toggleLanguage();
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    Get.isDarkMode
                        ? Icons.light_mode_rounded
                        : Icons.dark_mode_rounded,
                  ),
                  title: Text('Theme'.tr),
                  subtitle: Text(
                    Get.isDarkMode ? 'Dark mode'.tr : 'Light mode'.tr,
                  ),
                  trailing: Switch(
                    value: Get.isDarkMode,
                    onChanged: (_) => controller.toggleTheme(),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.lock_outline_rounded),
                  title: Text('Account security'.tr),
                  subtitle: Text('Password and account settings'.tr),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Get.toNamed(AppRouts.forgetPasswordScreen),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
