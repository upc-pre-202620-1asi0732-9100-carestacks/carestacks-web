import 'package:carestacks/core/i18n/app_language.dart';
import 'package:carestacks/main.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    // Cada prueba arranca desde el idioma por defecto.
    AppLanguage.instance.value = AppLanguage.defaultLanguage;
  });

  tearDown(() {
    AppLanguage.instance.value = AppLanguage.defaultLanguage;
  });

  Future<void> sizeDesktop(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1440, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  testWidgets(
    'UX-07 (a) switching to EN on the login screen shows English texts',
    (tester) async {
      await sizeDesktop(tester);
      await tester.pumpWidget(const MainApp());
      await tester.pumpAndSettle();

      // Empieza en español.
      expect(find.text('Ingresar'), findsOneWidget);
      expect(find.text('Correo electrónico'), findsOneWidget);
      expect(find.text('Email'), findsNothing);

      // El selector ES/EN está presente; cambiar a EN reconstruye la UI.
      await tester.tap(find.text('EN'));
      await tester.pumpAndSettle();

      expect(find.text('Sign in'), findsWidgets);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      // El español ya no está visible.
      expect(find.text('Ingresar'), findsNothing);
      expect(find.text('Correo electrónico'), findsNothing);
    },
  );

  testWidgets(
    'UX-07 (b) a persisted language and ?lang=en both start in English',
    (tester) async {
      await sizeDesktop(tester);

      // 1. Valor persistido en una sesión anterior.
      SharedPreferences.setMockInitialValues({'app_language': 'en'});
      AppLanguage.instance.value = AppLanguage.defaultLanguage;
      await AppLanguage.instance.init();
      expect(AppLanguage.instance.value, 'en');

      await tester.pumpWidget(const MainApp());
      await tester.pumpAndSettle();
      expect(find.text('Sign in'), findsWidgets);
      expect(find.text('Ingresar'), findsNothing);

      // 2. ?lang=en en la URL gana y queda persistido.
      SharedPreferences.setMockInitialValues({});
      AppLanguage.instance.value = AppLanguage.defaultLanguage;
      await AppLanguage.instance.init(
        uri: Uri.parse('https://app.test/?lang=en'),
      );
      expect(AppLanguage.instance.value, 'en');
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('app_language'), 'en');
    },
  );
}
