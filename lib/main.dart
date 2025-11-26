import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:ecommerce/core/config/app_theme.dart';
import 'package:ecommerce/core/data/datasource/storage_local_data_source.dart';
import 'package:ecommerce/core/presentation/cubit/theme_cubit.dart';
import 'package:ecommerce/features/auth/presentation/view/auth_screen.dart';
import 'package:ecommerce/features/auth/presentation/view/sign_up_screen.dart';
import 'package:ecommerce/features/cart/data/cart_item_model.dart';
import 'package:ecommerce/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:ecommerce/features/cart/presentation/pages/cart_page.dart';
import 'package:ecommerce/features/faourit/data/favourit_item_model.dart';
import 'package:ecommerce/features/faourit/presentation/cubit/favorite_cubit.dart';
import 'package:ecommerce/features/faourit/presentation/pages/favorites_page.dart';
import 'package:ecommerce/features/home/presentation/pages/home_screen.dart';
import 'package:ecommerce/features/home/presentation/pages/products_page.dart';
import 'package:ecommerce/features/onboarding/presentation/onboarding_screen.dart';
import 'package:ecommerce/features/splash/presentation/splash_screen.dart';
import 'package:ecommerce/features/welcome/welcome_screen.dart';

import 'core/services/auth_service.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  // ==> initialize easy localization
  await EasyLocalization.ensureInitialized();

  // ==> initialize Hive
  await Hive.initFlutter();
  await StorageLocalDataSource.init();
  final storage = StorageLocalDataSource.instance;

  // ==> register adapters
  if (!Hive.isAdapterRegistered(2)) {
    Hive.registerAdapter(CartItemAdapter());
  }
  if (!Hive.isAdapterRegistered(3)) {
    Hive.registerAdapter(FavoriteItemAdapter());
  }
  final favBox = await Hive.openBox<FavoriteItem>('favoritesBox');
  final cartBox = await Hive.openBox<CartItem>('cartBox');

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/langs',
      fallbackLocale: const Locale('en'),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => AuthCubit(AuthService())),
          BlocProvider(create: (_) => FavoritesCubit(favBox)),
          BlocProvider(create: (_) => CartCubit(cartBox)),
          BlocProvider(create: (_) => ThemeCubit(storage)..loadTheme()),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        return ScreenUtilInit(
          designSize: const Size(375, 812),
          minTextAdapt: true,
          builder: (context, child) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'LoOpLook E-commerce',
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
        );
      },
    );
  }
}
