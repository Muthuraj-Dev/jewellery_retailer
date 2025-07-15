import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:retailer_app/core/res/colors.dart';

class TotalWeightScreen extends StatefulWidget {
  const TotalWeightScreen({super.key});

  @override
  State<TotalWeightScreen> createState() => _TotalWeightScreenState();
}

class _TotalWeightScreenState extends State<TotalWeightScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        backgroundColor: AppColor.primaryContainer,
        title: Text(
          "Total Weight",
          style: TextStyle(color: AppColor.onPrimaryFixed),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "GOLD PURCHASE PLAN - 10000",
                style: TextStyle(
                  fontSize: 18,
                  color: AppColor.onPrimaryFixed,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Divider(),
              Padding(
                padding: const EdgeInsets.only(left: 6,right: 16,top: 16,bottom: 16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        InfoPair(label: "Name", value: "Muthuraj M"),
                        InfoPair(label: "Mobile No.", value: "9499956224"),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        InfoPair(label: "Instalments", value: "7"),
                        InfoPair(label: "Total Weight", value: "8.790"),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              ListView.separated(
                shrinkWrap: true,
                physics: ScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: AppColor.white,
                      border: Border.all(color: AppColor.stroke),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded (
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColor.grey2,
                                  border: Border(
                                    bottom: BorderSide(color: AppColor.border),
                                  ),
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                child: Text(
                                  "RGMF3-588",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: AppColor.onPrimaryFixed,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            Expanded (
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color(0xffFFE297),
                                  border: Border(
                                    bottom: BorderSide(color: AppColor.border),
                                  ),
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                child: Text(
                                  "Rate : 8895.0",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: AppColor.black,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Date & Time :",
                                    style: TextStyle(
                                      color: AppColor.grey,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        "Mar 21 2025, 5.54 PM",
                                        style: TextStyle(
                                          color: AppColor.onPrimaryFixed,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Amount :",
                                    style: TextStyle(
                                      color: AppColor.grey,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    "₹ 10,000",
                                    style: TextStyle(
                                      color: AppColor.onPrimaryFixed,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Weight :",
                                    style: TextStyle(
                                      color: AppColor.grey,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    "1.100/G",
                                    style: TextStyle(
                                      color: AppColor.onPrimaryFixed,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Receipt  :",
                                    style: TextStyle(
                                      color: AppColor.grey,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    "243637",
                                    style: TextStyle(
                                      color: AppColor.onPrimaryFixed,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return SizedBox(height: 16);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InfoPair extends StatelessWidget {
  final String label;
  final String value;

  const InfoPair({required this.label, required this.value, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: AppColor.grey, fontSize: 16)),
        const SizedBox(height: 2),
        Text(value, style: TextStyle(color: AppColor.black, fontSize: 16)),
      ],
    );
  }
}
