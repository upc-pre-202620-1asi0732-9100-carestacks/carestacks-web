import 'package:flutter/material.dart';

import 'core/i18n/i18n.dart';
import 'core/theme/theme.dart';
import 'features/auth/presentation/auth_gate_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppLanguage.instance.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Escucha el idioma en la raíz: al cambiarlo, todo el árbol se reconstruye
    // con los nuevos textos sin recargar la página.
    return ValueListenableBuilder<String>(
      valueListenable: AppLanguage.instance,
      builder: (context, _, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'CareConnect',
          theme: AppTheme.light,
          // Intencionalmente sin `const`: una instancia nueva en cada cambio de
          // idioma obliga a reconstruir el árbol (conservando su State) en vez
          // de reutilizar el widget const idéntico.
          // ignore: prefer_const_constructors
          home: CaregiverAuthGate(),
        );
      },
    );
  }
}
