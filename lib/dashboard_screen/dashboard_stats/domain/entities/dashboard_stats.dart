class DashboardStatsEntity {
  final int? total;
  final int? approved;
  final int? pending;
  final int? rejected;

  DashboardStatsEntity({
    required this.total,
    required this.approved,
    required this.pending,
    required this.rejected,
  });
}
