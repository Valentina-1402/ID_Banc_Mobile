// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer_id_information_screen.dart';

class IdGridItem extends StatelessWidget {
  final List<CustomerData> items;
  final int crossAxisCount;
  final double crossAxisSpacing;
  final double mainAxisSpacing;
  final bool showCircle;

  const IdGridItem({
    Key? key,
    required this.items,
    required this.showCircle,
    this.crossAxisSpacing = 10,
    this.mainAxisSpacing = 15,
    this.crossAxisCount = 2,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GridView.builder(
          padding: EdgeInsets.symmetric(horizontal: 2, vertical: 22),
          shrinkWrap: true,
          physics: AlwaysScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: crossAxisSpacing,
            mainAxisSpacing: mainAxisSpacing,
            childAspectRatio: 2.5 / 2,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final grideData = items[index];
            return DashboardCard(grideData, showCircle: showCircle);
          },
        ),
      ],
    );
  }
}

List<BoxShadow> get _shadow {
  return [
    BoxShadow(
      color: Color.fromRGBO(205, 205, 205, 0.25),
      blurRadius: 40,
      offset: Offset(0, 0),
      spreadRadius: 0,
    )
  ];
}

class DashboardCard extends StatefulWidget {
  final CustomerData gridItem;
  final bool showCircle;

  const DashboardCard(this.gridItem, {required this.showCircle, Key? key})
      : super(key: key);

  @override
  State<DashboardCard> createState() => _DashboardCardState();
}

class _DashboardCardState extends State<DashboardCard> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    // final scaler = context.scaler;

    return GestureDetector(
      onTap: () => {
        app<AppNavigator>().pushNamed(
          CustomerIdInformationScreen.route,
          arguments: {'customerData': widget.gridItem},
        )
      },
      // onLongPress: () => setState(() => isChecked = !isChecked),
      child: Container(
        padding: EdgeInsets.only(top: 16, bottom: 16, left: 10, right: 10),
        height: 124,
        decoration: ShapeDecoration(
          color: kIdCardColor2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(
                  SvgAssets.customerIcon,
                  width: 24,
                  height: 24,
                ),
                if (widget.showCircle)
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: kWhite,
                        width: 2,
                      ),
                      color: isChecked ? kWhite : Colors.transparent,
                    ),
                    child: isChecked
                        ? Icon(Icons.check, size: 14, color: kVerificationColor)
                        : null,
                  ),
              ],
            ),
            // const SizedBox(height: 10.0),
            Spacer(),
            AppText(
              "Customer ID",
              size: 11,
              weight: FontWeight.w600,
              color: kDimGreyTextColor,
            ),
            AppText(
              widget.gridItem.organizationName!,
              size: 15,
              weight: FontWeight.w700,
              color: kWhite,
            ),
          ],
        ),
      ),
    );
  }
}

enum DigitalIdType {
  customerId,
  residenceId,
  employeeId,
}

class DigitalGridItems {
  final DigitalIdType tag;

  const DigitalGridItems({required this.tag});

  String get label {
    switch (tag) {
      case DigitalIdType.customerId:
        return "Customer ID";
      case DigitalIdType.residenceId:
        return "State Residency ID";
      case DigitalIdType.employeeId:
        return "Employee ID";
      default:
        return "Customer ID";
    }
  }

  String get subtitle {
    switch (tag) {
      case DigitalIdType.customerId:
        return "Little App";
      case DigitalIdType.residenceId:
        return "Mapple Wood Estate";
      case DigitalIdType.employeeId:
        return "Schoolable";
      default:
        return "Little App";
    }
  }

  Color get bgColor {
    switch (tag) {
      case DigitalIdType.customerId:
        return kIdCardColor2;
      case DigitalIdType.residenceId:
        return kIdCardColor3;
      case DigitalIdType.employeeId:
        return kContrastColor;
      default:
        return kIdCardColor2;
    }
  }

  String get icon {
    switch (tag) {
      case DigitalIdType.customerId:
        return SvgAssets.customerIcon;
      case DigitalIdType.residenceId:
        return SvgAssets.residenceIcon;
      case DigitalIdType.employeeId:
        return SvgAssets.employeeIcon;
      default:
        return SvgAssets.customerIcon;
    }
  }
}
