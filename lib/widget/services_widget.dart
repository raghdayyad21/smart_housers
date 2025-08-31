import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ServicesWidget extends StatelessWidget {
  String title,subtitle;
  Image icon;
   ServicesWidget({required this.title,required this.subtitle,required this.icon});
   
  @override
  Widget build(BuildContext context) {
    return  Container(
          padding: EdgeInsets.all(14),
          margin: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.all(Radius.circular(16)),
            boxShadow: [
              BoxShadow(color: Colors.grey,offset: Offset(0, 3),blurRadius: 5)
            ]
          ),
          child: ListTile(
            leading: icon,
            trailing: Icon(Icons.arrow_forward,color: Colors.black,),
            title: Text(title,style: GoogleFonts.poppins(color: Colors.black,fontSize: 17,fontWeight: FontWeight.bold)),
            subtitle: Text(subtitle,style: GoogleFonts.poppins(color: Colors.grey,fontSize: 15)),
          ),
        );
  }
}
