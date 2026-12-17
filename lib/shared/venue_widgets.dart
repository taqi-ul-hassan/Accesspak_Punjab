part of '../main.dart';

class FacilityReferenceCard extends StatelessWidget {
  const FacilityReferenceCard({
    super.key,
    required this.facility,
    required this.status,
    required this.source,
    required this.date,
    required this.imageAsset,
  });

  final String facility;
  final String status;
  final String source;
  final String date;
  final String? imageAsset;

  @override
  Widget build(BuildContext context) {
    final isAvailable = status == 'Confirmed available';
    final isUnavailable = status == 'Confirmed unavailable';
    final isNotApplicable = status == 'Not applicable';
    final tone = isAvailable
        ? green
        : isUnavailable
        ? Colors.red
        : isNotApplicable
        ? Colors.blueGrey
        : Colors.orange;
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      isAvailable
                          ? Icons.check_circle_rounded
                          : isUnavailable
                          ? Icons.cancel_rounded
                          : isNotApplicable
                          ? Icons.remove_circle_outline_rounded
                          : Icons.help_outline_rounded,
                      size: 18,
                      color: tone,
                    ),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        facility,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: tone.withValues(alpha: .1),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    statusLabel(status),
                    style: TextStyle(
                      color: tone,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  '$source · $date',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10,
                    height: 1.25,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 100,
              height: 90,
              child: imageAsset == null
                  ? const ColoredBox(
                      color: Color(0xffedf2ef),
                      child: Icon(Icons.photo_outlined, size: 30),
                    )
                  : Image.asset(
                      imageAsset!,
                      fit: BoxFit.cover,
                      semanticLabel: facility,
                      errorBuilder: (_, _, _) => const ColoredBox(
                        color: Color(0xffedf2ef),
                        child: Icon(Icons.photo_outlined, size: 30),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class VisitBanner extends StatelessWidget {
  const VisitBanner({super.key});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xff124d3e), Color(0xff248266)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(28),
      boxShadow: [
        BoxShadow(
          color: green.withValues(alpha: .16),
          blurRadius: 22,
          offset: const Offset(0, 9),
        ),
      ],
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                text(
                  context,
                  'A LITTLE MORE CONFIDENCE',
                  'زیادہ اعتماد کے ساتھ',
                ),
                style: const TextStyle(
                  color: Color(0xffc3e7d6),
                  fontSize: 11,
                  letterSpacing: 1.6,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                text(
                  context,
                  'Every visit\nstarts here.',
                  'ہر سفر\nیہاں سے شروع ہوتا ہے۔',
                ),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 31,
                  height: 1.15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        const Icon(
          Icons.accessible_forward_rounded,
          size: 70,
          color: Color(0xffc3e7d6),
        ),
      ],
    ),
  );
}
