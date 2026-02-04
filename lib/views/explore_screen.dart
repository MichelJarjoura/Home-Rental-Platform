import 'package:airbnb_v1/controllers/appartment_controller.dart';
import 'package:airbnb_v1/controllers/booking_controller.dart';
import 'package:airbnb_v1/controllers/property_controller';
import 'package:airbnb_v1/controllers/wishlist_controller.dart';
import 'package:airbnb_v1/models/property.dart';
import 'package:airbnb_v1/widgets/filter_chip.dart';
import 'package:flutter/material.dart' hide FilterChip;
import 'package:get/get.dart';
import '../controllers/filter_controller.dart';
import '../widgets/property_card.dart';
import '../widgets/searchbar.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final propertyController = Get.find<PropertyController>();
    final apartmentController = Get.find<ApartmentController>();
    Get.put(FilterController());

    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: theme.cardColor,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Where to?'.tr,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 16),


                  // FILTER CHIPS
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        FilterChip(
                          label: 'Location'.tr,
                          icon: Icons.location_on_outlined,
                          onTap: () => _locationSheet(context),
                        ),
                        const SizedBox(width: 12),
                        FilterChip(
                          label: 'Price'.tr,
                          icon: Icons.attach_money,
                          onTap: () => _priceSheet(context),
                        ),
                        const SizedBox(width: 12),

                      ],
                    ),
                  ),
                ],
              ),
            ),

            // PROPERTY LIST
            Expanded(
              child: RefreshIndicator(
                child: Obx(() {
                  final list = propertyController.filteredProperties;

                  if (list.isEmpty) {
                    return Center(child: Text('No properties found'.tr));
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: list.length,
                    itemBuilder: (_, i) => Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: PropertyCard(property: list[i]),
                    ),
                  );
                }),
                onRefresh: () async {

                  apartmentController.fetchApartments();
                  print(propertiesss.length);
                  Get.put(WishlistController());
                  Get.put(BookingController());
                  propertyController.onInit();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//=============================================================================

void _locationSheet(BuildContext context) {
  final filter = Get.find<FilterController>();

  final cities = ['Damascus','Aleppo','Homs','Latakia'];

  showModalBottomSheet(
    context: context,
    builder: (_) => Obx(
      () => Column(
        mainAxisSize: MainAxisSize.min,
        children: cities.map((city) {
          final isSelected = filter.selectedCity.value == city;

          return ListTile(
            title: Text(
              city,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? const Color(0xFFE11D48) : Colors.black,
              ),
            ),
            trailing: isSelected
                ? const Icon(Icons.check, color: Color(0xFFE11D48))
                : null,
            onTap: () {
              filter.toggleCity(city);
              Get.back();
            },
          );
        }).toList(),
      ),
    ),
  );
}

void _priceSheet(BuildContext context) {
  final filter = Get.find<FilterController>();

  showModalBottomSheet(
    context: context,
    builder: (_) => Padding(
      padding: const EdgeInsets.all(16),
      child: Obx(
        () => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 TITLE
            Text(
              'Price range'.tr,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 12),

            // 🔹 PRICE NUMBERS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('\$${filter.minPrice.value.toInt()}'),
                Text('\$${filter.maxPrice.value.toInt()}'),
              ],
            ),

            // 🔹 SLIDER
            RangeSlider(
              values: RangeValues(filter.minPrice.value, filter.maxPrice.value),
              min: 0,
              max: 1000,
              divisions: 100,
              labels: RangeLabels(
                '\$${filter.minPrice.value.toInt()}',
                '\$${filter.maxPrice.value.toInt()}',
              ),
              onChanged: (v) => filter.setPriceRange(v.start, v.end),
            ),

            const SizedBox(height: 16),

            // 🔹 APPLY BUTTON
            SizedBox(
              width: double.infinity,
              child: Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      filter.clearPrice();
                      Get.back();
                    },
                    child: Text('Cancel'.tr),
                  ),
                  Spacer(),
                  ElevatedButton(
                    onPressed: () => Get.back(),
                    child: Text('Apply'.tr),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

void _guestsSheet(BuildContext context) {
  final filter = Get.find<FilterController>();

  showModalBottomSheet(
    context: context,
    builder: (_) => Obx(
      () => Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.remove),
              onPressed: () {
                if (filter.guests.value > 1) {
                  filter.setGuests(filter.guests.value - 1);
                }
              },
            ),
            Text('${filter.guests.value} Guests'.tr),
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => filter.setGuests(filter.guests.value + 1),
            ),
          ],
        ),
      ),
    ),
  );
}
