import 'package:get/get.dart';

class FilterController extends GetxController {
  // 🔹 UI: currently selected filter chip
  RxString selectedFilter = ''.obs;

  // 🔹 Filter values
  RxString selectedCity = ''.obs;

  RxDouble minPrice = 0.0.obs;
  RxDouble maxPrice = 1000.0.obs;

  RxInt guests = 1.obs;

  void activateFilter(String filter) {
    selectedFilter.value = filter;
  }

  void deactivateFilter(String filter) {
    if (selectedFilter.value == filter) {
      selectedFilter.value = '';
    }
  }

  bool isSelected(String filter) {
    switch (filter) {
      case 'Location':
        return selectedCity.isNotEmpty;
      case 'Price':
        return minPrice.value > 0 || maxPrice.value < 1000;
      case 'Guests':
        return guests.value > 1;
      default:
        return false;
    }
  }

  //-------------------------------

  void setCity(String city) {
    selectedCity.value = city;
    activateFilter('Location');
  }

  void setPriceRange(double min, double max) {
    minPrice.value = min;
    maxPrice.value = max;
    activateFilter('Price');
  }

  void setGuests(int value) {
    guests.value = value;
    activateFilter('Guests');
  }

  //-------------------------------

  void clearLocation() {
    selectedCity.value = '';
    deactivateFilter('Location');
  }

  void clearPrice() {
    minPrice.value = 0;
    maxPrice.value = 1000;
    deactivateFilter('Price');
  }

  void clearGuests() {
    guests.value = 1;
    deactivateFilter('Guests');
  }

  //-------------------------------

  void toggleCity(String city) {
    if (selectedCity.value == city) {
      selectedCity.value = '';
    } else {
      selectedCity.value = city;
    }
  }
  
}
