import 'package:aajiva_project/module/auth/views/login_screen.dart';
import 'package:aajiva_project/module/auth/views/otp_screen.dart';
import 'package:aajiva_project/module/categories/views/category_screen.dart';
import 'package:aajiva_project/module/home/views/home_screen.dart';
import 'package:aajiva_project/module/profile/views/profile_screen.dart';
import 'package:aajiva_project/module/splash/splash_screen.dart';
import 'package:aajiva_project/module/wishlist/views/wishlist_screen.dart';
import 'package:get/get.dart';

import '../module/bottom_navBar/bottom_nav_bar.dart';

class AppRoutes {
  static final routes = [
    GetPage(
      name: "/",
       //name: "/splash",
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: "/login",
      page: () => const LoginScreen(),
    ),
    GetPage(
      name: "/otp",
      page: () => const OtpScreen(),
    ),
    GetPage(
      name: "/homescreen",
      page: () => const HomeScreen(),
    ),
    GetPage(
      name: "/wishlist",
      page: () => const WishlistScreen(),
    ),
    GetPage(
      name: "/logoutprofile",
      page: () => const LogoutProfileScreen(),
    ),
    GetPage(
      name: "/category",
      page: () => const CategoryScreen(),
    ),
    GetPage(
      name: "/bottomnav",
      page: () => const CustomBottomNavPage(),
    ),

  ];

}