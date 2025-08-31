import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smart_housers/helper/constants.dart';
import 'package:smart_housers/pages/login.dart';
import 'package:smart_housers/pages/profile_widget.dart';
import 'package:smart_housers/widget/custom_text_feild.dart';

class Sign_up extends StatelessWidget {
    String? current_pass = "";
    Sign_up({super.key});
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override  
  Widget build(BuildContext context) {
    return  Scaffold(
     body: Center(
       child: Padding(
         padding: const EdgeInsets.all(50),
         child: Form(
          key: _formKey,
           child: SingleChildScrollView(
             child: Column(
               children: [  Text(
                          'Welcom in Our App (Sign UP)',
                          style: AppConstants.primary_numbers_text_style,
                        ), SizedBox(height: 40,),
                        Text(
                          'sign Up to access your account',
                          style: TextStyle(fontSize: 12),
                        ), SizedBox(height: 30,),
                    
                           CustomTextFeild(hint: 'enter your userName  ', customValidaor: (userName){
                               if(userName!.isEmpty)return'Enter valid username';
                               if(userName.length<3)return'your  username  must be at least  3 digit';
                           },input_type: TextInputType.name, icon: Icons.person),
                             SizedBox(height: 30,),
                            CustomTextFeild(hint: 'enter your email  ', customValidaor: (email){
                                 if(email!.isEmpty) return'enter valid email';
                                 if(!email.contains('@')) return'your email not contains @';
                                  if(!email.contains('.com')) return'your email not contains .com';
                         return null;
                           }, input_type: TextInputType.emailAddress,icon: Icons.email),
                             SizedBox(height: 30,),
             
                             CustomTextFeild(hint: 'enter your age  ', customValidaor: (age){
                                 if(age!.isEmpty) return'enter valid age';
                             return null;
                            },input_type: TextInputType.number ,icon: Icons.elderly),
                              SizedBox(height: 30,),
                              CustomTextFeild(hint: 'enter your phone   ', customValidaor: (phone){
                                 if(phone!.isEmpty) return'enter valid phone';
                                  if(phone.length<5)return'your  username  must be 10  digit';
                                  if(!phone.startsWith('059')) return' your phone must start with 059xxxx';
                               return null;
                           }, input_type: TextInputType.number ,icon: Icons.phone),
                            SizedBox(height: 30,),
                           CustomTextFeild(
                         hint: 'password',
                        icon: Icons.lock_outline_rounded,
                          isPassword: true,
                         customValidaor: (password) {
                         current_pass = password;
             
                      print('current password in password feild : $current_pass');
                      if (password == null || password.isEmpty)
                        return "Enter valid password";
                      if (password.length < 5)
                        return "password more than 5 digits";
                      if (!password.contains(RegExp(r'[!@#$%^&*]')))
                        return 'should has special char.';
                      return null;
                    },
                  ),  
                   SizedBox(height: 30,),
                    CustomTextFeild(
                    hint: 'confirm password',
                    icon: Icons.lock_outline_rounded,
                    isPassword: true,
                    customValidaor: (confirmPass) {
                      print(
                        'current password in confirm-password field : $current_pass',
                      );
                      if (confirmPass == null || confirmPass.isEmpty)
                        return "Enter valid password";
                      if (confirmPass != current_pass) {
                        return "must equal the password";
                      }
                      return null;
                    },
                  ),

                    SizedBox(height: 30,),
                       ElevatedButton(onPressed: ()=>_signUp(context), child: Text('sign up ',style: TextStyle(fontSize: 14,color: Colors.white),)
                       ,
                         style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      minimumSize: Size(double.infinity, 15),
                      backgroundColor: AppConstants.primaryColor,
                      padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    ),)
                    ,
                    SizedBox(height: 20,),
                    Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('you  have an account ? '),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return login_page();
                            },
                          ),
                        );
                      },
                      child: Text(' login ' ,style: TextStyle(color: AppConstants.primaryColor,fontSize: 15),),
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
    _signUp(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.reset();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return ProfileWidget();
          },
        ),
      );
    }
  }
}