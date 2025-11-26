import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce/core/data/datasource/storage_local_data_source.dart';
import 'package:ecommerce/features/auth/presentation/view/auth_screen.dart';
import 'package:ecommerce/features/auth/presentation/view/sign_up_screen.dart';
import 'package:ecommerce/features/cart/presentation/pages/cart_page.dart';
import 'package:ecommerce/features/faourit/presentation/pages/favorites_page.dart';
import 'package:ecommerce/features/home/presentation/pages/home_screen.dart';
import 'package:ecommerce/features/onboarding/presentation/onboarding_screen.dart';
import 'package:ecommerce/features/splash/presentation/splash_screen.dart';
import 'package:ecommerce/features/welcome/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/config/app_theme.dart';
import 'core/presentation/cubit/localization_cubit.dart';
import 'core/presentation/cubit/theme_cubit.dart';
import 'features/home/presentation/pages/products_page.dart';

class MyApp extends StatelessWidget {
  final StorageLocalDataSource storage;
  const MyApp({super.key, required this.storage});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => LocalizationCubit(storage)..loadLocale(),
            ),
          ],
          child: BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'Flutter Ecommerce',
                locale: context.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
                theme: AppTheme.lightTheme(context.locale),
                darkTheme: AppTheme.darkTheme(context.locale),
                themeMode: themeMode,
                initialRoute: '/splash',
                routes: {
                  '/splash': (context) => const SplashScreen(),
                  '/onboarding': (context) => const OnboardingScreen(),
                  '/home': (context) => const HomeScreen(),
                  '/login': (context) => const AuthScreen(),
                  '/signup': (context) => const SignUpScreen(),
                  '/welcome': (context) => const WelcomeScreen(),
                  '/wishlist': (context) => const WishlistPage(),
                  '/cart': (context) => const CartPage(),
                  '/products': (context) => const ProductsPage(),
                },
              );
            },
          ),
        );
      },
    );
  }
}
