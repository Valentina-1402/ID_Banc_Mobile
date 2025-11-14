// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/widgets/id_list_view.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer_id_information_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/qr_code_scan_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/employee_id_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/residence_qr_code_scan_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/widgets/id_document_types.dart';

class AddNewDocumentSheet extends StatefulWidget {
  const AddNewDocumentSheet({super.key});

  @override
  State<AddNewDocumentSheet> createState() => _AddNewDocumentSheetState();
}

class _AddNewDocumentSheetState extends State<AddNewDocumentSheet> {
  @override
  Widget build(BuildContext context) {
    List<IdDocumentModel> items = [
      IdDocumentModel(
        svgAsset: SvgAssets.employeeIcon,
        onTap: () {
          app<AppNavigator>().pop();
          app<AppNavigator>().pushNamed(EmployeeIdScreen.route);
        },
        title: "Employee ID",
        color: kContrastColor,
      ),
      IdDocumentModel(
        svgAsset: SvgAssets.customerIcon,
        onTap: () {
          app<AppNavigator>().pop();
          app<AppNavigator>().pushNamed(CustomerQrCodeScreen.route);
        },
        title: "Customer ID",
        color: kIdBalanceId2,
      ),
      IdDocumentModel(
        svgAsset: SvgAssets.residenceIcon,
        onTap: () {
          app<AppNavigator>().pop();
          app<AppNavigator>().pushNamed(ResiidenceQrCodeScreen.route);
        },
        title: "State Residency ID",
        color: kIdBalanceId3,
      ),
    ];

    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      // padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
                top: 24.0, right: 24, left: 24, bottom: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: 20, height: 20),
                AppText("Add a New Document",
                    size: 14, weight: FontWeight.w600),
                SizedBox(
                  width: 24,
                  height: 24,
                  child: IconButton(
                    onPressed: () => app<AppNavigator>().pop(),
                    padding: EdgeInsets.zero,
                    icon: Icon(CupertinoIcons.clear,
                        size: 22, color: kDarkGreyColor),
                  ),
                )
              ],
            ),
          ),
          Divider(thickness: 1.0, color: kDividerColor),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(right: 24, left: 24, bottom: 18),
            child: AppText(
              "Enter ID Number provided by organization to add a document to your wallet.",
              size: 14,
              color: kDarkGreyTextColor,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: IdDocumentView(items: items),
          ),
        ],
      ),
    );
  }
}
