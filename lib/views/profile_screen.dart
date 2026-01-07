import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/theme_controller.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: theme.cardColor,
              padding: const EdgeInsets.all(16),
              width: double.infinity,
              child: Text(
                'Profile'.tr,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            // Content
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // User Info Card
                  _Card(
                    child: Row(
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFFFB7185), Color(0xFFE11D48)],
                            ),
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                        const SizedBox(width: 16),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Michel Jarjoura',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'MichelJar@gmail.com',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Stats
                  Row(
                    children:  [
                      Expanded(
                        child: _StatCard(value: '12', label: 'Trips'.tr),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: _StatCard(value: '8', label: 'Reviews'.tr),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: _StatCard(value: '5', label: 'Wishlists'.tr),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),
                  ListTile(
                      title: Text("language".tr),
                        trailing: DropdownButton<Locale>(
                         value: Get.locale,
                         items: const [
                   DropdownMenuItem(
                         value: Locale('en'),
                         child: Text("English"),
                                    ),
                   DropdownMenuItem(
                         value: Locale('ar'),
                        child: Text("العربية"),
                                    ),
                                     ],
                        onChanged: (locale) {
                        if (locale != null) Get.updateLocale(locale);
                                             },
                                              ),
                                              ),


                  // Settings / Menu
                  _Card(
                    child: Column(
                      children: [
                        // 🌙 DARK MODE TOGGLE (HERE 👇)
                        Obx(
                          () => _ThemeToggleItem(
                            isDark: themeController.isDark.value,
                            onChanged: (_) => themeController.toggleTheme(),
                          ),
                        ),
                        const Divider(height: 1),

                        _MenuItem(
                          icon: Icons.settings_outlined,
                          label: 'Account Settings'.tr,
                          onTap: () {},
                        ),
                        const Divider(height: 1),
                        _MenuItem(
                          icon: Icons.notifications_outlined,
                          label: 'Notifications'.tr,
                          onTap: () {},
                        ),
                        const Divider(height: 1),
                        _MenuItem(
                          icon: Icons.credit_card_outlined,
                          label: 'Payment Methods'.tr,
                          onTap: () {},
                        ),
                        const Divider(height: 1),
                        _MenuItem(
                          icon: Icons.shield_outlined,
                          label: 'Privacy & Safety'.tr,
                          onTap: () {},
                        ),
                        const Divider(height: 1),
                        _MenuItem(
                          icon: Icons.help_outline,
                          label: 'Help & Support'.tr,
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Logout
                  _Card(
                    child: InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(16),
                      child:  Padding(
                        padding: EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Icon(Icons.logout, color: Color(0xFFE11D48)),
                            SizedBox(width: 12),
                            Text(
                              'Log Out'.tr,
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFFE11D48),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Center(
                    child: Text(
                      'Version 1.0.0',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ===================== WIDGETS ===================== */

class _Card extends StatelessWidget {
  final Widget child;

  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: child,
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;

  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Color(0xFFE11D48),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, size: 20, color: Colors.grey.shade600),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: const TextStyle(fontSize: 16))),
            Icon(Icons.chevron_right, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}

class _ThemeToggleItem extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onChanged;

  const _ThemeToggleItem({required this.isDark, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          isDark ? Icons.dark_mode : Icons.light_mode,
          size: 20,
          color: Colors.grey.shade600,
        ),
        const SizedBox(width: 12),
         Expanded(
          child: Text('Dark Mode'.tr, style: TextStyle(fontSize: 16)),
        ),
        Switch.adaptive(value: isDark, onChanged: onChanged),
      ],
    );
  }
}
