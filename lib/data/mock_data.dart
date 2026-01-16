import 'package:flutter/material.dart';
import '../models/activity.dart';

class MockData {
  static List<Activity> trendingActivities() {
    return [
      Activity(
        id: 'a1',
        title: 'Sunset Walk + Cold Brew',
        location: 'Marine Drive',
        timeLabel: 'Today · 6:30 PM',
        host: 'Aarav',
        capacity: 6,
        joined: 4,
        distanceKm: 1.2,
        tags: ['walk', 'coffee', 'chill'],
        intent: 'Looking now',
        imageGradient: const LinearGradient(
          colors: [Color(0xFFFF8A65), Color(0xFFFFD180)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        reliability: 92,
      ),
      Activity(
        id: 'a2',
        title: 'Marvel Movie Night',
        location: 'PVR Phoenix',
        timeLabel: 'Tomorrow · 8:00 PM',
        host: 'Maya',
        capacity: 4,
        joined: 2,
        distanceKm: 4.8,
        tags: ['movie', 'geek', 'snacks'],
        intent: 'Planning',
        imageGradient: const LinearGradient(
          colors: [Color(0xFF7C4DFF), Color(0xFF536DFE)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        reliability: 88,
      ),
      Activity(
        id: 'a3',
        title: 'Morning Workout Crew',
        location: 'Urban Gym',
        timeLabel: 'Sat · 6:00 AM',
        host: 'Zoya',
        capacity: 8,
        joined: 6,
        distanceKm: 2.5,
        tags: ['workout', 'hiit', 'sweat'],
        intent: 'Planning',
        imageGradient: const LinearGradient(
          colors: [Color(0xFF00E5FF), Color(0xFF1DE9B6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        reliability: 95,
      ),
    ];
  }

  static List<Activity> bestMatches() {
    return [
      Activity(
        id: 'b1',
        title: 'Weekend Trek: Fort Trail',
        location: 'Matheran',
        timeLabel: 'Sun · 5:30 AM',
        host: 'Rhea',
        capacity: 10,
        joined: 7,
        distanceKm: 62,
        tags: ['trek', 'outdoor', 'adventure'],
        intent: 'Planning',
        imageGradient: const LinearGradient(
          colors: [Color(0xFF00C853), Color(0xFFB2FF59)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        reliability: 90,
      ),
      Activity(
        id: 'b2',
        title: 'Cafe Work Sprint',
        location: 'Lo-Fi Beans',
        timeLabel: 'Today · 3:00 PM',
        host: 'Kabir',
        capacity: 5,
        joined: 3,
        distanceKm: 0.8,
        tags: ['work', 'study', 'focus'],
        intent: 'Looking now',
        imageGradient: const LinearGradient(
          colors: [Color(0xFFFF4081), Color(0xFFFF80AB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        reliability: 97,
      ),
    ];
  }

  static List<Activity> repeats() {
    return [
      Activity(
        id: 'r1',
        title: 'Sunday Cycling Pack',
        location: 'BKC Loop',
        timeLabel: 'Sun · 7:00 AM',
        host: 'Neel',
        capacity: 12,
        joined: 9,
        distanceKm: 3.1,
        tags: ['cycle', 'fitness', 'music'],
        intent: 'Planning',
        imageGradient: const LinearGradient(
          colors: [Color(0xFFFFD54F), Color(0xFFFFAB40)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        reliability: 93,
      ),
    ];
  }
}
