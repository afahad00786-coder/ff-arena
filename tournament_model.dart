class Tournament {
  final String id;
  final String title;
  final String mode;
  final int entryFee;
  final int prizePool;
  final int maxSlots;
  final int joinedSlots;
  final String map;
  final DateTime matchTime;
  final String status;

  const Tournament({
    required this.id,
    required this.title,
    required this.mode,
    required this.entryFee,
    required this.prizePool,
    required this.maxSlots,
    required this.joinedSlots,
    required this.map,
    required this.matchTime,
    required this.status,
  });
}
