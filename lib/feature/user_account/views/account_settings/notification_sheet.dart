import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/user_account/data/model/notification_model.dart';
import 'package:id_banc_mobile/feature/user_account/views/widgets/notification_types.dart';

class NotificationSheet extends StatefulWidget {
  const NotificationSheet({super.key});

  @override
  State<NotificationSheet> createState() => _NotificationSheetState();
}

class _NotificationSheetState extends State<NotificationSheet> {
  List<NotificationSettingModel> pushNotification = [
    NotificationSettingModel(
      active: true,
      title: "Mobile Wallet",
      subttile: "When you receive or withdraw money",
      option: NotificationOption.mobileWallets,
    ),
    NotificationSettingModel(
      active: true,
      title: "Security Alerts",
      subttile: "When you sign in to your account",
      option: NotificationOption.securityAlerts,
    ),
    NotificationSettingModel(
      active: true,
      title: "Verification",
      subttile: "When a document has been verified",
      option: NotificationOption.verification,
    ),
  ];

  List<EmailSettingModel> emailNotification = [
    EmailSettingModel(
      active: true,
      title: "Security Alerts",
      option: EmailOption.security,
    ),
    EmailSettingModel(
      active: true,
      title: "Newsletter",
      option: EmailOption.newsletter,
    ),
    EmailSettingModel(
      active: true,
      title: "Product Announcement",
      option: EmailOption.productAnnoucenments,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => app<AppNavigator>().pop(),
                child: Row(
                  children: [
                    Icon(
                      Icons.chevron_left_sharp,
                      size: 30,
                      color: kBackButtonColor,
                      semanticLabel: "Back button",
                    ),
                    AppText(
                      "Back",
                      color: kBackButtonColor,
                      size: 15,
                      weight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
              AppText("Notifications", size: 15, weight: FontWeight.w600),
              SizedBox(width: 20, height: 20),
            ],
          ),
          SizedBox(height: 40),
          NotificationOptionWidget(
            groupTitle: "PUSH NOTIFICATIONS",
            options: pushNotification,
          ),
          SizedBox(height: 40),
          EmailNotificationWidget(
            groupTitle: "EMAIL NOTIFICATIONS",
            options: emailNotification,
          ),
          Divider(thickness: 0.5, color: kBorderColor),
        ],
      ),
    );
  }
}
