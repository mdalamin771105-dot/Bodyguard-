import 'package:flutter_test/flutter_test.dart';
import 'package:kidsguard/main.dart';

void main() {
  testWidgets('parent can open the dashboard', (tester) async {
    await tester.pumpWidget(const KidsGuardApp());

    await tester.tap(find.text('অভিভাবকের ফোন (Parent)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ড্যাশবোর্ডে প্রবেশ করুন'));
    await tester.pumpAndSettle();

    expect(find.text('কিডসগার্ড ড্যাশবোর্ড'), findsOneWidget);
    expect(find.text('লাইভ লোকেশন'), findsNothing);
  });
}
