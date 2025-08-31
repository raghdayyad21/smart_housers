import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smart_housers/helper/constants.dart';
import 'package:smart_housers/pages/splash.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Center(child: Text('Services') ,)),
      appBar:AppBar(title:Text('Services') ,
      actions: [InkWell
      (
        onTap:() => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>  SplashScreen()
        
        ),(route) => false,),
        child: Icon(Icons.logout, color: AppConstants.primaryColor))],
      ) ,
    )
    ;
  }
}
