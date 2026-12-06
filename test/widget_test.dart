import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:alba_dogam/category_detail_screen.dart';

void main() {
  testWidgets('업종 상세 화면에서 업무 흐름 탭 선택 시 목록이 갱신된다', (WidgetTester tester) async {
    // 1. 준비 (Arrange): 카페 상세 화면 진입, 기본 탭은 '기초 용어'
    await tester.pumpWidget(
      const MaterialApp(home: CategoryDetailScreen()),
    );

    expect(find.text('린싱'), findsOneWidget);
    expect(find.text('오픈 → 피크타임 응대 → 재고 보충 → 마감'), findsNothing);

    // 2. 실행 (Act): 상단 세그먼트 탭에서 '업무 흐름' 탭 선택
    await tester.tap(find.text('업무 흐름'));
    await tester.pump();

    // 3. 검증 (Assert): 기초 용어 카드는 사라지고 업무 흐름 카드가 렌더링됨
    expect(find.text('린싱'), findsNothing);
    expect(find.text('오픈 → 피크타임 응대 → 재고 보충 → 마감'), findsOneWidget);
  });
}