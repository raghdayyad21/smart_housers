import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HousersWidget extends StatelessWidget {
  String housesName;
   HousersWidget({required this.housesName});

  @override
  Widget build(BuildContext context) {
    return           Container(
            padding: EdgeInsets.all(15),
            margin: EdgeInsets.symmetric(horizontal: 10),
            height: 150,
            width: 100,
            decoration: BoxDecoration(
             shape: BoxShape.rectangle,
             borderRadius: BorderRadius.all(Radius.circular(16)) ,
             color:Colors.white ,
              boxShadow: [
                  BoxShadow(color: Colors.grey,offset: Offset(0, 3),blurRadius: 5)
                ]
            ),
            child: Column(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [ Container(
              width: 60,
              height:60 ,
              decoration:
             
               BoxDecoration(
               //  image: DecorationImage(image: AssetImage('images/profile.png'),fit: BoxFit.cover),
                border:Border.all(color: Color(0xffFDEDEB),width: 8),
                shape: BoxShape.circle,
          
            ),child: ClipOval(
               child: Image.asset(
              'icons/profile.png',
               fit: BoxFit.cover,
            ),
            ),
            ),Text(housesName,style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.bold),overflow:TextOverflow.ellipsis,)],),)
;
  }
}
