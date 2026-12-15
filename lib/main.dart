import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';

void main() {
  runApp(const StudentsApp());
}

class StudentsApp extends StatelessWidget {
  const StudentsApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF37846F);

    return GetMaterialApp(
      title: 'UCAS Students - Dev by: Oday Alqarra',
      debugShowCheckedModeBanner: false,
      builder: (context, child) => Theme(
        data: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: primaryColor,
            primary: primaryColor,
            surface: const Color(0xFFF5F6F4),
          ),
          scaffoldBackgroundColor: const Color(0xFFF5F6F4),
          appBarTheme: const AppBarTheme(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
          useMaterial3: true,
        ),
        child: child ?? const SizedBox.shrink(),
      ),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('en', 'US')],
      initialRoute: AppRoutes.students,
      getPages: AppPages.pages,
    );
  }
}
