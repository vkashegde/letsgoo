import 'package:flutter/material.dart';

class Activity {
  const Activity({
    required this.id,
    required this.title,
    required this.location,
    required this.timeLabel,
    required this.host,
    required this.capacity,
    required this.joined,
    required this.distanceKm,
    required this.tags,
    required this.intent,
    required this.imageGradient,
    required this.reliability,
  });

  final String id;
  final String title;
  final String location;
  final String timeLabel;
  final String host;
  final int capacity;
  final int joined;
  final double distanceKm;
  final List<String> tags;
  final String intent;
  final Gradient imageGradient;
  final int reliability;
}
