import 'package:get/get.dart';
import '../models/property.dart';

class PropertyDetailController extends GetxController {
  final Property property;

  PropertyDetailController(this.property);

  int get price => property.price;
  String get title => property.title;
  String get location => property.location;
  double get rating => property.rating;
}
