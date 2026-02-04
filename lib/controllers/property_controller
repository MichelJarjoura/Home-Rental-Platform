import 'package:get/get.dart';
import '../models/property.dart';
import 'filter_controller.dart';

class PropertyController extends GetxController {
  // All properties (from API / mock data)
  final RxList<Property> allProperties = <Property>[].obs;

  // Properties after filtering
  final RxList<Property> filteredProperties = <Property>[].obs;

  final FilterController filterController = Get.find<FilterController>();

  @override
  void onInit() {
    super.onInit();

    // Initial load (mock / local data for now)
    loadProperties();

    // Apply filters initially
    applyFilters();

    // React to filter changes
    ever(filterController.selectedCity, (_) => applyFilters());
    ever(filterController.minPrice, (_) => applyFilters());
    ever(filterController.maxPrice, (_) => applyFilters());
    ever(filterController.guests, (_) => applyFilters());
  }

  // 🔹 Load properties (replace with API later)
  void loadProperties() {

    allProperties.assignAll(propertiesss);
    print("asdfasdfdsfsdafdsf");
     for (var p in allProperties) {
       print("ID: ${p.id} | Title: ${p.title} | Price: ${p.price}");
     }

  }

  // 🔹 Core filtering logic
  void applyFilters() {
    final city = filterController.selectedCity.value;
        final minPrice = filterController.minPrice.value;
        final maxPrice = filterController.maxPrice.value;
        final guests = filterController.guests.value;

        filteredProperties.assignAll(
          allProperties.where((property) {
            final cityMatch =
                city.isEmpty || property.location.toLowerCase() == city.toLowerCase();

            final priceMatch =
                property.price >= minPrice && property.price <= maxPrice;

            final guestsMatch = property.guests >= guests;

            return cityMatch && priceMatch && guestsMatch;
          }).toList(),
        );
  }

  // 🔹 For backend integration later
  Map<String, dynamic> buildFilterQuery() {
    return {
      if (filterController.selectedCity.value.isNotEmpty)
        "city": filterController.selectedCity.value,
      "minPrice": filterController.minPrice.value,
      "maxPrice": filterController.maxPrice.value,
      "guests": filterController.guests.value,
    };
  }
}
