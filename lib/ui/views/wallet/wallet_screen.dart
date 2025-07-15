import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:retailer_app/common_widget/common_button.dart';

import '../../../core/res/colors.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        backgroundColor: AppColor.primaryContainer,
        title: Text(
          "My Wallet",
          style: TextStyle(color: AppColor.onPrimaryFixed),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🪙 Wallet Summary Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColor.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Wallet Balance", style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(
                    "₹15,000",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text("Gold Accumulated: 12.456g"),
                  const SizedBox(height: 4),
                  Text("Target: ₹60,000 • Plan: 11+1 Months"),
                  const SizedBox(height: 12),
                  // LinearProgressIndicator(value: 1,color: AppColor.greenAmount,), // Progress bar (25%)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Progress"),
                      Text(
                        "100%",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColor.greenAmount,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: LinearProgressIndicator(
                      value: 0.40,
                      minHeight: 8,
                      backgroundColor: Colors.grey.shade100,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColor.greenAmount,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            Text(
              "Current Plan",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColor.stroke,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Golden Flexi Plan",
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColor.onPrimaryFixed,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "3 of 12 months paid",
                          style: TextStyle(color: Color(0xff272927)),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 6,),
                  SizedBox(
                    width: 160,
                    child: CommonButton(
                      text: "View Plan",
                      onPressed: () {},
                      borderRadius: BorderRadius.circular(100),
                      isOutlined: true,
                      isFilled: false,
                      outlineColor: AppColor.shimmerHighlight,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            Text(
              "Payment History",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            ListView.separated(
              itemCount: 5,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (_, __) => Divider(),
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.calendar_today, color: AppColor.primary),
                  title: Text("April 2025"),
                  subtitle: Text("Paid ₹5000 • Gold Rate: ₹5,760/g"),
                  trailing: Text(
                    "1.234g",
                    style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14),
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            Text(
              "Redeem Options",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              children: [
                ElevatedButton(onPressed: () {}, child: Text("Buy Jewellery")),
                ElevatedButton(onPressed: () {}, child: Text("Gift Voucher")),
                OutlinedButton(
                  onPressed: () {},
                  child: Text("Download Statement"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
