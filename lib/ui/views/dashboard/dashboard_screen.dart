import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:retailer_app/ui/views/joinNewScheme/joinNew_screen.dart';
import 'package:retailer_app/ui/views/notifiation/notification_screen.dart';
import 'package:retailer_app/ui/views/payEma/pay_ema_screen.dart';
import '../../../core/res/colors.dart';

import '../myPlan/myPlan_screen.dart';
import '../newArrival/new_arrival_screen.dart';
import '../paid/paid_screen.dart';
import '../totalWeight/total_weight_screen.dart';
import '../wallet/wallet_screen.dart';
import 'dashboard_controller.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  // Initialize the controller
  final DashboardController controller = Get.put(DashboardController());

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: AppColor.primaryContainer,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: AppColor.background,
        drawer: Drawer(
          child: Column(
            children: [
              Expanded (
                child: ListView(
                  children: [
                    DrawerHeader(
                      decoration: BoxDecoration(color: AppColor.primaryContainer),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Muthuraj M',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            '9499956224',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w500,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ListTile(
                      title: Row(
                        children: [
                          Icon(Icons.settings,size: 28,color: AppColor.onPrimaryFixed,),
                          SizedBox(width: 12,),
                          Text('Join New Plan',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400,color:  AppColor.onPrimaryFixed),),
                        ],
                      ),
                      onTap: () {
                        Get.back();
                        Get.to((JoinNewScreen()));
                      },
                    ),
                    Divider(),
                    ListTile(
                      title: Row(
                        children: [
                          Icon(Icons.join_inner,size: 28,color: AppColor.onPrimaryFixed,),
                          SizedBox(width: 12,),
                          Text('My Plan',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400,color:  AppColor.onPrimaryFixed),),
                        ],
                      ),
                      onTap: () {
                        Get.back();
                        Get.to((MyPlanScreen()));
                      },
                    ),
                    Divider(),
                    ListTile(
                      title: Row(
                        children: [
                          Icon(Icons.payments_sharp,size: 28,color: AppColor.onPrimaryFixed,),
                          SizedBox(width: 12,),
                          Text('Pay EMA',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400,color:  AppColor.onPrimaryFixed),),
                        ],
                      ),
                      onTap: () {
                        Get.back();
                        Get.to((PayEmaScreen()));
                      },
                    ),
                    Divider(),
                    ListTile(
                      title: Row(
                        children: [
                          Icon(Icons.currency_rupee,size: 28,color: AppColor.onPrimaryFixed,),
                          SizedBox(width: 12,),
                          Text('Paid Amount',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400,color:  AppColor.onPrimaryFixed),),
                        ],
                      ),
                      onTap: () {
                        Get.back();
                        Get.to((PaidScreen()));
                      },
                    ),
                    Divider(),
                    ListTile(
                      title: Row(
                        children: [
                          Icon(Icons.line_weight,size: 28,color: AppColor.onPrimaryFixed,),
                          SizedBox(width: 12,),
                          Text('Total Weight',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400,color:  AppColor.onPrimaryFixed),),
                        ],
                      ),
                      onTap: () {
                        Get.back();
                        Get.to((TotalWeightScreen()));
                      },
                    ),
                    Divider(),
                    ListTile(
                      title: Row(
                        children: [
                          Icon(Icons.wallet,size: 28,color: AppColor.onPrimaryFixed,),
                          SizedBox(width: 12,),
                          Text('My Wallet',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400,color:  AppColor.onPrimaryFixed),),
                        ],
                      ),
                      onTap: () {
                        Get.back();
                        Get.to((WalletScreen()));
                      },
                    ),
                    Divider(),
                    ListTile(
                      title: Row(
                        children: [
                          Icon(Icons.fiber_new_sharp,size: 28,color: AppColor.onPrimaryFixed,),
                          SizedBox(width: 12,),
                          Text('New Arrivals',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400,color:  AppColor.onPrimaryFixed),),
                        ],
                      ),
                      onTap: () {
                        Get.back();
                        Get.to((NewArrivalScreen()));
                      },
                    ),

                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                child: Text(
                  'App Version 1.0.0',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(color: AppColor.primaryContainer),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          _scaffoldKey.currentState?.openDrawer();
                        },
                        child: CircleAvatar(
                          maxRadius: 26,
                          backgroundColor: AppColor.onPrimaryContainer,
                          child: Text(
                            "M",
                            style: TextStyle(
                              fontSize: 22,
                              color: AppColor.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 83,
                        width: 83,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Image.asset("assets/brand_logo.png"),
                        ),
                      ),

                      InkWell (
                        onTap: (){
                          Get.to(NotificationScreen());
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColor.white,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(Icons.notifications_none),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Today Rates :",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: AppColor.onPrimaryFixed,
                        ),
                      ),
                      SizedBox(height: 10),
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: AppColor.primaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Column(
                              children: [
                                Text(
                                  "GOLD",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: AppColor.onPrimaryFixed,
                                  ),
                                ),
                                Image.asset(
                                  "assets/gold_bar.png",
                                  height: 51,
                                  width: 57,
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "₹ 9200 /gram",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: AppColor.onPrimaryFixed,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              height: 60,
                              width: 1,
                              color: AppColor.disabled,
                            ),
                            Column(
                              children: [
                                Text(
                                  "SILVER",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: AppColor.onPrimaryFixed,
                                  ),
                                ),
                                Image.asset(
                                  "assets/silver_bar.png",
                                  height: 51,
                                  width: 57,
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "₹ 120 /gram",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: AppColor.onPrimaryFixed,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Muthuraj M",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: AppColor.onPrimaryFixed,
                        ),
                      ),
                      SizedBox(height: 10),

                      Container(
                        padding: const EdgeInsets.only(
                          top: 20,
                          bottom: 10,
                          right: 10,
                          left: 10,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.primaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: GridView.count(
                          crossAxisCount: 3,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          children: [
                            HomeCardItem(
                              title: "Join New Plan",
                              image: "assets/new_plan.png",
                              onTap: () => Get.to(JoinNewScreen()),
                            ),
                            HomeCardItem(
                              title: "My Plan",
                              image: "assets/calculate.png",
                              onTap: () => Get.to(MyPlanScreen()),
                            ),
                            HomeCardItem(
                              title: "Pay EMI",
                              image: "assets/payEmi.png",
                              onTap: () => Get.to(PayEmaScreen()),
                            ),

                            HomeCardItem(
                              title: "Paid Amount",
                              image: "assets/payEmi.png",
                              onTap: () => Get.to(PaidScreen()),
                            ),
                            HomeCardItem(
                              title: "Total Weight",
                              image: "assets/payEmi.png",
                              onTap: () => Get.to(TotalWeightScreen()),
                            ),
                            HomeCardItem(
                              title: "My Wallet",
                              image: "assets/payEmi.png",
                              onTap: () => Get.to(WalletScreen()),
                            ),
                            HomeCardItem(
                              title: "New Arrivals",
                              image: "assets/payEmi.png",
                              onTap: () => Get.to(NewArrivalScreen()),
                            ),
                            HomeCardItem(
                              title: "Gallery",
                              image: "assets/calculate.png",
                              onTap: () => Get.to(MyPlanScreen()),
                            ),
                            HomeCardItem(
                              title: "Offers",
                              image: "assets/payEmi.png",
                              onTap: () => Get.to(PayEmaScreen()),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 20),
                      Text(
                        "Social Links :",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: AppColor.onPrimaryFixed,
                        ),
                      ),
                      SizedBox(height: 10),
                      Container(
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: AppColor.primaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                color: AppColor.white,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset("assets/facebook-icon.png"),
                              ),
                            ),
                            SizedBox(width: 11),
                            Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                color: AppColor.white,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset("assets/instagram-icon.png"),
                              ),
                            ),
                            SizedBox(width: 11),
                            Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                color: AppColor.white,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset("assets/linkedin-icon.png"),
                              ),
                            ),
                            SizedBox(width: 11),
                            Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                color: AppColor.white,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset("assets/whatsapp-icon.png"),
                              ),
                            ),
                            SizedBox(width: 11),
                            Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                color: AppColor.white,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset("assets/twitter-icon.png"),
                              ),
                            ),
                            SizedBox(width: 11),
                            Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                color: AppColor.white,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset("assets/youtube-icon.png"),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColor.primaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 83,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Image.asset("assets/brand_logo.png"),
                            ),
                            SizedBox(width: 20),
                            Expanded(
                              child: Text(
                                "Leave Everyone Speechless with Our Jewelry",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.grey,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 30),
                      Text(
                        "Developed by Web Warehouse Technologies",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColor.grey,
                        ),
                      ),
                      SizedBox(height: 10),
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

class HomeCardItem extends StatelessWidget {
  final String title;
  final String image;
  final VoidCallback onTap;

  const HomeCardItem({
    super.key,
    required this.title,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              color: AppColor.primary,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Image.asset(image),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
