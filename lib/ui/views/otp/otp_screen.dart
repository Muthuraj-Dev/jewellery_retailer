import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pinput/pinput.dart';
import 'package:retailer_app/common_widget/common_button.dart';
import 'package:retailer_app/common_widget/tap_outside_unfocus.dart';
import 'package:retailer_app/core/res/colors.dart';
import 'package:retailer_app/ui/views/otp/otp_controller.dart';

import '../setForgetPassword/setForgetPassword_screen.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final OtpController controller = Get.put(OtpController());

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: TapOutsideUnFocus(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: Icon(Icons.arrow_back, color: AppColor.black),
                  ),
                  SizedBox(height: 50),
                  Center(
                    child: Container(
                      height: 129,
                      width: 129,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        image: DecorationImage(
                          image: AssetImage("assets/brand_logo.png"),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  Center(
                    child: Text(
                      "Confirm Your Code",
                      style: TextStyle(fontSize: 24),
                    ),
                  ),
                  SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "Your OTP has been sent to your registered mobile number ending in XXXX1234.",
                      textAlign: TextAlign.center,
                    ),
                  ),

                  SizedBox(height: size.height * 0.09),
                  Text("Enter OTP :", style: TextStyle(fontSize: 15)),
                  SizedBox(height: 6),
                  Pinput(
                    length: 6,
                    controller: controller.otpController,
                    focusNode: controller.otpFocusNode,
                    defaultPinTheme: PinTheme(
                      width: size.width * 0.6,
                      height: size.height / 15,
                      textStyle: const TextStyle(
                        fontSize: 24,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.surfaceVariant,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    focusedPinTheme: PinTheme(
                      width: size.width * 0.6,
                      height: size.height / 15,
                      textStyle: const TextStyle(
                        fontSize: 24,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.surfaceVariant,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    submittedPinTheme: PinTheme(
                      width: size.width * 0.6,
                      height: size.height / 15,
                      textStyle: const TextStyle(
                        fontSize: 24,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.surfaceVariant,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    separatorBuilder: (index) => const SizedBox(width: 8),
                    keyboardType: TextInputType.number,
                    onChanged: (value) {},
                  ),
                  SizedBox(height: 30),
                  CommonButton(
                    text: "Submit",
                    onPressed: () {
                      Get.to(SetForgetPasswordScreen());
                    },
                  ),
                  SizedBox(height: 15),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "Resend OTP",
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColor.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
