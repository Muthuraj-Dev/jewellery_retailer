import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/icon_data.dart';
import 'package:get/get.dart';
import 'package:retailer_app/core/res/colors.dart';

class NotificationController extends GetxController{

  var notifications = <Map<String, String>>[
    {
      "title": "Order Confirmed - Golden Flexi Plan",
      "subtitle": "Thanks for placing order • 7/11 instalments completed",
      "type": "order",
      "date": "2025-07-07T10:15:00",
    },
    {
      "title": "Payment Reminder",
      "subtitle": "Your next instalment for Silver Plan is due on 10 July",
      "type": "payment",
      "date": "2025-07-06T08:30:00",
    },
    {
      "title": "Exclusive Offer - Limited Time Only!",
      "subtitle": "Upgrade to Diamond Delight Plan and get 1g gold free",
      "type": "offer",
      "date": "2025-07-05T12:00:00",
    },
    {
      "title": "Redemption Available",
      "subtitle": "You can now redeem your completed Emerald Saver Plan",
      "type": "order",
      "date": "2025-07-04T14:45:00",
    },
    {
      "title": "Payment Successful",
      "subtitle": "₹5,000 received for Platinum Promise Plan • 6/10 paid",
      "type": "payment",
      "date": "2025-07-04T09:00:00",
    },
    {
      "title": "New Plan Launched - Heritage Plus",
      "subtitle": "Earn 5% bonus gold on timely payments • Enroll today",
      "type": "offer",
      "date": "2025-07-03T18:20:00",
    },
    {
      "title": "Profile Updated",
      "subtitle": "Your contact details were successfully updated",
      "type": "info",
      "date": "2025-07-02T16:00:00",
    },
    {
      "title": "Referral Bonus Earned 🎉",
      "subtitle": "You've earned ₹500 for inviting a friend to join!",
      "type": "offer",
      "date": "2025-07-02T11:30:00",
    },
    {
      "title": "Support Ticket Resolved",
      "subtitle": "Your query about Pay EMA was resolved by our team",
      "type": "info",
      "date": "2025-07-01T13:50:00",
    },
    {
      "title": "Golden Anniversary Plan Completed",
      "subtitle": "All 12 instalments paid • Visit store to collect jewellery",
      "type": "order",
      "date": "2025-06-30T10:00:00",
    },
  ].obs;

  IconData getIcon(String type) {
    switch (type) {
      case 'payment':
        return Icons.payments;
      case 'order':
        return Icons.shopping_bag;
      case 'offer':
        return Icons.local_offer;
      case 'info':
      default:
        return Icons.info;
    }
  }

  Color getIconColor(String type) {
    switch (type) {
      case 'payment':
        return AppColor.onPrimaryFixed;
      case 'order':
        return AppColor.greenAmount.withOpacity(0.8);
      case 'offer':
        return AppColor.onErrorContainer;
      case 'info':
      default:
      return AppColor.disabled;
    }
  }




}