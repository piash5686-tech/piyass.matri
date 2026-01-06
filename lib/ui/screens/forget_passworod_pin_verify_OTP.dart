import 'package:flutter/material.dart';
import 'package:my_project_two/ui/screens/reset_password_screen.dart';
import 'package:my_project_two/ui/widgets/screen_background.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import 'forget_passworod_pin_verify_OTP.dart';

class ForgetPasswordPinVerify extends StatelessWidget {
  const ForgetPasswordPinVerify({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 190,
                ),
                Text(
                  "PIN Verification",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  "A 6 digits OTP  sent to your eamil address",
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(color: Colors.grey),
                ),
                const SizedBox(
                  height: 10,
                ),
                PinCodeTextField(
                  length: 6,
                  keyboardType:TextInputType.number ,
                  obscureText: true,
                  animationType: AnimationType.fade,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(10),
                    fieldHeight: 50,
                    fieldWidth: 40,
                    activeFillColor: Colors.white,
                    inactiveColor: Colors.grey,
                    selectedColor: Colors.greenAccent,
                  ),
                  animationDuration: Duration(milliseconds: 300),
                  backgroundColor: Colors.transparent,
                  // enableActiveFill: true,
                  appContext: context,

                  onCompleted: (v) {
                    print("Completed");
                  },

                 

                ),
                const SizedBox(
                  height: 15,
                ),
                FilledButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ResetPasswordScreen()));

                    },
                    child: Icon(Icons.arrow_circle_right_outlined)),
                const SizedBox(
                  height: 35,
                ),
                Center(
                  child: Column(
                    children: [
                      RichText(
                        text: TextSpan(
                          text: "Already have an an account ?",
                          children: [
                            TextSpan(
                                text: 'Sign in',
                                style: TextStyle(
                                  color: Colors.green,
                                ))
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
          )),
    );
  }
}
