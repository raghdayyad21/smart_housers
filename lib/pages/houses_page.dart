import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smart_housers/widget/housers_widget.dart';

class HousesPage extends StatelessWidget {
  const HousesPage({super.key});

  @override
  Widget build(BuildContext context) {
   final houses = ModalRoute.of(context)!.settings.arguments as List<String>;

    return  Scaffold(

      appBar:AppBar(title:Text('Houses')),

      body: GridView.builder(gridDelegate:  const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount:3, 
            crossAxisSpacing: 5, 
            mainAxisSpacing: 10, 
             childAspectRatio: 0.8, 
          ), 
          itemCount: houses.length,
           itemBuilder: (context, index) {
          return HousersWidget(housesName: houses[index]);
          }, 
      
      ),
    );
  }
}