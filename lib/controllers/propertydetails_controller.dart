import 'package:get/get.dart';
import '../models/property.dart';

class PropertyDetailController extends GetxController {
  final Property property;

  PropertyDetailController(this.property);

  var currentImage = 0.obs;

  void onImageChanged(int index) {
    currentImage.value = index;
  }
}
