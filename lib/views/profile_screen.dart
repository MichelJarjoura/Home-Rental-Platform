import 'package:airbnb_v1/controllers/navbar_controller.dart';
import 'package:airbnb_v1/controllers/user_controller.dart';
import 'package:airbnb_v1/controllers/wishlist_controller.dart';
import 'package:airbnb_v1/models/property.dart';
import 'package:airbnb_v1/models/user_model.dart';
import 'package:airbnb_v1/views/auth/auth_screen.dart';
import 'package:airbnb_v1/views/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/appartment_controller.dart';
import '../controllers/booking_controller.dart';
import '../controllers/filter_controller.dart';
import '../controllers/property_controller';
import '../controllers/theme_controller.dart';
String ?loggedToken;
UserModel ?loggedUser;
bool isHost=false;
class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ApartmentController());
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
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFFFB7185), Color(0xFFE11D48)],
                            ),
                          ),
                          child: ClipOval(
                            child: (loggedUser!.personalPhoto.trim().isNotEmpty)
                                ? Image.network(
                              loggedUser!.personalPhoto,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.person, color: Colors.white, size: 32);
                              },
                            )
                                : const Icon(Icons.person, color: Colors.white, size: 32),
                          ),
                        ),

                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${loggedUser?.firstName ?? "Guest"} ${loggedUser?.lastName ?? ""}',
                                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                              ),

                              const SizedBox(height: 4),
                              Text(
                                '${loggedUser?.phone}',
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
                          icon: Icons.house_outlined,
                          label: isHost?'Renting'.tr:'Hosting'.tr,
                          onTap: () {
                            print('h');
                            print(loggedUser!.isApproved);
                            print('h');
                            if(loggedUser!.isApproved) {
                              if (isHost) {
                                isHost = !isHost;
                                Get.back();
                              }
                              else {
                                isHost = !isHost;
                                Get.put(HostNavbarController());
                                Get.to(HostMainScreen());

                              }
                            }
                            else{
                              Get.snackbar("Wait Approving", "Your Account has not been approved yet");
                            }
                          },
                        ),

                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Logout
                  _Card(
                    child: InkWell(
                      onTap: () {
                        loggedUser=null;
                        loggedToken=null;
                        isHost=false;
                        Get.updateLocale(Locale('en'));
                        Get.offAll(()=>AuthScreen());
                        Get.delete<WishlistController>();
                        Get.delete<NavbarController>();
                        Get.delete<FilterController>();
                        Get.delete<PropertyController>();
                        Get.delete<BookingController>();
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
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
        Expanded(child: Text('Dark Mode'.tr, style: TextStyle(fontSize: 16))),
        Switch.adaptive(value: isDark, onChanged: onChanged),
      ],
    );
  }
}
