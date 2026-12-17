const venueChecklists = <String, List<String>>{
  'hospital': [
    'Step-free entrance',
    'Ramp',
    'Lift',
    'Accessible route to departments',
    'Accessible toilet',
    'Accessible parking',
    'Accessible reception and service counters',
  ],
  'education': [
    'Step-free entrance',
    'Step-free routes between key buildings',
    'Lift',
    'Accessible toilet',
    'Accessible classrooms and labs',
    'Accessible parking',
  ],
  'hearing_support_school': [
    'Step-free entrance',
    'Step-free routes between key buildings',
    'Accessible toilet',
    'Accessible classrooms and labs',
    'Visual alerts and wayfinding',
    'Accessible drop-off zone',
  ],
  'visual_support_school': [
    'Step-free entrance',
    'Step-free routes between key buildings',
    'Accessible toilet',
    'Accessible classrooms and labs',
    'Tactile and audio wayfinding',
    'Accessible learning materials',
    'Accessible drop-off zone',
  ],
  'public_service': [
    'Step-free entrance',
    'Step-free route to public service areas',
    'Lift',
    'Accessible toilet',
    'Accessible service counter',
    'Accessible parking',
  ],
  'court': [
    'Step-free entrance',
    'Step-free route to courtrooms',
    'Lift',
    'Accessible toilet',
    'Accessible public counters and seating',
    'Accessible parking',
  ],
  'rail_station': [
    'Step-free station entrance',
    'Step-free route to platforms',
    'Lift or ramp between levels',
    'Level boarding or boarding assistance',
    'Accessible toilet',
    'Accessible parking',
    'Accessible drop-off zone',
  ],
  'bus_terminal': [
    'Step-free terminal entrance',
    'Step-free route to boarding bays',
    'Accessible boarding assistance',
    'Accessible toilet',
    'Accessible parking',
    'Accessible drop-off zone',
    'Passenger information announcements and displays',
  ],
  'metro_station': [
    'Step-free station entrance',
    'Step-free route to platforms',
    'Lift to platforms',
    'Accessible fare gate',
    'Accessible toilet',
    'Staff assistance point',
  ],
  'park': [
    'Step-free park entrance',
    'Step-free paths',
    'Accessible toilet',
    'Seating and rest points',
    'Accessible parking',
    'Accessible drop-off zone',
  ],
  'museum': [
    'Step-free entrance',
    'Step-free route to galleries and exhibits',
    'Lift',
    'Accessible toilet',
    'Seating and rest points',
    'Accessible exhibit information',
  ],
  'library': [
    'Step-free entrance',
    'Step-free routes to reading areas and stacks',
    'Accessible library service desk',
    'Lift',
    'Accessible toilet',
    'Accessible computers and workstations',
  ],
  'arts_venue': [
    'Step-free entrance',
    'Step-free route to performance hall',
    'Accessible seating',
    'Lift',
    'Accessible toilet',
    'Accessible parking',
  ],
  'heritage_site': [
    'Step-free visitor entrance',
    'Accessible route to prayer and visitor areas',
    'Accessible toilet',
    'Seating and rest points',
    'Accessible parking',
    'Accessible drop-off zone',
  ],
  'sports_venue': [
    'Step-free entrance',
    'Step-free route to spectator seating',
    'Accessible seating',
    'Accessible toilet',
    'Accessible parking',
    'Accessible drop-off zone',
  ],
  'emergency_service': [
    'Step-free entrance',
    'Accessible reception and waiting area',
    'Accessible toilet',
    'Accessible parking',
  ],
};
const venueCategoryProfiles = <String, String>{
  'Hospital': 'hospital',
  'Education': 'education',
  'Special education school (hearing access)': 'hearing_support_school',
  'Special education school (visual access)': 'visual_support_school',
  'Public service': 'public_service',
  'Court': 'court',
  'Rail station': 'rail_station',
  'Bus terminal': 'bus_terminal',
  'Metro station': 'metro_station',
  'Park': 'park',
  'Museum': 'museum',
  'Library': 'library',
  'Arts & culture': 'arts_venue',
  'Heritage site': 'heritage_site',
  'Sports venue': 'sports_venue',
  'Emergency service': 'emergency_service',
};
const venueProfileLabels = <String, String>{
  'hospital': 'Hospitals',
  'education': 'Universities and colleges',
  'hearing_support_school': 'Schools for deaf and hard-of-hearing students',
  'visual_support_school': 'Schools for blind and low-vision students',
  'public_service': 'Public service offices',
  'court': 'Courts',
  'rail_station': 'Railway stations',
  'bus_terminal': 'Bus terminals',
  'metro_station': 'Metro stations',
  'park': 'Parks and gardens',
  'museum': 'Museums',
  'library': 'Libraries',
  'arts_venue': 'Arts and performance venues',
  'heritage_site': 'Shrines and heritage sites',
  'sports_venue': 'Stadiums and sports venues',
  'emergency_service': 'Emergency services',
};
const legacyFacilityAliases = <String, Map<String, String>>{
  'rail_station': {'Step-free station entrance': 'Step-free entrance'},
  'bus_terminal': {'Step-free terminal entrance': 'Step-free entrance'},
  'metro_station': {'Step-free station entrance': 'Step-free entrance'},
  'park': {'Step-free park entrance': 'Step-free entrance'},
  'heritage_site': {'Step-free visitor entrance': 'Step-free entrance'},
};
final facilities =
    venueChecklists.values.expand((checks) => checks).toSet().toList()..sort();
const legacyFacilities = ['Ramp', 'Lift'];
final reportFacilities = {...facilities, ...legacyFacilities};
const statuses = [
  'Confirmed available',
  'Confirmed unavailable',
  'Needs verification',
  'Not applicable',
];

String facilityProfileFor(Map<String, dynamic> place) {
  final explicit = place['facilityProfile'] as String?;
  if (explicit != null && venueChecklists.containsKey(explicit)) {
    return explicit;
  }
  final category = place['category'] as String? ?? '';
  final mapped = venueCategoryProfiles[category];
  if (mapped != null) return mapped;
  final name = (place['name'] as String? ?? '').toLowerCase();
  if (name.contains('hospital')) return 'hospital';
  if (name.contains('railway station')) return 'rail_station';
  if (name.contains('bus stand') || name.contains('bus terminal')) {
    return 'bus_terminal';
  }
  if (name.contains('metro station')) return 'metro_station';
  if (name.contains('park') || name.contains('garden')) return 'park';
  if (name.contains('museum')) return 'museum';
  if (name.contains('library')) return 'library';
  if (name.contains('stadium') || name.contains('sports')) {
    return 'sports_venue';
  }
  if (name.contains('blind school')) return 'visual_support_school';
  if (name.contains('school')) return 'hearing_support_school';
  if (name.contains('rescue')) return 'emergency_service';
  if (name.contains('shrine') || name.contains('manzil')) {
    return 'heritage_site';
  }
  if (name.contains('arts council')) return 'arts_venue';
  if (name.contains('court')) return 'court';
  if (name.contains('university') || name.contains('college')) {
    return 'education';
  }
  return 'public_service';
}

List<String> checklistFor(Map<String, dynamic> place) =>
    venueChecklists[facilityProfileFor(place)]!;

Map<String, int> checklistStatusCounts(Map<String, dynamic> place) {
  final facts = Map<String, dynamic>.from(place['facilities'] as Map);
  final checklist = checklistFor(place);
  int count(String status) => checklist.where((facility) {
    final fact = facts[facility];
    return fact is Map && fact['status'] == status;
  }).length;
  return {
    'available': count('Confirmed available'),
    'unavailable': count('Confirmed unavailable'),
    'pending': count('Needs verification'),
    'notApplicable': count('Not applicable'),
  };
}

Map<String, dynamic> leadFacilityFor(Map<String, dynamic> place) =>
    Map<String, dynamic>.from(
      (place['facilities'] as Map)[checklistFor(place).first] as Map,
    );

Map<String, dynamic> unknown(String profile) => {
  for (final facility in venueChecklists[profile]!)
    facility: {
      'status': 'Needs verification',
      'source': 'No place-specific accessibility evidence recorded yet',
      'date': '2026-12-15',
    },
};
