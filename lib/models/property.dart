import 'package:flutter/widgets.dart';

class Property {
  final int id;
  final String image;
  final String title;
  final String location;
  final int price;
  final double rating;
  final List<Image> images;

  const Property({
    required this.id,
    required this.image,
    required this.title,
    required this.location,
    required this.price,
    required this.rating,
    required this.images,
  });
}

final List<Property> properties = [
  Property(
    id: 1,
    image:
        'https://images.unsplash.com/photo-1594873604892-b599f847e859?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtb2Rlcm4lMjBhcGFydG1lbnQlMjBpbnRlcmlvcnxlbnwxfHx8fDE3NjUwMDk1OTF8MA&ixlib=rb-4.1.0&q=80&w=1080',
    title: 'Modern Downtown Loft',
    location: 'New York, NY',
    price: 189,
    rating: 4.95,
    images: [
      Image.asset('assets/images/Penthouse1'),
      Image.asset('assets/images/Penthouse2'),
      Image.asset('assets/images/Penthouse3'),
    ],
  ),
  const Property(
    id: 2,
    image:
        'https://images.unsplash.com/photo-1586699058973-4ccaeedb5903?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxjb3p5JTIwY2FiaW4lMjBmb3Jlc3R8ZW58MXx8fHwxNzY0OTUzMjI3fDA&ixlib=rb-4.1.0&q=80&w=1080',
    title: 'Cozy Forest Cabin',
    location: 'Asheville, NC',
    price: 145,
    rating: 4.88,
    images: [],
  ),
  const Property(
    id: 3,
    image:
        'https://images.unsplash.com/photo-1670752617062-e1c4087a346d?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxiZWFjaCUyMHZpbGxhJTIwb2NlYW58ZW58MXx8fHwxNzY1MDIyMTExfDA&ixlib=rb-4.1.0&q=80&w=1080',
    title: 'Beachfront Villa',
    location: 'Malibu, CA',
    price: 425,
    rating: 4.99,
    images: [],
  ),
  const Property(
    id: 4,
    image:
        'https://images.unsplash.com/photo-1568115286680-d203e08a8be6?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxsdXh1cnklMjBwZW50aG91c2UlMjBjaXR5fGVufDF8fHx8MTc2NTAyMjExMnww&ixlib=rb-4.1.0&q=80&w=1080',
    title: 'Luxury Penthouse',
    location: 'Miami, FL',
    price: 350,
    rating: 4.92,

    images: [],
  ),
  const Property(
    id: 5,
    image:
        'https://images.unsplash.com/photo-1567002260834-61d030a974d9?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxjb3VudHJ5c2lkZSUyMGNvdHRhZ2UlMjBnYXJkZW58ZW58MXx8fHwxNzY1MDIyMTEyfDA&ixlib=rb-4.1.0&q=80&w=1080',
    title: 'Countryside Cottage',
    location: 'Cotswolds, UK',
    price: 165,
    rating: 4.85,

    images: [],
  ),
  const Property(
    id: 6,
    image:
        'https://images.unsplash.com/photo-1578309830739-6226cb317b22?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtb3VudGFpbiUyMGNoYWxldCUyMHdpbnRlcnxlbnwxfHx8fDE3NjUwMjIxMTJ8MA&ixlib=rb-4.1.0&q=80&w=1080',
    title: 'Mountain Chalet',
    location: 'Aspen, CO',
    price: 299,
    rating: 4.96,

    images: [],
  ),
];
