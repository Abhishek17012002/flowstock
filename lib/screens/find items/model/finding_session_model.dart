class FindingSession {
  final String id;
  final String taskName;
  final String status;
  final DateTime? createdAt;
  final DateTime? completedAt;
  final String? createdBy;

  const FindingSession({
    required this.id,
    required this.taskName,
    this.status = 'active',
    this.createdAt,
    this.completedAt,
    this.createdBy,
  });

  bool get isCompleted => status.toLowerCase() == 'completed';
  bool get isActive => status.toLowerCase() == 'active';

  factory FindingSession.fromMap(Map<String, dynamic> map) {
    return FindingSession(
      id: map['id']?.toString() ?? '',
      taskName: map['task_name'] as String? ?? 'Unnamed Task',
      status: map['status'] as String? ?? 'active',
      createdAt: map['created_at'] != null
          ? DateTime.tryParse(map['created_at'].toString())
          : null,
      completedAt: map['completed_at'] != null
          ? DateTime.tryParse(map['completed_at'].toString())
          : null,
      createdBy: map['created_by'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    final data = <String, dynamic>{
      'task_name': taskName,
      'status': status,
    };
    if (createdAt != null) {
      data['created_at'] = createdAt!.toIso8601String();
    }
    if (completedAt != null) {
      data['completed_at'] = completedAt!.toIso8601String();
    }
    if (createdBy != null) {
      data['created_by'] = createdBy;
    }
    return data;
  }

  FindingSession copyWith({
    String? id,
    String? taskName,
    String? status,
    DateTime? createdAt,
    DateTime? completedAt,
    String? createdBy,
  }) {
    return FindingSession(
      id: id ?? this.id,
      taskName: taskName ?? this.taskName,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      createdBy: createdBy ?? this.createdBy,
    );
  }
}

