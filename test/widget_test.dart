import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kidsguard/main.dart';

void main() {
  testWidgets('parent can open the dashboard and toggle an app block', (tester) async {
    await tester.pumpWidget(const KidsGuardApp());

    await tester.tap(find.text('অভিভাবকের ফোন (Parent)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ড্যাশবোর্ডে প্রবেশ করুন'));
    await tester.pumpAndSettle();

    expect(find.text('কিডসগার্ড ড্যাশবোর্ড'), findsOneWidget);
    expect(find.text('লাইভ লোকেশন'), findsNothing);

    await tester.tap(find.text('অ্যাপস'));
    await tester.pumpAndSettle();

    final youtubeTile = find.ancestor(
      of: find.text('YouTube'),
      matching: find.byType(SwitchListTile),
    );
    final youtubeSwitch = find.descendant(
      of: youtubeTile,
      matching: find.byType(Switch),
    );
    expect(tester.widget<Switch>(youtubeSwitch).value, isFalse);

    await tester.tap(youtubeSwitch);
    await tester.pumpAndSettle();

    expect(tester.widget<Switch>(youtubeSwitch).value, isTrue);
  });
}
