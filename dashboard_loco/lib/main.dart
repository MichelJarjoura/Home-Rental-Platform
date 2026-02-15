import 'package:dashboard_loco/admin_controller.dart';
import 'package:dashboard_loco/appartment_controller.dart';
import 'package:dashboard_loco/appartment_model.dart';
import 'package:dashboard_loco/login_tab.dart';
import 'package:dashboard_loco/main.dart';
import 'package:dashboard_loco/user_controller.dart';
import 'package:dashboard_loco/user_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final Color secondaryColor = Color(0xFFE11D48);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Admin Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: secondaryColor,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: secondaryColor,
          elevation: 2,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: secondaryColor,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: secondaryColor,
            side: BorderSide(color: secondaryColor),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      home: LoginTab(),
    );
  }
}

// -------------------- GETX CONTROLLER --------------------
var userss = <UserModel>[].obs;
  var apartmentss = <Apartment>[].obs;
class DashboardController extends GetxController {
  
  final Color secondaryColor = Color(0xFFE11D48);

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
    fetchApartments();
  }

  void fetchUsers() async {
    UserController userController=Get.put(UserController());
    userController.fetchUsers();
    
  }

  void fetchApartments() async {// simulate API call

    ApartmentController apartmentController=Get.put(ApartmentController());
    apartmentController.fetchApartments();
    print(apartmentController.apartments.length);
    apartmentss.assignAll(apartmentController.apartments);
  }

  void approveUser(Map<String, dynamic> user) {
    user['is_approved'] = true;
    userss.refresh();
  }

  void deleteUser(Map<String, dynamic> user) {
    userss.remove(user);
  }

  void deleteApartment(int apt) {
    apartmentss.remove(apt);
  }
}

// -------------------- DASHBOARD SCREEN --------------------

class DashboardScreen extends StatelessWidget {
  final DashboardController controller = Get.put(DashboardController());
  final AdminController adminController = Get.put(AdminController());
  final Color secondaryColor = Color(0xFFE11D48);

  Widget userCard(UserModel user) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 3,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                radius: 30,
                backgroundImage: user.personalPhoto.isNotEmpty
                    ? NetworkImage(user.personalPhoto)
                    : null,
                child: user.personalPhoto.isEmpty
                    ? Icon(Icons.person, size: 30, color: secondaryColor)
                    : null,
              ),
              title: Text(
                '${user.firstName} ${user.lastName}',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              subtitle: Text('Role: ${user.role}'),
            ),
            SizedBox(height: 8),
            Text('Phone: ${user.phone}'),
            Text('Email: ${user.email ?? "Not provided"}'),
            Text('Approved: ${user.isApproved ? 'Yes' : 'No'}'),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (!user.isApproved)
                  ElevatedButton(
                    onPressed:() {adminController.validateUser(id: user.id);},
                    child: Text('Approve'),
                  ),
                SizedBox(width: 8),
              
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget apartmentCard(Apartment apt, DashboardController controller) {
  final Color secondaryColor = Color(0xFFE11D48);
  return Card(
    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    elevation: 3,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Apartment image
        if (apt.imagePaths.isNotEmpty)
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.network(
              apt.imagePaths.first,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                apt.title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 4),
              Text("${apt.city}, ${apt.state}"),
              SizedBox(height: 4),
              Text("Price: \$${apt.pricePerDay}/day, \$${apt.pricePerMonth}/month"),
              SizedBox(height: 4),
              Text("Total Area: ${apt.totalArea} m², Level: ${apt.level}"),
              SizedBox(height: 4),
              Text("Availability: ${apt.isAvailable ? "Available" : "Not Available"}"),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (!apt.isAvailable)
                    ElevatedButton(
                      onPressed: () {
                        adminController.validateApartment(id: apt.id);
                      },
                      child: const Text('Approve'),
                    ),

                  if (!apt.isAvailable) const SizedBox(width: 8),

        
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Admin Dashboard'),
          actions: [
    IconButton(
      icon: const Icon(Icons.refresh),
      onPressed: () {
        controller.fetchUsers();
        controller.fetchApartments();
      },
    ),
  ],
          bottom: TabBar(
            indicatorColor: secondaryColor,
            labelColor: secondaryColor,
            unselectedLabelColor: Colors.grey[600],
            tabs: [
              Tab(text: 'Users'),
              Tab(text: 'Apartments'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Users tab with RefreshIndicator
            Obx(() => RefreshIndicator(
                  color: secondaryColor,
                  onRefresh: () async => controller.fetchUsers(),
                  child: ListView.builder(
                    itemCount: userss.length,
                    itemBuilder: (context, index) =>
                        userCard(userss[index]),
                  ),
                )),

            // Apartments tab with RefreshIndicator
            Obx(() => RefreshIndicator(
                  color: secondaryColor,
                  onRefresh: () async => controller.fetchApartments(),
                  child: ListView.builder(
                    itemCount: apartmentss.length,
                    itemBuilder: (context, index) =>
                        apartmentCard(apartmentss[index],DashboardController()),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
