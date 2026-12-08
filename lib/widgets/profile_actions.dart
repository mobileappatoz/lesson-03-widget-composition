import 'package:material_ui/material_ui.dart';

// 3) one small widget: actions
class ProfileActions extends StatelessWidget {
  const ProfileActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        SizedBox(width: 8),
        Text('Follow'),
      ],
    );
  }
}
