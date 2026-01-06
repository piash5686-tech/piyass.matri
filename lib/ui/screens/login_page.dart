import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:my_project_two/ui/screens/sing_up_screen.dart';

import '../widgets/screen_background.dart';
import 'forget_password_email_verify.dart';
import 'main_nav_bar_holder_screens.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}


class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    void _onTabSignUp(){
      Navigator.push(context, MaterialPageRoute(builder: (context)=>SingUpScreen ()));
    }
    void _OnTabForgetPassword() {
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => ForgetPasswordEmailVerify()));
    }

      return Scaffold(
      body: ScreenBackground(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height:190,
                ),
                Text(
                  "Get Started with",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(
                  height: 25,
                ),
                TextFormField(
                  decoration: InputDecoration(hintText: 'Email'),
                ),
                const SizedBox(
                  height: 10,
                ),
                TextFormField(
                  decoration: InputDecoration(hintText: 'password'
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                 FilledButton(
                  
                      onPressed: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>MainNavBarHolderScreens()));
                      },
                      child: Icon(Icons.arrow_circle_right_outlined)
                 ),
                  
                const SizedBox(
                  height: 35,
                ),
               Center(
                 child: Column(
                   children: [
                     TextButton(onPressed: _OnTabForgetPassword, child: Text('Forget password ?')),
                     RichText(
                       text: TextSpan(
                         text: "Don't have an account ?",
                         children: [
                           TextSpan(
                               text: 'Sign up',
                               style: TextStyle(
                                 color: Colors.green,
                               ),
                             recognizer: TapGestureRecognizer()..onTap =_onTabSignUp
                           ),

                         ],
                         style: TextStyle(
                           color: Colors.black,
                           fontWeight: FontWeight.bold,
                         ),
                       ),
                     ),
                   ],
                 ),
               ),
                  
              ],
            ),
          ),
        ),
      ),
    );



  }
}
