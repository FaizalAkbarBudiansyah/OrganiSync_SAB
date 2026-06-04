class MonthlyReportModel {
  final String id;
  final String? organizationId;
  final int month;
  final int year;
  final int totalIncome;
  final int totalExpense;
  final int balance;
  final int totalActivities;
  final int totalAspirations;
  final int pendingAspirations;
  final int repliedAspirations;
  final String status; // draft, submitted, closed
  final DateTime? closedAt;
  final String? closedBy; // userId

  MonthlyReportModel({
    required this.id,
    required this.organizationId,
    required this.month,
    required this.year,
    required this.totalIncome,
    required this.totalExpense,
    required this.balance,
    required this.totalActivities,
    required this.totalAspirations,
    required this.pendingAspirations,
    required this.repliedAspirations,
    this.status = 'draft',
    this.closedAt,
    this.closedBy,
  });

  MonthlyReportModel copyWith({
    String? id,
    String? organizationId,
    int? month,
    int? year,
    int? totalIncome,
    int? totalExpense,
    int? balance,
    int? totalActivities,
    int? totalAspirations,
    int? pendingAspirations,
    int? repliedAspirations,
    String? status,
    DateTime? closedAt,
    String? closedBy,
  }) {
    return MonthlyReportModel(
      id: id ?? this.id,
      organizationId: organizationId ?? this.organizationId,
      month: month ?? this.month,
      year: year ?? this.year,
      totalIncome: totalIncome ?? this.totalIncome,
      totalExpense: totalExpense ?? this.totalExpense,
      balance: balance ?? this.balance,
      totalActivities: totalActivities ?? this.totalActivities,
      totalAspirations: totalAspirations ?? this.totalAspirations,
      pendingAspirations: pendingAspirations ?? this.pendingAspirations,
      repliedAspirations: repliedAspirations ?? this.repliedAspirations,
      status: status ?? this.status,
      closedAt: closedAt ?? this.closedAt,
      closedBy: closedBy ?? this.closedBy,
    );
  }

  factory MonthlyReportModel.fromJson(Map<String, dynamic> json) {
    return MonthlyReportModel(
      id: json['id'] as String,
      organizationId: json['organizationId'] as String?,
      month: json['month'] as int,
      year: json['year'] as int,
      totalIncome: json['totalIncome'] as int,
      totalExpense: json['totalExpense'] as int,
      balance: json['balance'] as int,
      totalActivities: json['totalActivities'] as int,
      totalAspirations: json['totalAspirations'] as int,
      pendingAspirations: json['pendingAspirations'] as int,
      repliedAspirations: json['repliedAspirations'] as int,
      status: json['status'] as String? ?? 'draft',
      closedAt: json['closedAt'] != null ? DateTime.parse(json['closedAt'] as String) : null,
      closedBy: json['closedBy'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'organizationId': organizationId,
      'month': month,
      'year': year,
      'totalIncome': totalIncome,
      'totalExpense': totalExpense,
      'balance': balance,
      'totalActivities': totalActivities,
      'totalAspirations': totalAspirations,
      'pendingAspirations': pendingAspirations,
      'repliedAspirations': repliedAspirations,
      'status': status,
      'closedAt': closedAt?.toIso8601String(),
      'closedBy': closedBy,
    };
  }
}
