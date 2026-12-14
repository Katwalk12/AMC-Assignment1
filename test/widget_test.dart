import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/main.dart';
import 'package:myapp/widgets/chat_popup.dart';

void main() {
  testWidgets('Burger menu navigates between all five sections', (tester) async {
    await tester.pumpWidget(const MyApp());

    // Initial screen is Home.
    expect(find.widgetWithText(AppBar, 'Home'), findsOneWidget);

    for (final label in ['Profile', 'About', 'Settings', 'FAQ', 'Home']) {
      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();

      await tester.tap(
        find.descendant(
          of: find.byType(Drawer),
          matching: find.text(label),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.widgetWithText(AppBar, label), findsOneWidget);
    }
  });

  testWidgets('Lower-right chat button toggles popup and sends messages',
      (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(ChatPopupWindow), findsNothing);

    // Open chat popup via the lower-right FloatingActionButton.
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    expect(find.byType(ChatPopupWindow), findsOneWidget);
    expect(find.text('Support Chat'), findsOneWidget);

    // Send a message inside the popup.
    await tester.enterText(find.byType(TextField), 'Hello support');
    await tester.tap(find.byTooltip('Send message'));
    await tester.pumpAndSettle();

    expect(find.text('Hello support'), findsOneWidget);
    expect(
      find.textContaining('Thanks for your message: "Hello support"'),
      findsOneWidget,
    );

    // Close via the popup header close button.
    await tester.tap(
      find.descendant(
        of: find.byType(ChatPopupWindow),
        matching: find.byTooltip('Close chat'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ChatPopupWindow), findsNothing);

    // Re-open and close using the lower-right FloatingActionButton toggle.
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.byType(ChatPopupWindow), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.byType(ChatPopupWindow), findsNothing);
  });

  testWidgets('Chat popup stays open and keeps messages across page switches',
      (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Keep this message');
    await tester.tap(find.byTooltip('Send message'));
    await tester.pumpAndSettle();

    // Switch to FAQ via the burger menu.
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(Drawer),
        matching: find.text('FAQ'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'FAQ'), findsOneWidget);
    expect(find.byType(ChatPopupWindow), findsOneWidget);
    expect(find.text('Keep this message'), findsOneWidget);
  });
}
