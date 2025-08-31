import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_housers/helper/constants.dart';
import 'package:smart_housers/helper/routes.dart';
import 'package:smart_housers/pages/services_page.dart';
import 'package:smart_housers/widget/feedbacks_widget.dart';
import 'package:smart_housers/widget/housers_widget.dart';
import 'package:smart_housers/widget/section_widget.dart';
import 'package:smart_housers/widget/services_widget.dart';

class ProfileWidget extends StatelessWidget {
  
   ProfileWidget({super.key});
   List<String> servicesName = [
    'electrical',
    'educational',
    'plumbing',
    'painting',
   ];
   List<String> housesName = [
   'Tobial \n teef',
    'Queen \n Needle',
    'Joan \n Blessing' ,
    'Raghd \n ayyad'
   ];
  @override
  Widget build(BuildContext context) {
    String email =ModalRoute.of(context)!.settings.arguments as String;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
    theme: ThemeData(
                textTheme: GoogleFonts.poppinsTextTheme( Theme.of(context).textTheme, ),
),
    home: Scaffold(appBar: AppBar(
      title: Text('Profile',style: GoogleFonts.poppins( fontWeight: FontWeight.bold)
      ,),
      actionsPadding: EdgeInsets.only(right: 10),
      actions: [
        InkWell(
          onTap:() =>showMessgae(context,'Hello Raghd'),
          child: Image.asset('icons/Menu.png'))
      
      ],),
       
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14.0),
        child: SingleChildScrollView(
          child: 
         Column(
          children:
         [Row(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment. center,
          children: [
          Container(
            width: 80,
            height: 80,
            decoration:
        
             BoxDecoration(
              border:Border.all(color:AppConstants.light_primary_color,width: 8),
              shape: BoxShape.circle,
        
          ),child: ClipOval(
             child: Image.asset(
            'icons/profile.png',
             fit: BoxFit.cover,
          ),
          ),
          ),
         Column(
          crossAxisAlignment: CrossAxisAlignment.start,
           spacing: 5,
          children: [Text('Adewale Taiwo',style: TextStyle(fontSize: 20,color: Colors.black,),),Text('House Manager',style: TextStyle(color: AppConstants.primaryColor,fontSize:14 ,fontWeight: FontWeight.bold),),Text(email,style: TextStyle(color: Colors.black),)],)
        ]
        ,)
        ,
            
         Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
             
            Expanded(
              child: Container(
                
               padding: EdgeInsets.all(25),
               margin: EdgeInsets.all(32),
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                  color:AppConstants.light_primary_color,
                  boxShadow: [
                    BoxShadow(color: Colors.grey,offset: Offset(0, 3),blurRadius: 5)
                  ]
                ),
                child: Column(
                  spacing: 5,
                  mainAxisAlignment: MainAxisAlignment.center,
              children: [Text('Wallet Balance :',style: GoogleFonts.poppins(fontSize: 14,color: Colors.black,fontWeight: FontWeight.w500),),Text('\$5046.57',style: GoogleFonts.poppins(fontSize: 19,color: Color(0xffEF4637),fontWeight: FontWeight.w600),),SizedBox(height: 10,),Text('Total Service',style: GoogleFonts.poppins(fontSize: 11,color: Colors.black,fontWeight: FontWeight.w600),),Text('24',style: GoogleFonts.poppins(fontSize: 19,color: Color(0xffEF4637),fontWeight: FontWeight.w600),),],
                      ),),
            )
          ,
          Expanded(
            child: Container(
              height: 175,
              padding: EdgeInsets.all(32),
               margin: EdgeInsets.all(30),
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                   boxShadow: [
                    BoxShadow(color: Colors.grey,offset: Offset(0, 3),blurRadius: 5)
                  ],
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                  color: AppConstants.primaryColor,
                ),
                child: Column(
                  spacing:AppConstants.height ,
                  mainAxisAlignment: MainAxisAlignment.center,
                  
              children: [Align(
                alignment: Alignment.topRight,
                child: Text('Master Card',textAlign: TextAlign.start,style: GoogleFonts.poppins(fontSize: 11,color: Colors.white,fontWeight: FontWeight.w500),)),SizedBox(height: AppConstants.height,),Text('5999-XXXX',style: GoogleFonts.poppins(fontSize: 15,color: Colors.white,fontWeight: FontWeight.w600),),Text('Adewale T.',style: GoogleFonts.poppins(fontSize: 15,color: Colors.white,fontWeight: FontWeight.w600)),],
            ),),
          )
           ]),
         
      
        section_widget(title: 'Houses', onTub: () {
          Navigator.pushNamed(context, AppRoutes.houses,arguments: housesName);
        },)
       ,SizedBox(height: 20,)
       ,SingleChildScrollView(
        scrollDirection: Axis.horizontal,
         child: Row(
          children: [
          Card(
             color:Colors.white ,
             shape:RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)
             ) ,
             elevation: 5,
             shadowColor: Colors.grey,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 25.0,horizontal: 13),
              child: Column(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [CircleAvatar(radius: 25,child:Icon(Icons.add,color: Colors.white,) ,backgroundColor:AppConstants.primaryColor,),Text('Add \n Workers ',style:GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.bold,),overflow:TextOverflow.ellipsis,textAlign: TextAlign.center,)],),
            ),)
             ,     HousersWidget(housesName: housesName[0])    ,
                   HousersWidget(housesName: housesName[1],)    ,
                   HousersWidget(housesName:housesName[2] ,)    ,
                   HousersWidget(housesName: housesName[3])    ,
            ],
            ),
       )
      
         ,SizedBox(height: 20,),
         section_widget(title: 'Services', onTub: () {
            Navigator.pushNamed(context, AppRoutes.services,arguments: servicesName
            );
         },)
      ,SizedBox(height: 20,)
       ,Column(
        spacing: 15,
        children: [
        ServicesWidget(title: 'Electrical', subtitle: 'Description', icon:Image(image: AssetImage('icons/electrician.png')) ),
        ServicesWidget(title: 'Others', subtitle: 'Description', icon:Image(image: AssetImage('icons/helmet.png')) )
       ],)
       
       
        ,SizedBox(height: 20,)
      ,
         section_widget(title: 'Feedback')
   ,     SizedBox(height: 20,)
      ,
      SizedBox(height: 10,),

      Column(
      spacing: 20,        
        children: [
        
          FeedbacksWidget(title: 'Perfect Work through all June month', image: AssetImage('images/work.jpg'), profile: AssetImage('icons/profile.png')),
          FeedbacksWidget(title: 'Perfect Work through all June month', image: AssetImage('images/work2.jpg'), profile: AssetImage('icons/profile.png')),

        ],
      )
      
      ,
        ],)
        )
   ,
      ) ,
      ),
    );
  }
}
