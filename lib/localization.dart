import 'package:flutter/widgets.dart';

class Local extends InheritedWidget {
  const Local({
    super.key,
    required this.urdu,
    required this.toggle,
    required super.child,
  });

  final bool urdu;
  final VoidCallback toggle;

  static Local of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<Local>()!;

  @override
  bool updateShouldNotify(Local oldWidget) => urdu != oldWidget.urdu;
}

String text(BuildContext context, String english, String urdu) =>
    Local.of(context).urdu ? urdu : english;
