import 'package:material_ui/material_ui.dart';

// 2) one small widget: stats
class ProfileStats extends StatelessWidget {
  final int posts;
  const ProfileStats(this.posts, {super.key});

  @override
  Widget build(BuildContext context) => Text('$posts');
}
