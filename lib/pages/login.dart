
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smart_housers/helper/constants.dart';
import 'package:smart_housers/pages/profile_widget.dart';
import 'package:smart_housers/pages/sign_up.dart';
import 'package:smart_housers/widget/custom_text_feild.dart';

class login_page extends StatelessWidget {

      login_page({super.key});
      final GlobalKey<FormState>_forKey=GlobalKey<FormState>();

 



  @override
  Widget build(BuildContext context) {


    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all( 50.0),
        
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Form(
              key:_forKey ,
              child: Column(
                children: [
                      Text(
                        'Welcom in Our App (Login IN)',
                        style: AppConstants.primary_numbers_text_style,
                      ),
                              SizedBox(height: 40),
                      Text(
                        'sign in to access your account',
                        style: TextStyle(fontSize: 12),
                      ),
              
                      SizedBox(height: 40),
                      CustomTextFeild(
                      customValidaor: (value) {
                        if(value!.isEmpty) return'enter valid email';
                        if(!value.contains('@')) return'your email not contains @';
                        if(!value.contains('.com')) return'your email not contains .com';
                         return null;
                      },
                      hint: 'enter your Email', icon: Icons.email),
                       SizedBox(height: 40),
                      CustomTextFeild(
                        customValidaor: (value) {
                          if(value!.isEmpty) return'enter valid password';
                           if(value.contains('*')||value.contains('#')) return null;
            
                          if(!value.contains(RegExp(r'[!@#$%^&*]')))return'your password should  contains  special char.';
                         if(value.length<5)  return'your password should by at least 8 digit';
                         return null;
                              },
                        hint: 'enter your Password', icon: Icons.password,isPassword: true,),
                       SizedBox(height: 40),
                      ElevatedButton(onPressed: (){
                        login(context);
                      }, 
                      child: Text('Login', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                       shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      minimumSize: Size(double.infinity, 20),
                      backgroundColor: AppConstants.primaryColor,
                      padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    )
                      )
                      ,SizedBox(height: 40,)
                      ,Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Dont have an account'),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return Sign_up();
                            },
                          ),
                        );
                      },
                      child: Text(' Sign up' ,style: TextStyle(color: AppConstants.primaryColor,fontSize: 15),),
                    ),
                  ],
                )
                      
                ],
              ),
            ),
          ),
        ),
      ),
    );

  }

login(BuildContext context){
  
   if (_forKey.currentState!.validate()) {
      _forKey.currentState!.reset();
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return ProfileWidget();
          },
        ),
      );
    }
   //String email= emailCat.text;
               //   String password= passcat.text;
              //     if(email.isEmpty||password.isEmpty){
              //    showMessgae(context, 'enter viled data');
              //      emailCat.clear();
               //     passcat.clear();
               //    }else if(!email.contains('@')||!email.contains('.com')){
                  // showMessgae(context, 'enter viled email');
               //     emailCat.clear();
             //      }else if(password.length<5){
             //      showMessgae(context, 'enter viled password');
             //       passcat.clear();
             //      }else {
            //           emailCat.clear();
            //           passcat.clear();
           //        ;}

}}