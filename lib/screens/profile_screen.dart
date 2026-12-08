import 'package:material_ui/material_ui.dart';

import '../widgets/profile_actions.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_stats.dart';

// 4) composition: the screen = small widgets in order
class ProfileScreen extends StatelessWidget {
  final String name;
  final int posts;
  const ProfileScreen({super.key, required this.name, required this.posts});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProfileHeader(name),
        ProfileStats(posts),
        const ProfileActions(),
      ],
    );
  }
}
