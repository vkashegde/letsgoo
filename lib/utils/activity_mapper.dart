import 'package:flutter/material.dart';
import '../models/activity.dart';

class ActivityMapper {
  static Activity fromMap(Map<String, dynamic> data) {
    final tags = (data['tags'] as List<dynamic>?)
            ?.map((value) => value.toString())
            .toList() ??
        const [];
    final intent = data['intent']?.toString() ?? 'Browsing';
    final gradientSeed = data['gradient_seed']?.toString() ?? intent;

    return Activity(
      id: data['id']?.toString() ?? '',
      title: data['title']?.toString() ?? 'Untitled activity',
      location: data['location']?.toString() ?? 'TBD',
      timeLabel: data['time_label']?.toString() ??
          _formatStartTime(data['start_time']),
      host: data['host']?.toString() ?? 'Host',
      capacity: (data['capacity'] as num?)?.toInt() ?? 4,
      joined: (data['joined'] as num?)?.toInt() ?? 0,
      distanceKm: (data['distance_km'] as num?)?.toDouble() ?? 0.0,
      tags: tags,
      intent: intent,
      reliability: (data['reliability'] as num?)?.toInt() ?? 80,
      imageGradient: _gradientForSeed(gradientSeed),
    );
  }

  static String _formatStartTime(dynamic startTime) {
    if (startTime == null) {
      return 'Soon';
    }
    final dateTime = DateTime.tryParse(startTime.toString());
    if (dateTime == null) {
      return 'Soon';
    }
    final hours = dateTime.hour.toString().padLeft(2, '0');
    final minutes = dateTime.minute.toString().padLeft(2, '0');
    return '${dateTime.month}/${dateTime.day} · $hours:$minutes';
  }

  static Gradient _gradientForSeed(String seed) {
    switch (seed.toLowerCase()) {
      case 'trek':
      case 'adventure':
        return const LinearGradient(
          colors: [Color(0xFF00C853), Color(0xFFB2FF59)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'movie':
      case 'movies':
        return const LinearGradient(
          colors: [Color(0xFF7C4DFF), Color(0xFF536DFE)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'workout':
      case 'gym':
        return const LinearGradient(
          colors: [Color(0xFF00E5FF), Color(0xFF1DE9B6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'walk':
      case 'walking':
        return const LinearGradient(
          colors: [Color(0xFFFF8A65), Color(0xFFFFD180)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      default:
        return const LinearGradient(
          colors: [Color(0xFFFF4081), Color(0xFFFF80AB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }
}
