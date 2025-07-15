import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:retailer_app/core/res/colors.dart';

class NewArrivalScreen extends StatefulWidget {
  const NewArrivalScreen({super.key});

  @override
  State<NewArrivalScreen> createState() => _NewArrivalScreenState();
}

class _NewArrivalScreenState extends State<NewArrivalScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        backgroundColor: AppColor.primaryContainer,
        title: Text(
          "New Arrival",
          style: TextStyle(color: AppColor.onPrimaryFixed),
        ),
      ),
      body: SingleChildScrollView (
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            children: [
              ClipRRect (
                borderRadius: BorderRadius.circular(12),
                  child: Image.asset("assets/bannerImage1.png"))
            ],
          ),
        ),
      ),
    );
  }
}
