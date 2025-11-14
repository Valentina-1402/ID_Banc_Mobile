import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/residence_id_details_sheet.dart';

class ResiidenceQrCodeScreen extends StatefulWidget {
  const ResiidenceQrCodeScreen({super.key});

  static const route = 'residence_qr_code_screen';

  @override
  State<ResiidenceQrCodeScreen> createState() => _ResiidenceQrCodeScreenState();
}

class _ResiidenceQrCodeScreenState extends State<ResiidenceQrCodeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        hasLeading: false,
        title: "Scan Qr Code",
        action: [
          GestureDetector(
            child: SizedBox(
              width: 50,
              child: IconButton(
                onPressed: () => app<AppNavigator>().pop(),
                padding: EdgeInsets.zero,
                icon:
                    Icon(CupertinoIcons.clear, size: 22, color: kDarkGreyColor),
              ),
            ),
          )
        ],
      ),
      backgroundColor: kWhite,
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        child: Column(children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: AppButton.elevated(
                    text: "Continue",
                    onTap: _showCustomerIdDetails,
                  ),
                ),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  _showCustomerIdDetails() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return ResidenceIdDetailsScreen();
      },
    );
  }
}
