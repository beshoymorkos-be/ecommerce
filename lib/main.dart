import 'package:commerce/core/di/service_locator.dart';
import 'package:commerce/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:commerce/feature/products/presentation/product_screen/product_details.dart';
import 'package:commerce/feature/products/presentation/product_screen/products_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/resources/app_theme.dart';
import 'core/widgets/home_screen.dart';
import 'feature/auth/presentation/screens/log_in.dart';
import 'feature/auth/presentation/screens/sgin_up.dart';

Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
 await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_)=>serviceLocator.get<AuthCubit>(),
     child:  ScreenUtilInit(
    designSize: const Size(430, 932),
    minTextAdapt: true,
    splitScreenMode: true,
    builder: (_ , child) {
      return MaterialApp(debugShowCheckedModeBanner: false,
          theme: AppTheme.themeWhite,
          home: child,
        routes:
          {
            LogIn.routeName:(context)=>LogIn(),
            SignUp.routeName:(context)=>SignUp(),
            HomeScreen.routeName:(context)=>HomeScreen(),
            ProductsScreen.routeName:(context)=>ProductsScreen(
            ),
            ProductDetails.routeName:(context)=>ProductDetails()
          },
          initialRoute: HomeScreen.routeName,

      );
    }
    )
    );
  }
}
