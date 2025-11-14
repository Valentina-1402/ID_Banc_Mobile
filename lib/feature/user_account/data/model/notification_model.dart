import 'dart:ui';

enum NotificationOption {
  mobileWallets,
  securityAlerts,
  verification,
}

class NotificationSettingModel {
  String title;
  String subttile;
  NotificationOption option;
  bool active;

  NotificationSettingModel({
    required this.title,
    required this.subttile,
    required this.option,
    required this.active,
  });
}

enum EmailOption {
  security,
  newsletter,
  productAnnoucenments,
}

class EmailSettingModel {
  String title;
  EmailOption option;
  bool active;

  EmailSettingModel({
    required this.title,
    required this.option,
    required this.active,
  });
}
