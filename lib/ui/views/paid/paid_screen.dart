import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/res/colors.dart';

class PaidScreen extends StatefulWidget {
  const PaidScreen({super.key});

  @override
  State<PaidScreen> createState() => _PaidScreenState();
}

class _PaidScreenState extends State<PaidScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        backgroundColor: AppColor.primaryContainer,
        title: Text(
          "Paid Amount",
          style: TextStyle(color: AppColor.onPrimaryFixed),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
        itemCount: 5,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: AppColor.white,
              border: Border.all(color: AppColor.stroke),
              borderRadius: BorderRadius.circular(6)
            ),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: AppColor.grey2,
                      border: Border(
                        bottom: BorderSide(
                          color: AppColor.border,
                        ),
                      ),
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(6),topRight: Radius.circular(6),
                      )
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 14,vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("RGMF3-588",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,color: AppColor.onPrimaryFixed),),
                      Text(
                        "₹ 10,000",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColor.greenAmount,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14,vertical: 10),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Transaction ID :",
                            style: TextStyle(
                              color: AppColor.grey,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                "T9434343242342232",
                                style: TextStyle(
                                  color: AppColor.onPrimaryFixed,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(width: 8),
                              GestureDetector(
                                onTap: () {
                                 Clipboard.setData(ClipboardData(text: "T9434343242342232"));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Transaction ID copied!')),
                                  );
                                },
                                child: Icon(
                                  Icons.copy,
                                  size: 18,
                                  color: AppColor.onPrimaryFixed,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 8,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Date & Time :",style: TextStyle(color: AppColor.grey,fontSize: 16,fontWeight: FontWeight.w600),),
                          Text("Jun 21 2025, 5.54 PM",style: TextStyle(color: AppColor.onPrimaryFixed,fontSize: 16,fontWeight: FontWeight.w500),)
                        ],
                      ),
                      SizedBox(height: 8,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Installments  :",style: TextStyle(color: AppColor.grey,fontSize: 16,fontWeight: FontWeight.w600),),
                          Text("$index",style: TextStyle(color: AppColor.onPrimaryFixed,fontSize: 16,fontWeight: FontWeight.w500),)
                        ],
                      ),
                      SizedBox(height: 8,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Receipt  :",style: TextStyle(color: AppColor.grey,fontSize: 16,fontWeight: FontWeight.w600),),
                          Text("243637",style: TextStyle(color: AppColor.onPrimaryFixed,fontSize: 16,fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ],
                  ),
                )

              ],
            ),
          );
        }, separatorBuilder: (BuildContext context, int index) {
          return SizedBox(height: 16,);
      },
      ),
    );
  }
}
