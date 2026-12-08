import 'package:material_ui/material_ui.dart';

// 1) one small widget: header
class ProfileHeader extends StatelessWidget {
  final String name; // final: comes from outside
  const ProfileHeader(this.name, {super.key}); // const constructor

  @override
  Widget build(BuildContext context) => Text(name);
}
