import 'dart:math';

class TimeSlot {
  final DateTime start;
  final DateTime end;

  TimeSlot(this.start, this.end);
}

class MatchUserProfile {
  final String id;
  final List<String> interests;
  final double lat;
  final double lng;
  final List<TimeSlot> availability;
  final int reliabilityScore;
  final DateTime lastActive;

  MatchUserProfile({
    required this.id,
    required this.interests,
    required this.lat,
    required this.lng,
    required this.availability,
    required this.reliabilityScore,
    required this.lastActive,
  });
}

class MatchActivity {
  final String id;
  final String type;
  final double lat;
  final double lng;
  final DateTime startTime;
  final double radiusKm;

  MatchActivity({
    required this.id,
    required this.type,
    required this.lat,
    required this.lng,
    required this.startTime,
    required this.radiusKm,
  });
}

double _degToRad(double deg) => deg * (pi / 180);

double calculateDistanceKm(double lat1, double lon1, double lat2, double lon2) {
  const earthRadius = 6371.0;

  final dLat = _degToRad(lat2 - lat1);
  final dLon = _degToRad(lon2 - lon1);

  final a =
      sin(dLat / 2) * sin(dLat / 2) +
      cos(_degToRad(lat1)) * cos(_degToRad(lat2)) * sin(dLon / 2) * sin(dLon / 2);

  final c = 2 * atan2(sqrt(a), sqrt(1 - a));
  return earthRadius * c;
}

bool isAvailable(MatchUserProfile user, DateTime activityTime) {
  for (final slot in user.availability) {
    if (activityTime.isAfter(slot.start) && activityTime.isBefore(slot.end)) {
      return true;
    }
  }
  return false;
}

int calculateMatchScore(MatchUserProfile user, MatchActivity activity) {
  int score = 0;

  if (!user.interests.contains(activity.type)) {
    return 0;
  }
  score += 30;

  if (!isAvailable(user, activity.startTime)) {
    return 0;
  }
  score += 20;

  final distance = calculateDistanceKm(user.lat, user.lng, activity.lat, activity.lng);

  if (distance <= 2) {
    score += 15;
  } else if (distance <= 5) {
    score += 10;
  } else if (distance <= activity.radiusKm) {
    score += 5;
  } else {
    return 0;
  }

  score += (user.reliabilityScore * 0.2).round();

  final daysInactive = DateTime.now().difference(user.lastActive).inDays;

  if (daysInactive <= 1) {
    score += 15;
  } else if (daysInactive <= 3) {
    score += 10;
  } else if (daysInactive <= 7) {
    score += 5;
  }

  return score.clamp(0, 100);
}

List<MatchUserProfile> findBestMatches({
  required List<MatchUserProfile> users,
  required MatchActivity activity,
  int minScore = 70,
}) {
  final results = <MapEntry<MatchUserProfile, int>>[];

  for (final user in users) {
    final score = calculateMatchScore(user, activity);
    if (score >= minScore) {
      results.add(MapEntry(user, score));
    }
  }

  results.sort((a, b) => b.value.compareTo(a.value));

  return results.map((e) => e.key).toList();
}
