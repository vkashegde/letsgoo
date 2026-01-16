import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/activity.dart';
import '../utils/activity_mapper.dart';

class ActivityRepository {
  ActivityRepository({required SupabaseClient client}) : _client = client;

  final SupabaseClient _client;

  Future<List<Activity>> fetchActivities() async {
    final response = await _client.from('activities').select().order('start_time');
    final rows = List<Map<String, dynamic>>.from(response);
    return rows.map(ActivityMapper.fromMap).toList();
  }
}
