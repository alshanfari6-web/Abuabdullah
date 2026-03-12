class CaseRecord {
  final int? id;
  final String caseNumber;
  final String title;
  final String type;
  final String date;
  final String status;
  final String location;
  final String relatedPersonIds;
  final String summary;

  const CaseRecord({
    this.id,
    required this.caseNumber,
    required this.title,
    required this.type,
    required this.date,
    required this.status,
    required this.location,
    required this.relatedPersonIds,
    required this.summary,
  });

  CaseRecord copyWith({
    int? id,
    String? caseNumber,
    String? title,
    String? type,
    String? date,
    String? status,
    String? location,
    String? relatedPersonIds,
    String? summary,
  }) {
    return CaseRecord(
      id: id ?? this.id,
      caseNumber: caseNumber ?? this.caseNumber,
      title: title ?? this.title,
      type: type ?? this.type,
      date: date ?? this.date,
      status: status ?? this.status,
      location: location ?? this.location,
      relatedPersonIds: relatedPersonIds ?? this.relatedPersonIds,
      summary: summary ?? this.summary,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'caseNumber': caseNumber,
        'title': title,
        'type': type,
        'date': date,
        'status': status,
        'location': location,
        'relatedPersonIds': relatedPersonIds,
        'summary': summary,
      };

  factory CaseRecord.fromMap(Map<String, dynamic> map) => CaseRecord(
        id: map['id'] as int?,
        caseNumber: map['caseNumber'] ?? '',
        title: map['title'] ?? '',
        type: map['type'] ?? '',
        date: map['date'] ?? '',
        status: map['status'] ?? '',
        location: map['location'] ?? '',
        relatedPersonIds: map['relatedPersonIds'] ?? '',
        summary: map['summary'] ?? '',
      );
}
