import 'package:material_ui/material_ui.dart';

import '../pages/home/home.dart';
import 'app_theme.dart';

class KalinaApp extends StatelessWidget {
  const KalinaApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Калина Малина',
    debugShowCheckedModeBanner: false,
    theme: buildAppTheme(),
    locale: const Locale('ru'),
    supportedLocales: const [Locale('ru')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    home: const HomePage(),
  );
}
