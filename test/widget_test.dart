
import 'package:flutter_test/flutter_test.dart';
import 'package:medifind/app.dart';

void main() {
  testWidgets('MediFind navigates from splash to login',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MediFindApp());

    expect(find.text('MediFind'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to MediFind'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
  });
}
