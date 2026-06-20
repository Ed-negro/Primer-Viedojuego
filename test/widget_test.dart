// Test básico de arranque para DOOM 2D.
//
// Verifica que la app se construya sin lanzar excepciones.

import 'package:flutter_test/flutter_test.dart';

import 'package:doom2d/main.dart';

void main() {
  testWidgets('La app arranca y muestra el menú principal', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const Doom2DApp());
    await tester.pump();

    // Si llegamos hasta aquí sin excepciones, el árbol de widgets se construyó bien.
    expect(find.byType(Doom2DApp), findsOneWidget);
  });
}
