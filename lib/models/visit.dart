class Visit {
  final String id;
  final String visitorName;
  final String? visitorPhone;
  final String? hostName;
  final DateTime scheduledStart;
  final DateTime scheduledEnd;
  final String status;
  final String confidentiality;
  final int groupSize;
  final String? siteName;
  final DateTime? checkInAt;
  final DateTime? checkOutAt;

  Visit({
    required this.id,
    required this.visitorName,
    this.visitorPhone,
    this.hostName,
    required this.scheduledStart,
    required this.scheduledEnd,
    required this.status,
    required this.confidentiality,
    required this.groupSize,
    this.siteName,
    this.checkInAt,
    this.checkOutAt,
  });

  factory Visit.fromJson(Map<String, dynamic> json) {
    return Visit(
      id: json['id'],
      visitorName: json['visitor_name'],
      visitorPhone: json['visitor_phone'],
      hostName: json['host_name'],
      scheduledStart: DateTime.parse(json['scheduled_start']),
      scheduledEnd: DateTime.parse(json['scheduled_end']),
      status: json['status'],
      confidentiality: json['confidentiality'] ?? 'standard',
      groupSize: json['group_size'] ?? 1,
      siteName: json['site_name'],
      checkInAt: json['check_in_at'] != null ? DateTime.parse(json['check_in_at']) : null,
      checkOutAt: json['check_out_at'] != null ? DateTime.parse(json['check_out_at']) : null,
    );
  }
}
