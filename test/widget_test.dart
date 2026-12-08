import 'package:flutter_test/flutter_test.dart';
import 'package:lesson_03_widget_composition/main.dart';
import 'package:lesson_03_widget_composition/widgets/profile_actions.dart';
import 'package:lesson_03_widget_composition/widgets/profile_header.dart';
import 'package:lesson_03_widget_composition/widgets/profile_stats.dart';

void main() {
  testWidgets('the screen is composed of three small widgets in order',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(ProfileHeader), findsOneWidget);
    expect(find.byType(ProfileStats), findsOneWidget);
    expect(find.byType(ProfileActions), findsOneWidget);

    expect(find.text('Ahmed'), findsOneWidget);
    expect(find.text('42'), findsOneWidget);
    expect(find.text('Follow'), findsOneWidget);
  });
}
