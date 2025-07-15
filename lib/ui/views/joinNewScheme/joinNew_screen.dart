import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:retailer_app/common_widget/common_button.dart';
import 'package:retailer_app/core/res/colors.dart';

class JoinNewScreen extends StatefulWidget {
  const JoinNewScreen({super.key});

  @override
  State<JoinNewScreen> createState() => _JoinNewScreenState();
}

class _JoinNewScreenState extends State<JoinNewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        backgroundColor: AppColor.primaryContainer,
        title: Text(
          "Join New Scheme",
          style: TextStyle(color: AppColor.onPrimaryFixed),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 30),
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
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: AppColor.primaryContainer,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "GOLD PURCHASE PLAN - 10000",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: AppColor.onPrimaryFixed,
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Duration :",
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          "11 Months",
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Monthly Advance :",
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          "₹ 10000",
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    CommonButton(
                      text: "JOIN",
                      onPressed: () {
                        // showModalBottomSheet(
                        //   context: context,
                        //   shape: RoundedRectangleBorder(
                        //     borderRadius: BorderRadius.vertical(
                        //       top: Radius.circular(16),
                        //     ),
                        //   ),
                        //   backgroundColor: AppColor.primaryContainer,
                        //   isScrollControlled: true,
                        //   builder: (context) {
                        //     return Padding(
                        //       padding: EdgeInsets.only(
                        //         bottom:
                        //             MediaQuery.of(context).viewInsets.bottom,
                        //         top: 20,
                        //         left: 20,
                        //         right: 20,
                        //       ),
                        //       child: Column(
                        //      //   mainAxisSize: MainAxisSize.min,
                        //         crossAxisAlignment: CrossAxisAlignment.start,
                        //         children: [
                        //           Text(
                        //             "GOLD PURCHASE PLAN - 10000",
                        //             style: TextStyle(
                        //               fontSize: 20,
                        //               fontWeight: FontWeight.w500,
                        //               color: AppColor.onPrimaryFixed,
                        //             ),
                        //           ),
                        //           SizedBox(height: 16),
                        //           Row(
                        //             mainAxisAlignment:
                        //                 MainAxisAlignment.spaceBetween,
                        //             children: [
                        //               Text(
                        //                 "Duration :",
                        //                 style: TextStyle(
                        //                   fontSize: 18,
                        //                   color: AppColor.black,
                        //                   fontWeight: FontWeight.w500,
                        //                 ),
                        //               ),
                        //               Text(
                        //                 "11 Months",
                        //                 style: TextStyle(
                        //                   fontSize: 18,
                        //                   color: AppColor.black,
                        //                   fontWeight: FontWeight.w500,
                        //                 ),
                        //               ),
                        //             ],
                        //           ),
                        //           SizedBox(height: 8),
                        //           Row(
                        //             mainAxisAlignment:
                        //                 MainAxisAlignment.spaceBetween,
                        //             children: [
                        //               Text(
                        //                 "Monthly Advance :",
                        //                 style: TextStyle(
                        //                   fontSize: 18,
                        //                   color: AppColor.black,
                        //                   fontWeight: FontWeight.w500,
                        //                 ),
                        //               ),
                        //               Text(
                        //                 "₹ 10000",
                        //                 style: TextStyle(
                        //                   fontSize: 18,
                        //                   color: AppColor.black,
                        //                   fontWeight: FontWeight.w500,
                        //                 ),
                        //               ),
                        //             ],
                        //           ),
                        //           SizedBox(height: 8),
                        //           Row(
                        //             mainAxisAlignment:
                        //                 MainAxisAlignment.spaceBetween,
                        //             children: [
                        //               Text(
                        //                 "Name :",
                        //                 style: TextStyle(
                        //                   fontSize: 18,
                        //                   color: AppColor.black,
                        //                   fontWeight: FontWeight.w500,
                        //                 ),
                        //               ),
                        //               Text(
                        //                 "Muthuraj M",
                        //                 style: TextStyle(
                        //                   fontSize: 18,
                        //                   color: AppColor.black,
                        //                   fontWeight: FontWeight.w500,
                        //                 ),
                        //               ),
                        //             ],
                        //           ),
                        //           SizedBox(height: 25),
                        //           Text(
                        //             "Terms & Conditions :",
                        //             style: TextStyle(
                        //               fontSize: 20,
                        //               fontWeight: FontWeight.w500,
                        //               color: AppColor.onPrimaryFixed,
                        //             ),
                        //           ),
                        //           Text(
                        //             "There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don't look even slightly believable. If you are going to...View More",
                        //           ),
                        //           SizedBox(height: 50),
                        //           CommonButton(text: "JOIN PLAN", onPressed: () {}),
                        //           SizedBox(height: 16),
                        //         ],
                        //       ),
                        //     );
                        //   },
                        // );

                        showModalBottomSheet(
                          context: context,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                          ),
                          backgroundColor: AppColor.primaryContainer,
                          isScrollControlled: true,
                          builder: (context) {
                            return DraggableScrollableSheet(
                              expand: false,
                              initialChildSize: 0.75,
                              minChildSize: 0.4,
                              maxChildSize: 0.95,
                              builder: (context, scrollController) {
                                return Column(
                                  children: [
                                    // 🔼 Scrollable Content
                                    Expanded(
                                      child: SingleChildScrollView(
                                        controller: scrollController,
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 20,
                                          vertical: 20,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "GOLD PURCHASE PLAN - 10000",
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.w500,
                                                color: AppColor.onPrimaryFixed,
                                              ),
                                            ),
                                            SizedBox(height: 16),
                                            _row("Duration :", "11 Months"),
                                            _row(
                                              "Monthly Advance :",
                                              "₹ 10000",
                                            ),
                                            _row("Name :", "Muthuraj M"),
                                            SizedBox(height: 25),
                                            Text(
                                              "Terms & Conditions :",
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.w500,
                                                color: AppColor.onPrimaryFixed,
                                              ),
                                            ),
                                            StatefulBuilder(
                                              builder: (context, setState) {
                                                bool isExpanded = false;
                                                return _TermsAndConditions();
                                              },
                                            ),
                                            SizedBox(height: 50),
                                          ],
                                        ),
                                      ),
                                    ),

                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        20,
                                        0,
                                        20,
                                        20,
                                      ),
                                      child: CommonButton(
                                        text: "JOIN PLAN",
                                        onPressed: () {
                                          // Handle join
                                          Navigator.pop(context);
                                        },
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: AppColor.primaryContainer,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "SILVER PURCHASE PLAN - 10000",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: AppColor.onPrimaryFixed,
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Duration :",
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          "11 Months",
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Monthly Advance :",
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          "₹ 10000",
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    CommonButton(text: "JOIN", onPressed: () {}),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: AppColor.primaryContainer,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "LAKSHMI PURCHASE PLAN - 10000",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: AppColor.onPrimaryFixed,
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Duration :",
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          "11 Months",
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Monthly Advance :",
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          "₹ 10000",
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    CommonButton(text: "JOIN", onPressed: () {}),
                  ],
                ),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppColor.black,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppColor.black,
            ),
          ),
        ],
      ),
    );
  }
}

class _TermsAndConditions extends StatefulWidget {
  @override
  __TermsAndConditionsState createState() => __TermsAndConditionsState();
}

class __TermsAndConditionsState extends State<_TermsAndConditions> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    const fullText =
        "Persistent Bottom Sheets are primarily utilized when we want to offer additional but non-essential options to the user - think of it as an extension of the app's main screen. You could consider using a Persistent Bottom Sheet for a music player app. The bottom sheet can act as a mini-player when contracted, displaying minimal controls. When expanded it shows additional controls and features like the playlist or song lyrics. On the other hand, Modal Bottom Sheets are more disruptive and purposely so. They hijack the user's attention, unlike persistent sheets, which offer an unobtrusive experience. Modal Bottom Sheets prove useful in situations where you want the user to perform a specific action before continuing — for example, making a choice from several options, or confirming an action. The implementation of the two bottom sheets in Flutter follows a similar approach yet with one crucial variance: 'the function'. For Persistent Bottom Sheets, we use showBottomSheet, while for Modal Bottom Sheets, we use the showModalBottomSheet function. The implementation of the two bottom sheets in Flutter follows a similar approach yet with one crucial variance: 'the function'. For Persistent Bottom Sheets, we use showBottomSheet, while for Modal Bottom Sheets, we use the showModalBottomSheet function. The implementation of the two bottom sheets in Flutter follows a similar approach yet with one crucial variance: 'the function'. For Persistent Bottom Sheets, we use showBottomSheet, while for Modal Bottom Sheets, we use the showModalBottomSheet function.";

    final previewText = '${fullText.substring(0, 1000)}...';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isExpanded ? fullText : previewText,
          style: TextStyle(color: AppColor.black),
        ),

        // TextButton(
        //   onPressed: () => setState(() => isExpanded = !isExpanded),
        //   child:
        InkWell(
          onTap: () => setState(() => isExpanded = !isExpanded),
          child: Text(
            isExpanded ? 'View Less' : 'View More',
            style: TextStyle(
              color: AppColor.black,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        //  ),
      ],
    );
  }
}
