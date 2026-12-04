import '../config/api_config.dart';
import '../models/visit.dart';
import 'api_service.dart';

class VisitService {
  final ApiService _api = ApiService();

  Future<List<Visit>> list({String? status, String? date}) async {
    final query = <String, dynamic>{};
    if (status != null) query['status'] = status;
    if (date != null) query['date'] = date;

    final response = await _api.get(ApiConfig.visits, query: query);
    final data = response.data['data'] as List;
    return data.map((json) => Visit.fromJson(json)).toList();
  }

  Future<Visit> create({
    required String visitorName,
    String? visitorPhone,
    required DateTime scheduledStart,
    required DateTime scheduledEnd,
    String confidentiality = 'standard',
    int groupSize = 1,
  }) async {
    final response = await _api.post(ApiConfig.visits, data: {
      'visitor_name': visitorName,
      'visitor_phone': visitorPhone,
      'scheduled_start': scheduledStart.toUtc().toIso8601String(),
      'scheduled_end': scheduledEnd.toUtc().toIso8601String(),
      'confidentiality': confidentiality,
      'group_size': groupSize,
    });
    return Visit.fromJson(response.data['visit']);
  }

  Future<Visit> show(String id) async {
    final response = await _api.get('${ApiConfig.visits}/$id');
    return Visit.fromJson(response.data);
  }

  Future<void> cancel(String id, String reason) async {
    await _api.post('${ApiConfig.visits}/$id/cancel', data: {'reason': reason});
  }
}
