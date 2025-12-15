class Trip {
  final int id;
  final String image;
  final String title;
  final String location;
  final String checkIn;
  final String checkOut;
  final String status;

  const Trip({
    required this.id,
    required this.image,
    required this.title,
    required this.location,
    required this.checkIn,
    required this.checkOut,
    required this.status,
  });
}

final List<Trip> upcomingTrips = [
  const Trip(
    id: 1,
    image: 'https://images.unsplash.com/photo-1594873604892-b599f847e859?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtb2Rlcm4lMjBhcGFydG1lbnQlMjBpbnRlcmlvcnxlbnwxfHx8fDE3NjUwMDk1OTF8MA&ixlib=rb-4.1.0&q=80&w=1080',
    title: 'Modern Downtown Loft',
    location: 'New York, NY',
    checkIn: 'Dec 15, 2025',
    checkOut: 'Dec 20, 2025',
    status: 'upcoming',
  ),
  const Trip(
    id: 2,
    image: 'https://images.unsplash.com/photo-1670752617062-e1c4087a346d?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxiZWFjaCUyMHZpbGxhJTIwb2NlYW58ZW58MXx8fHwxNzY1MDIyMTExfDA&ixlib=rb-4.1.0&q=80&w=1080',
    title: 'Beachfront Villa',
    location: 'Malibu, CA',
    checkIn: 'Jan 5, 2026',
    checkOut: 'Jan 12, 2026',
    status: 'upcoming',
  ),
];

final List<Trip> pastTrips = [
  const Trip(
    id: 3,
    image: 'https://images.unsplash.com/photo-1586699058973-4ccaeedb5903?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxjb3p5JTIwY2FiaW4lMjBmb3Jlc3R8ZW58MXx8fHwxNzY0OTUzMjI3fDA&ixlib=rb-4.1.0&q=80&w=1080',
    title: 'Cozy Forest Cabin',
    location: 'Asheville, NC',
    checkIn: 'Nov 10, 2025',
    checkOut: 'Nov 15, 2025',
    status: 'completed',
  ),
];
