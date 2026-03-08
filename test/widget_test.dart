import 'package:flutter_test/flutter_test.dart';
import 'package:gui/main.dart'; // Asegúrate de que 'gui' sea el nombre de tu proyecto

void main() {
  testWidgets('Prueba de carga de Limbus Guide ES', (WidgetTester tester) async {
    // 1. Cargamos la aplicación (Cambiado de MyApp a LimbusGuideApp)
    await tester.pumpWidget(const LimbusGuideApp());

    // 2. Verificamos que el título de la AppBar aparezca en pantalla
    // En lugar de buscar un contador, buscamos el texto de tu guía
    expect(find.text('Limbus Guide ES - Pecadores'), findsOneWidget);

    // 3. Verificamos que al menos un nombre de pecador esté en la lista inicial
    expect(find.text('Yi Sang'), findsOneWidget);

    // 4. Verificamos que no existan cosas de la app de ejemplo vieja
    expect(find.text('0'), findsNothing);
  });
}