import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_button.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/core/widgets/custom_appbar.dart';
import 'package:id_banc_mobile/core/widgets/input_group.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/employee_details_sheet.dart';

class EmployeeIdScreen extends StatefulWidget {
  const EmployeeIdScreen({super.key});

  static const route = 'employee_id_screen';

  @override
  State<EmployeeIdScreen> createState() => _EmployeeIdScreenState();
}

class _EmployeeIdScreenState extends State<EmployeeIdScreen> {
  final TextEditingController employeeIdNumberController =
      TextEditingController();

  final _emailFocusNode = FocusNode();

  String? _emailError;
  String? _passwordError;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(hasLeading: true),
      backgroundColor: kWhite,
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        child: Column(children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  "Add Employee ID",
                  size: 22,
                  weight: FontWeight.w700,
                  // align: TextAlign.center,
                ),
                SizedBox(height: 10),
                AppText(
                  "Please provide the employee identity number issued to you by your employer.",
                  color: kDarkGreyTextColor,
                  // height: 1.5,
                ),
                SizedBox(height: 30),
                InputGroup(
                  controller: employeeIdNumberController,
                  label: "Employee ID Number",
                  hint: "Enter ID",
                  error: _emailError,
                  type: TextInputType.number,
                  action: TextInputAction.next,
                  onFieldSubmitted: (_) =>
                      FocusScope.of(context).requestFocus(_emailFocusNode),
                  onChange: (str) => (),
                ),
                SizedBox(height: 10),
                AppButton.elevated(
                  text: "Continue",
                  onTap: _showEmployeeIdDetails,
                ),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  _showEmployeeIdDetails() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return EmployeeDetailsScreen();
      },
    );
  }
}
