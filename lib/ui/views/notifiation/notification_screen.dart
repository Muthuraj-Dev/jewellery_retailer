import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart';
import 'package:retailer_app/core/res/colors.dart';

import 'notification_controller.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final NotificationController controller = Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        backgroundColor: AppColor.primaryContainer,
        title: Text(
          "Notifications",
          style: TextStyle(color: AppColor.onPrimaryFixed),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              shrinkWrap: true,
              physics: ScrollPhysics(),
              itemBuilder: (context, index) {
                final item = controller.notifications[index];
                return ListTile(
                  leading: Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color:  controller.getIconColor(item['type'] ?? 'info'),
                      borderRadius: BorderRadius.circular(6)
                    ),
                    child: Icon(
                      controller.getIcon(item['type'] ?? 'info'),
                      color: Colors.amber,
                    ),
                  ),
                  title: Text(
                    item['title'] ?? '',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(item['subtitle'] ?? ''),
                  trailing: Text(
                    DateFormat('dd MMM').format(DateTime.parse(item['date']!)),
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  onTap: () {},
                );
              },
              separatorBuilder: (context, index) {
                return Divider();
              },
              itemCount: controller.notifications.length,
            ),
          ),
        ],
      ),
    );
  }
}
