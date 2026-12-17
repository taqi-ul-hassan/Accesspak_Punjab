enum FacilityStatus {
  available('Confirmed available'),
  unavailable('Confirmed unavailable'),
  unknown('Needs verification'),
  notApplicable('Not applicable');

  const FacilityStatus(this.label);
  final String label;
}

class FacilityObservation {
  const FacilityObservation(this.status, this.isScenario);
  final FacilityStatus status;
  final bool isScenario;

  factory FacilityObservation.fromRecord(Map record) {
    final source = record['source'];
    final scenario =
        record['sampleScenario'] == true ||
        (source is String &&
            (source.toLowerCase().contains('sample scenario') ||
                source.startsWith('PRIVATE DEMO SIMULATION:')));
    return FacilityObservation(
      FacilityStatus.values.firstWhere(
        (value) => value.label == record['status'],
        orElse: () => FacilityStatus.unknown,
      ),
      scenario,
    );
  }

  static Map forDirectory(Map record) {
    final observation = FacilityObservation.fromRecord(record);
    if (!observation.isScenario) return record;
    return {
      ...record,
      'sampleScenario': true,
      'scenarioStatus': record['scenarioStatus'] ?? record['status'],
      'status': FacilityStatus.unknown.label,
    };
  }
}
