import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app/router/app_router.dart';
import 'app/theme/app_theme.dart';
import 'constants/api_constants.dart';
import 'constants/app_constants.dart';
import 'screens/Auth/controller/auth_controller.dart';
import 'screens/Auth/controller/registration_controller.dart';
import 'screens/Auth/repository/auth_repository.dart';
import 'screens/Auth/repository/registration_repository.dart';
import 'screens/find items/controller/finding_controller.dart';
import 'screens/find items/repository/finding_repository.dart';
import 'screens/home/controller/home_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: ApiConstants.supabaseUrl,
    publishableKey: ApiConstants.supabasePublishableKey,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;
    final registrationRepository = RegistrationRepository(supabase);
    final authRepository = AuthRepository(supabase);
    final findingRepository = FindingRepository(supabase);

    return MultiProvider(
      providers: [
        Provider<RegistrationRepository>.value(value: registrationRepository),
        Provider<AuthRepository>.value(value: authRepository),
        Provider<FindingRepository>.value(value: findingRepository),
        ChangeNotifierProvider<RegistrationController>(
          create: (_) => RegistrationController(registrationRepository),
        ),
        ChangeNotifierProvider<AuthController>(
          create: (_) => AuthController(authRepository),
        ),
        ChangeNotifierProvider<HomeController>(
          create: (_) => HomeController(supabase),
        ),
        ChangeNotifierProvider<FindingController>(
          create: (_) => FindingController(findingRepository, supabase),
        ),
      ],
      child: Sizer(
        builder: (context, orientation, deviceType) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: AppConstants.appName,
            routerConfig: MyAppRouter.router,
            theme: AppTheme.lightTheme,
          );
        },
      ),
    );
  }
}
