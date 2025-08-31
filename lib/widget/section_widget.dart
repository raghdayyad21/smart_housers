import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_housers/pages/services_page.dart';

class section_widget extends StatelessWidget {
   String title;
   void Function()? onTub;

   section_widget({
    required this.title,
    this.onTub
  }
  
  );

  @override
  Widget build(BuildContext context) {
    return Row(
    
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      
      children: [Text(title,style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.bold),),
      
      GestureDetector(
        onTap: onTub,
      
        child: Text('All',style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.bold,color:Color(0xffEF4637)),))],);
  }
}
