import 'package:airbnb_v1/controllers/property_controller.dart';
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
                    'Where to?',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 16),
                  Searchbar(),
                  const SizedBox(height: 16),

                  // FILTER CHIPS
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        FilterChip(
                          label: 'Location',
                          icon: Icons.location_on_outlined,
                          onTap: () => _locationSheet(context),
                        ),
                        const SizedBox(width: 12),
                        FilterChip(
                          label: 'Price',
                          icon: Icons.attach_money,
                          onTap: () => _priceSheet(context),
                        ),
                        const SizedBox(width: 12),
                        FilterChip(
                          label: 'Guests',
                          icon: Icons.people_outline,
                          onTap: () => _guestsSheet(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // PROPERTY LIST
            Expanded(
              child: Obx(() {
                final list = propertyController.filteredProperties;

                if (list.isEmpty) {
                  return const Center(child: Text("No properties found"));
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

  final cities = ['Dubai', 'Damascus', 'Aleppo'];

  showModalBottomSheet(
    context: context,
    builder: (_) => Obx(
      () => SafeArea(
        child: Column(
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
    ),
  );
}

void _priceSheet(BuildContext context) {
  final filter = Get.find<FilterController>();

  showModalBottomSheet(
    context: context,
    builder: (_) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(
          () => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TITLE
              const Text(
                'Price range',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 12),

              // PRICE NUMBERS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('\$${filter.minPrice.value.toInt()}'),
                  Text('\$${filter.maxPrice.value.toInt()}'),
                ],
              ),

              // SLIDER
              RangeSlider(
                values: RangeValues(
                  filter.minPrice.value,
                  filter.maxPrice.value,
                ),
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

              // APPLY BUTTON
              SizedBox(
                width: double.infinity,
                child: Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        filter.clearPrice();
                        Get.back();
                      },
                      child: const Text('Cancel'),
                    ),
                    Spacer(),
                    ElevatedButton(
                      onPressed: () => Get.back(),
                      child: const Text('Apply'),
                    ),
                  ],
                ),
              ),
            ],
          ),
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
      () => SafeArea(
        child: Padding(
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
              Text('${filter.guests.value} Guests'),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () => filter.setGuests(filter.guests.value + 1),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
