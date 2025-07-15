import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class OtpController extends GetxController{
  final TextEditingController otpController = TextEditingController();
  FocusNode otpFocusNode = FocusNode();


  @override
  void dispose() {
    // TODO: implement dispose
    otpController.dispose();
    otpFocusNode.dispose();

    super.dispose();
  }

}