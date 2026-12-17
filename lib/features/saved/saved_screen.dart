part of '../../main.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final places = Db.places.where((p) => savedIds.contains(p['id'])).toList();
    return PageFrame(
      title: text(context, 'Saved places', 'محفوظ مقامات'),
      children: [
        Text(
          text(
            context,
            'Your next visit, one tap away.',
            'آپ کا اگلا سفر، صرف ایک کلک پر۔',
          ),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        if (places.isEmpty)
          const EmptyPanel(
            icon: Icons.bookmarks_outlined,
            title: 'Keep your places close',
            body: 'Tap the bookmark on a place to keep it here.',
          ),
        ...places.map(PlaceTile.new),
      ],
    );
  }
}
