import 'package:airbnb_v1/controllers/booking_controller.dart';
import 'package:airbnb_v1/models/booking.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

class Property {
  final int id;
  final String title;
  final String location;
  final double price;
  double rating;
  final int guests;
  final String description;
  final List<String> images;
  List<BackendBooking> bookings=[];


  Property({
    required this.id,
    required this.title,
    required this.location,
    required this.price,
    required this.rating,
    required this.guests,
    required this.description,
    required this.images,
  });
 void fetchBookings(){
   BackendBookingController controller=Get.put(BackendBookingController());
   controller.fetchApartmentBookings(this, this.id);
 }
  @override
  String toString() {
    return 'Property{id: $id, title: $title, location: $location, price: $price, rating: $rating, guests: $guests}';
  }
}


final List<Property> propertiesss = [
  // Property(
  //   id: 1,
  //   title: 'Modern Downtown Loft',
  //   location: 'Damascus',
  //   price: 189,
  //   rating: 4.95,
  //   guests: 4,
  //   description:
  //       'A modern downtown loft with stunning city views and contemporary amenities.',
  //   images: [
  //     "assets/images/Penthouse1.jpg",
  //     "assets/images/Penthouse2.jpg",
  //     "assets/images/Penthouse3.jpg",
  //   ],
  // ),
  // Property(
  //   id: 2,
  //   title: 'Cozy Forest Cabin',
  //   location: 'Damascus',
  //   price: 145,
  //   rating: 4.88,
  //   guests: 2,
  //   description:
  //       'A cozy forest cabin nestled in the woods with a fireplace and scenic views.',
  //   images: [
  //     'assets/images/Cabin1.jpg',
  //     'assets/images/Cabin2.jpg',
  //     'assets/images/Cabin3.jpg',
  //   ],
  // ),
  // Property(
  //   id: 3,
  //   title: 'Beachfront Villa',
  //   location: 'Dubai',
  //   price: 425,
  //   rating: 4.99,
  //   guests: 6,
  //   description:
  //       'A luxurious beachfront villa with stunning ocean views and premium amenities.',
  //   images: [
  //     'assets/images/Villa1.jpg',
  //     'assets/images/Villa2.jpg',
  //     'assets/images/Villa3.jpg',
  //   ],
  // ),
  // Property(
  //   id: 4,
  //   title: 'Luxury Penthouse',
  //   location: 'Dubai',
  //   price: 350,
  //   rating: 4.92,
  //   guests: 4,
  //   description:
  //       'A luxurious penthouse in the heart of Miami with stunning city views and premium amenities.',
  //   images: [
  //     'assets/images/Penthouse4.jpg',
  //     'assets/images/Penthouse5.jpg',
  //     'assets/images/Penthouse6.jpg',
  //   ],
  // ),
  // Property(
  //   id: 5,
  //   title: 'Countryside Cottage',
  //   location: 'Aleppo',
  //   price: 165,
  //   rating: 4.85,
  //   guests: 4,
  //   description:
  //       'A charming countryside cottage surrounded by beautiful gardens and peaceful surroundings.',
  //   images: [
  //     'assets/images/Cottage1.jpg',
  //     'assets/images/Cottage2.jpg',
  //     'assets/images/Cottage3.jpg',
  //   ],
  // ),
  // Property(
  //   id: 6,
  //   title: 'Mountain Chalet',
  //   location: 'Aspen, CO',
  //   price: 299,
  //   rating: 4.96,
  //   description: 'A cozy mountain chalet with stunning views and a fireplace.',
  //   images: [''], guests: 1,
  // ),
];
