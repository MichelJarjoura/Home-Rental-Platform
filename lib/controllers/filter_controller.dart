import 'package:get/get.dart';

class FilterController extends GetxController {
  // currently selected filter
  RxString selectedFilter = ''.obs;

  void selectFilter(String filter) {
    if (selectedFilter.value == filter) {
      selectedFilter.value = ''; // unselect if tapped again
    } else {
      selectedFilter.value = filter;
    }
  }

  bool isSelected(String filter) {
    return selectedFilter.value == filter;
  }
}
