import 'package:flutter/material.dart';
import 'package:vendor_app/components/button.dart';
import 'package:vendor_app/components/textfield.dart';

class Login extends StatelessWidget {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwController = TextEditingController();
  final void Function()? onTap;
  Login({super.key, required this.onTap});
  void login (){
    

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Icon(Icons.message, size:60,
          color: Theme.of(context).colorScheme.primary),
          Text("Welcome back, you've been missed!", 
          style: TextStyle(color: Theme.of(context).colorScheme.primary, fontSize:16)), 
          SizedBox(height:10),
          MyTextField(hintText: 'Email', obscureText: false, controller: _emailController),
          SizedBox(height: 10),
           MyTextField(hintText: 'Password', obscureText: true, controller: _pwController),
          SizedBox(height: 25),
          MyButton(text:'Login', onTap: login),
          SizedBox(height:25),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            Text('Not a member?', style: TextStyle(color: Theme.of(context). colorScheme.primary),),
            GestureDetector(
              onTap:onTap,
              
              child: SizedBox(width:10)),
            GestureDetector(
              onTap: onTap,
              child: Text('Register Now', style: TextStyle(color: Theme.of(context). colorScheme.primary, fontWeight: FontWeight.bold),)),
          ],)
        ],),
      )
    );
  }
}