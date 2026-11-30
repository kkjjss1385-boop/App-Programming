import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:week13_app/main.dart';
import 'package:week13_app/services/fortune_network_service.dart';
import 'package:week13_app/widgets/fortune_bottom_sheet.dart';
import 'package:week13_app/widgets/tarot_card_widget.dart';

/// Test mock service for offline testing.
class MockFortuneNetworkService extends FortuneNetworkService {
  const MockFortuneNetworkService();

  @override
  Future<NetworkAdvice> fetchDailyAdvice() async {
    return const NetworkAdvice(
      advice: 'Stay positive and strong.',
      author: 'Test Oracle',
    );
  }
}

void main() {
  testWidgets('Daily Tarot app with network advice test', (WidgetTester tester) async {
    // Provide standard test surface size
    tester.view.physicalSize = const Size(1080, 2200);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const DailyTarotApp(
        networkService: MockFortuneNetworkService(),
      ),
    );
    await tester.pumpAndSettle();

    // Verify headers and card front
    expect(find.text('오늘의 타로'), findsOneWidget);
    expect(find.textContaining('오늘의 카드를 뽑아보세요'), findsOneWidget);
    expect(find.byType(TarotCardFront), findsOneWidget);
    expect(find.byType(FortuneBottomSheet), findsOneWidget);
    expect(find.text('오늘의 기록에 저장'), findsOneWidget);

    // Verify network advice container is visible with mock content
    expect(find.textContaining('온라인 조언: "Stay positive and strong."'), findsOneWidget);

    // Tap to draw next card
    await tester.tap(find.byType(TarotCardFront));
    await tester.pumpAndSettle();

    // Verify next card '별' is displayed
    expect(find.text('별'), findsWidgets);
  });
}
