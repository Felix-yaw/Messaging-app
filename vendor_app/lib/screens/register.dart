import 'package:flutter/material.dart';
import 'package:vendor_app/components/button.dart';
import 'package:vendor_app/components/textfield.dart';

class Register extends StatelessWidget {
   Register({super.key, required this.onTap});
   final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwController = TextEditingController();
  final TextEditingController _pwconfirmController = TextEditingController();
  final void Function()? onTap;
  void register(){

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
          Text("Please Register Your Account!", 
          style: TextStyle(color: Theme.of(context).colorScheme.primary, fontSize:16)), 
          SizedBox(height:10),
          MyTextField(hintText: 'Email', obscureText: false, controller: _emailController),
          SizedBox(height: 10),
           MyTextField(hintText: 'Password', obscureText: true, controller: _pwController),
           SizedBox(height: 25),
           MyTextField(hintText: 'Confirm Password', obscureText: true, controller: _pwconfirmController),
          SizedBox(height: 25),
          MyButton(text:'Sign In', onTap: register),
          SizedBox(height:25),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            Text('Already have an account?', style: TextStyle(color: Theme.of(context). colorScheme.primary),),
            SizedBox(width:10),
            GestureDetector(
              onTap: onTap,
              child: Text('Login Now', style: TextStyle(color: Theme.of(context). colorScheme.primary, fontWeight: FontWeight.bold),)),
          ],)
        ],),
      )
    );
  }
}