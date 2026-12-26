import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trupet_demo/main.dart';

void main() {
  testWidgets('Renderiza TruPet y filtra productos por Gatos', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const TruPetApp());
    await tester.pumpAndSettle();

    expect(find.text('Snacks para tu peludo'), findsOneWidget);
    expect(find.text('Corazón de Pollo Liofilizado'), findsOneWidget);

    await tester.ensureVisible(find.text('Gatos'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gatos'));
    await tester.pumpAndSettle();

    expect(find.text('Corazón de Pollo Liofilizado'), findsNothing);
    expect(find.text('Salmón Liofilizado para Gatos'), findsOneWidget);
  });
}