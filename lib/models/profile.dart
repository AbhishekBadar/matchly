class Profile {
  final String name;
  final int age;
  final String imageUrl;
  final String location;
  final double distance;
  final List<String> interests;
  final String aboutMe;
  final bool isLive;
  final bool isOnline;

  const Profile({
    required this.name,
    required this.age,
    required this.imageUrl,
    required this.location,
    this.distance = 0,
    this.interests = const [],
    this.aboutMe = '',
    this.isLive = false,
    this.isOnline = false,
  });
}

class DummyData {
  static const profiles = [
    Profile(
      name: 'Grace Natalie',
      age: 24,
      imageUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=600',
      location: 'Brooklyn, New York',
      distance: 1.2,
      interests: ['Modeling', 'Designer', 'Photography'],
      aboutMe: 'Hey! I\'m a creative director who loves traveling and exploring new places. Looking for someone with a great sense of humor.',
    ),
    Profile(
      name: 'Monica Lakin',
      age: 24,
      imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=600',
      location: 'Manhattan, New York',
      distance: 2.5,
      interests: ['Music', 'Travel', 'Cooking'],
      aboutMe: 'Music lover and foodie. Let\'s explore the city together!',
    ),
    Profile(
      name: 'Jennie O\'Kon',
      age: 26,
      imageUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600',
      location: 'San Diego, CA',
      distance: 0.8,
      interests: ['Fitness', 'Reading', 'Art'],
      aboutMe: 'Fitness enthusiast and book lover. Ready for commitment.',
    ),
    Profile(
      name: 'Sophie Chen',
      age: 23,
      imageUrl: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=600',
      location: 'Queens, New York',
      distance: 3.1,
      interests: ['Yoga', 'Cinema', 'Fashion'],
      aboutMe: 'Yoga instructor who loves indie films and vintage fashion.',
    ),
    Profile(
      name: 'Ainun Priya',
      age: 25,
      imageUrl: 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=600',
      location: 'Bronx, New York',
      distance: 1.5,
      interests: ['Dancing', 'Writing', 'Nature'],
      aboutMe: 'Dancer and nature lover. Looking for genuine connections.',
      isOnline: true,
    ),
  ];

  static const stories = [
    Profile(
      name: 'Veloura',
      age: 22,
      imageUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200',
      location: '',
      isLive: true,
    ),
    Profile(
      name: 'Zenvy',
      age: 24,
      imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
      location: '',
      isLive: true,
    ),
    Profile(
      name: 'Luvoria',
      age: 23,
      imageUrl: 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=200',
      location: '',
    ),
    Profile(
      name: 'Nexura',
      age: 25,
      imageUrl: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=200',
      location: '',
    ),
    Profile(
      name: 'Vixora',
      age: 21,
      imageUrl: 'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=200',
      location: '',
    ),
  ];
}
