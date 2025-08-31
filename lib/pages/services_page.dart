import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smart_housers/helper/constants.dart';
import 'package:smart_housers/helper/routes.dart';
import 'package:smart_housers/pages/splash.dart';
import 'package:smart_housers/widget/services_widget.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key,arag });

  @override
  Widget build(BuildContext context) {
   final services = ModalRoute.of(context)!.settings.arguments as List<String>;
    return Scaffold(
      body: Center(child: 
 
      ListView.separated(
          separatorBuilder: (context, index) {
          return SizedBox(height: 15,);
        },
         itemBuilder: (BuildContext context, int index) { 
          return  Padding(
          padding: const EdgeInsets.all(8.0),
          child: ServicesWidget(title: services[index], subtitle: 'Description', icon:Image(image: AssetImage('icons/electrician.png'))),
        );
          }, itemCount: services.length, 
      )
      ),
      appBar:AppBar(title:Text('Services') ,
      actions: [InkWell
      (
        onTap:() => Navigator.pushNamedAndRemoveUntil(context, AppRoutes.splash , (route) => false,),
        child: Icon(Icons.logout, color: AppConstants.primaryColor))],
      ) ,
      
    )
    ;
  }
}
