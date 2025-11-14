import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/user_account/data/model/notification_model.dart';

class NotificationOptionWidget extends StatefulWidget {
  const NotificationOptionWidget({
    super.key,
    required this.options,
    required this.groupTitle,
    this.onToggle,
  });

  final List<NotificationSettingModel> options;
  final Function(bool value)? onToggle;
  final String groupTitle;

  @override
  State<NotificationOptionWidget> createState() =>
      _NotificationOptionWidgetState();
}

class _NotificationOptionWidgetState extends State<NotificationOptionWidget> {
  // final _notificationSettings =
  //     ValueNotifier<AccountProfileNotificationSettings?>(null);
  // Timer? _settingsUpdateDebounce;

  // late AccountProfileBloc _profileBloc;

  @override
  void initState() {
    // _profileBloc = context.read<AccountProfileBloc>();
    // _notificationSettings.value =
    //     _profileBloc.state.profileProps.notificationSettings;
    // if (_notificationSettings.value == null) {
    //   _profileBloc.add(FetchAccountProfileNotificationSetting());
    // }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // _notificationSettings.value = context
    //     .watch<AccountProfileBloc>()
    //     .state
    //     .profileProps
    //     .notificationSettings;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          widget.groupTitle,
          size: 14,
          weight: FontWeight.w600,
          color: kLightGreyColor,
        ),
        SizedBox(height: 5),
        ListView.separated(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: widget.options.length,
          padding: EdgeInsets.zero,
          separatorBuilder: (context, index) => Container(),
          itemBuilder: (context, index) {
            final item = widget.options[index];
            return ListTile(
              title: AppText(item.title,
                  size: 15, weight: FontWeight.w700, color: kContrastColor),
              subtitle: AppText(item.subttile,
                  size: 14, weight: FontWeight.w500, color: kDarkGreyTextColor),
              trailing: SizedBox(
                width: 48,
                height: 32,
                child: FittedBox(
                  child: CupertinoSwitch(
                    value: true,
                    activeColor: kCircleColor,
                    onChanged: (bool value) => (),
                  ),
                ),
              ),
              contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 0),
            );
          },
        ),
      ],
    );
  }
}

class EmailNotificationWidget extends StatefulWidget {
  const EmailNotificationWidget({
    super.key,
    required this.options,
    required this.groupTitle,
    this.onToggle,
  });

  final List<EmailSettingModel> options;
  final Function(bool value)? onToggle;
  final String groupTitle;

  @override
  State<EmailNotificationWidget> createState() =>
      _EmailNotificationWidgetState();
}

class _EmailNotificationWidgetState extends State<EmailNotificationWidget> {
  // final _notificationSettings =
  //     ValueNotifier<AccountProfileNotificationSettings?>(null);
  // Timer? _settingsUpdateDebounce;

  // late AccountProfileBloc _profileBloc;

  @override
  void initState() {
    // _profileBloc = context.read<AccountProfileBloc>();
    // _notificationSettings.value =
    //     _profileBloc.state.profileProps.notificationSettings;
    // if (_notificationSettings.value == null) {
    //   _profileBloc.add(FetchAccountProfileNotificationSetting());
    // }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // _notificationSettings.value = context
    //     .watch<AccountProfileBloc>()
    //     .state
    //     .profileProps
    //     .notificationSettings;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          widget.groupTitle,
          size: 14,
          weight: FontWeight.w600,
          color: kLightGreyColor,
        ),
        SizedBox(height: 5),
        ListView.separated(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: widget.options.length,
          padding: EdgeInsets.zero,
          separatorBuilder: (context, index) =>
              Divider(thickness: 0.5, color: kBorderColor),
          itemBuilder: (context, index) {
            final item = widget.options[index];
            return ListTile(
              title: AppText(item.title,
                  size: 15, weight: FontWeight.w700, color: kContrastColor),
              trailing: SizedBox(
                width: 48,
                height: 32,
                child: FittedBox(
                  child: CupertinoSwitch(
                    value: true,
                    activeColor: kCircleColor,
                    onChanged: (bool value) => (),
                  ),
                ),
              ),
              contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 0),
            );
          },
        ),
      ],
    );
  }
}
