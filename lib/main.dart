import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_housers/helper/routes.dart';
import 'package:smart_housers/pages/houses_page.dart';
import 'package:smart_housers/pages/login.dart';
import 'package:smart_housers/pages/profile_widget.dart';
import 'package:smart_housers/pages/services_page.dart';
import 'package:smart_housers/pages/sign_up.dart';
import 'package:smart_housers/pages/splash.dart';
import 'package:smart_housers/widget/section_widget.dart';
import 'package:smart_housers/widget/feedbacks_widget.dart';

import '../widget/housers_widget.dart';
import '../widget/services_widget.dart';

void main() {
  
  runApp(MaterialApp(
    routes: {
        AppRoutes.splash: (context) => SplashScreen(),
        AppRoutes.login: (context) => login_page(),
        AppRoutes.dash: (context) => ProfileWidget(),
        AppRoutes.services: (context) => ServicesPage(),
        AppRoutes.signup: (context) => Sign_up(),
        AppRoutes.houses: (context) => HousesPage(),

    },
  debugShowCheckedModeBanner: false,
    theme: ThemeData(
    textTheme: GoogleFonts.poppinsTextTheme(),
),
   
  ));
}
