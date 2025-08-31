import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_housers/pages/login.dart';
import 'package:smart_housers/pages/profile_widget.dart';
import 'package:smart_housers/pages/splash.dart';
import 'package:smart_housers/widget/section_widget.dart';
import 'package:smart_housers/widget/feedbacks_widget.dart';

import '../widget/housers_widget.dart';
import '../widget/services_widget.dart';

void main() {
  
  runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
    theme: ThemeData(
    textTheme: GoogleFonts.poppinsTextTheme(),
),
    home:SplashScreen(),
  ));
}
