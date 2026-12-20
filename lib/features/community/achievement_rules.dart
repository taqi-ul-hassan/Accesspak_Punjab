/// Device-local progress based only on recorded approved observations.
/// These milestones never assert that a venue is accessible.
class MappingAchievement {
  const MappingAchievement(this.title, this.description, this.unlocked);
  final String title;
  final String description;
  final bool unlocked;
}

List<MappingAchievement> mappingAchievements(
  List<Map<String, dynamic>> reports,
) {
  final approved = reports.where((r) => r['state'] == 'approved').toList();
  final venueIds = approved
      .map((r) => r['placeId'])
      .whereType<String>()
      .where((id) => id.isNotEmpty)
      .toSet();
  return [
    MappingAchievement(
      'First approved observation',
      'One observation was approved in this local record.',
      approved.isNotEmpty,
    ),
    MappingAchievement(
      'Five approved observations',
      'Five observations were approved in this local record.',
      approved.length >= 5,
    ),
    MappingAchievement(
      'Three places mapped',
      'Approved observations cover three different places.',
      venueIds.length >= 3,
    ),
  ];
}
