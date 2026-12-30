import 'package:material_ui/material_ui.dart';

extension NavigatorX on BuildContext {
  void goto(Widget page) {
    Navigator.of(this).push(_route(page));
  }

  void back() {
    Navigator.of(this).pop();
  }

  void replace(Widget page) {
    Navigator.of(this).pushReplacement(_route(page));
  }

  MaterialPageRoute<void> _route(Widget page) {
    return MaterialPageRoute<void>(builder: (_) => page);
  }
}
