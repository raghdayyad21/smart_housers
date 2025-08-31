import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FeedbacksWidget extends StatelessWidget {
  String title;
  ImageProvider image;
  ImageProvider profile;
   FeedbacksWidget({required this.title,required this.image,required this.profile});

  @override
  Widget build(BuildContext context) {
    return  Row(
        children: [
          Stack(
            clipBehavior:Clip.none ,
            alignment: AlignmentDirectional.centerEnd,
            
            children: [
            Container(
              width: 200,
              height: 100,
               decoration: BoxDecoration(
                image: DecorationImage(image:image ,fit: BoxFit.cover)
                , borderRadius: BorderRadius.all(Radius.circular(20))
                  
               ),
              ),
              Positioned(
                left :130 ,
                child: Container(
                width: 400,
                height: 100,
                padding: EdgeInsets.all(15),
                 decoration: BoxDecoration(
                 borderRadius: BorderRadius.all(Radius.circular(20))
                ,  boxShadow: [
                BoxShadow(color: Colors.grey,offset: Offset(0, 3),blurRadius: 5)
                  ],
                      
                 color: Colors.white
                 ),child:
                  Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [ClipOval(
                   child:  Image(
                  image: profile,   
                      width: 50,
                  height: 50,
                fit: BoxFit.cover,
  ),
                ),Expanded(child:Text(title,style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.bold,),textAlign: TextAlign.center,))],),
                ),
              )
          ],),
        ],
      );
  }
}