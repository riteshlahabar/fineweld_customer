import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../components/text_styles.dart';
import '../../controller/auth_controller.dart';
import '../../main.dart';
import '../../utils/colors.dart';
import '../../utils/common.dart';
import '../dashboard/dashboard.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController mobileController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  bool isOtpSent = false;
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (context) {
        return Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                50.height,
                Text(
                  'Hello There 👋',
                  style: primarytextStyle(
                    color: appStore.isDarkMode
                        ? scaffoldLightColor
                        : scaffoldDarkColor,
                  ),
                ),
                15.height,
                Text(
                  'Please enter your primary person mobile number to receive OTP',
                  style: secondarytextStyle(),
                ),
                20.height,

                /// FORM
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      /// MOBILE NUMBER FIELD
                      TextFormField(
                        controller: mobileController,
                        style: TextStyle(
                          color: appStore.isDarkMode
                              ? Colors.white
                              : Colors.black,
                        ),
                        decoration: inputDecoration(
                          context,
                          labelText: 'Mobile Number',
                        ),
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Mobile number is required';
                          } else if (value.length != 10) {
                            return 'Enter valid 10-digit mobile number';
                          }
                          return null;
                        },
                      ),

                      /// OTP FIELD (APPEARS AFTER OTP SENT)
                      if (isOtpSent) ...[
                        20.height,
                        TextFormField(
                          controller: otpController,
                          style: TextStyle(
                            color: appStore.isDarkMode
                                ? Colors.white
                                : Colors.black,
                          ),
                          decoration: inputDecoration(
                            context,
                            labelText: 'Enter OTP',
                          ),
                          keyboardType: TextInputType.number,
                          maxLength: 6,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'OTP is required';
                            }
                            return null;
                          },
                        ),
                      ],
                    ],
                  ),
                ),

                10.height,

                /// GET OTP BUTTON
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        // 🔥 CALL SEND OTP API
                        bool success = await AuthController.sendOtp(
                          mobileController.text,
                        );

                        if (success) {
                          setState(() {
                            isOtpSent = true;
                          });
                        } else {
                          toast('Failed to send OTP');
                        }
                      }
                    },

                    child: Text(
                      isOtpSent ? 'Resend OTP' : 'Get OTP',
                      style: TextStyle(
                        color: scribblrPrimaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                10.height,
              ],
            ),
          ),

          /// BOTTOM SIGN IN BUTTON (UNCHANGED)
          bottomNavigationBar: Container(
            padding: const EdgeInsets.all(16),
            child: AppButton(
              elevation: 0,
              onTap: () async {
                if (_formKey.currentState!.validate()) {
                  bool success = await AuthController.verifyOtp(
                    mobileController.text,
                    otpController.text,
                  );

                  if (success) {
                    DashboardScreen().launch(context, isNewTask: true);
                  } else {
                    toast('Invalid OTP');
                  }
                }
              },

              color: scribblrPrimaryColor,
              shapeBorder: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              child: const Text(
                'Sign In',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
