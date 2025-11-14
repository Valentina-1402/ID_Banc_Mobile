// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/dto/customer_id_response/customer_id_response.dart';
import 'package:id_banc_mobile/core/models/id_registration_request.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home/view_id_screen.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_event.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_state.dart';

class CustomerIdDetailsScreen extends StatefulWidget {
  const CustomerIdDetailsScreen(
      {super.key, required this.organizationInfoData});

  final OrganizationInfoData? organizationInfoData;

  @override
  State<CustomerIdDetailsScreen> createState() =>
      _CustomerIdDetailsScreenState();
}

class _CustomerIdDetailsScreenState extends State<CustomerIdDetailsScreen> {
  late List<String> descriptionParts;

  @override
  void initState() {
    super.initState();
    descriptionParts =
        _parseDescription(widget.organizationInfoData!.description!);
  }

  List<String> _parseDescription(String description) {
    final parts = description.split(RegExp(r'\n\n'));
    return parts.map((part) => part.trim()).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => app<AppNavigator>().pop(),
                  padding: EdgeInsets.zero,
                  icon: Icon(CupertinoIcons.chevron_down,
                      size: 22, color: kDarkGreyColor),
                ),
                SizedBox(height: 20),
                CircularShadwowContainer(
                  asset: ImageAssets.schoolableLogo,
                  assetSize: 32,
                  size: 64,
                ),
                SizedBox(height: 20),
                HeadingText(
                  widget.organizationInfoData!.issuerName!,
                  size: 22,
                  weight: FontWeight.w700,
                  // align: TextAlign.center,
                ),
                SizedBox(height: 5),
                AppText(
                  "Benefits you’ll drive from being a registered customer on ${widget.organizationInfoData!.issuerName!}.",
                  color: kDarkGreyTextColor,
                  // height: 1.5,
                ),
                SizedBox(height: 40),
                ...descriptionParts.map((part) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: CustomerIdInfoWidget(customerInfo: part),
                    )),
                // Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20.0),
                  child: AppButton.elevated(
                    text: "Continue",
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        elevation: 10,
                        isScrollControlled: true,
                        builder: (context) {
                          return CustomerInfoDetailsSheet(
                              orgName:
                                  widget.organizationInfoData!.issuerName!);
                        },
                      );
                    },
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  // _showCustomerInfoDetailSheet() {
  //   app<AppNavigator>().pop();
  //   showModalBottomSheet(
  //     context: context,
  //     elevation: 10,
  //     isScrollControlled: true,
  //     builder: (context) {
  //       return CustomerInfoDetailsSheet();
  //     },
  //   );
  // }
}

class CustomerInfoDetailsSheet extends StatefulWidget {
  const CustomerInfoDetailsSheet({
    super.key,
    required this.orgName,
  });

  final String orgName;

  @override
  State<CustomerInfoDetailsSheet> createState() =>
      _CustomerInfoDetailsSheetState();
}

class _CustomerInfoDetailsSheetState extends State<CustomerInfoDetailsSheet> {
  final fullName = app<AuthPreferences>().fullName;
  String bvn = app<AuthPreferences>().bvn;
  String nin = app<AuthPreferences>().nin;

  @override
  void initState() {
    super.initState();
    nin = app<AuthPreferences>().nin;
    bvn = app<AuthPreferences>().bvn;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<IdBloc, IdState>(
      listener: (context, state) {
        if (state is RegisteringCustomer) {
          MyApp.of(context)?.showLoaderOverlay("Registering Customer ID...");
        }
        if (state is CustomerRegisteredSuccessful) {
          MyApp.of(context)?.hideLoaderOverLay();
          showModalBottomSheet(
            context: context,
            elevation: 10,
            isScrollControlled: true,
            builder: (context) {
              return CustomerIdApproved(orgName: widget.orgName);
            },
          );
        }
        if (state is CustomerRegistrationError) {
          MyApp.of(context)?.hideLoaderOverLay();
          app<MessageService>().showError(context, state.errMsg);
        }
      },
      builder: (context, state) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.9,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: kWhite,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () => app<AppNavigator>().pop(),
                      padding: EdgeInsets.zero,
                      icon: Icon(CupertinoIcons.chevron_down,
                          size: 22, color: kDarkGreyColor),
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        CircularContainer(
                          asset: SvgAssets.idBanc,
                          assetColor: kWhite,
                          assetSize: 20,
                          color: kCircleColor,
                          size: 48,
                        ),
                        SvgPicture.asset(SvgAssets.plusDark),
                        SizedBox(width: 20),
                        CircularShadwowContainer(
                          asset: ImageAssets.schoolableLogo,
                          assetSize: 20,
                          size: 48,
                        ),
                      ],
                    ),
                    SizedBox(height: 30),
                    AppText(
                      "You are about to connect to ${widget.orgName}",
                      size: 22,
                      weight: FontWeight.w700,
                      // align: TextAlign.center,
                    ),
                    SizedBox(height: 10),
                    AppText(
                      "Here are the information we will be providing to ${widget.orgName}:",
                      color: kDarkGreyTextColor,
                      // height: 1.5,
                    ),
                    SizedBox(height: 30),
                    CustomerOrgInfo(
                      title: "Full Name",
                      subtitle: fullName,
                      showAddNew: false,
                    ),
                    Divider(thickness: 0.5, height: 40),
                    // CustomerOrgInfo(
                    //   title: "Bank Verification Number",
                    //   subtitle: bvn.isEmpty ? "N/A" : bvn,
                    //   onTap: () {
                    //     app<AppNavigator>()
                    //         .pushNamed(BvnVerificationScreen.route);
                    //   },
                    //   showAddNew: bvn.isEmpty,
                    // ),
                    // Divider(thickness: 0.5, height: 40),
                    // CustomerOrgInfo(
                    //   title: "National Identity Number (NIN)",
                    //   subtitle: nin.isEmpty ? "N/A" : nin,
                    //   onTap: () {
                    //     app<AppNavigator>()
                    //         .pushNamed(NinVerificationInfoScreen.route);
                    //   },
                    //   showAddNew: nin.isEmpty,
                    // ),
                    // Divider(thickness: 0.5, height: 40),
                    // CustomerOrgInfo(
                    //   title: "International Passport",
                    //   subtitle: "N/A",
                    //   onTap: () {
                    //     // app<AppNavigator>()
                    //     //     .pushNamed(AccountNinVerificationScreen.route);
                    //   },
                    //   showAddNew: true,
                    // ),
                    Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20.0),
                      child: Row(
                        children: [
                          Flexible(
                            child: AppButton.outlined(
                              text: "Cancel",
                              onTap: () {
                                app<AppNavigator>().pop();
                              },
                            ),
                          ),
                          Flexible(
                            flex: 2,
                            child: AppButton.elevated(
                              text: "Approve Connection",
                              // disabled: bvn.isEmpty || nin.isEmpty,
                              onTap: _didTapRegister,
                            ),
                          ),
                          // Spacer(flex: 2),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _didTapRegister() {
    final userId = app<AuthPreferences>().userId;
    final cardNumber = app<AuthPreferences>().cardNumber;
    final request = CustomerIdRegReq(
      userId: userId,
      cardPan: cardNumber,
    );

    final idBloc = context.read<IdBloc>();
    idBloc.add(CustomerIdRegisteration(request));
  }

  // void _didTapApprove() {
  //   showModalBottomSheet(
  //     context: context,
  //     elevation: 10,
  //     isScrollControlled: true,
  //     builder: (context) {
  //       return CustomerIdApproved();
  //     },
  //   );
  // }
}

class CustomerOrgInfo extends StatelessWidget {
  const CustomerOrgInfo({
    super.key,
    required this.title,
    required this.subtitle,
    this.showAddNew = false,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool showAddNew;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              title,
              size: 15,
              weight: FontWeight.w700,
            ),
            AppText(
              showAddNew ? 'N/A' : subtitle,
              weight: FontWeight.w500,
              size: 15,
              color: kDarkGreyTextColor,
            ),
          ],
        ),
        if (showAddNew)
          TabButton(
            onTap: onTap ?? () {},
            height: 34,
            buttonType: ButtonType.outline,
            textColor: kAddNowTextColor,
            backgroundColor: kAddNowColor,
            text: "Add Now",
            icon: SvgPicture.asset(
              SvgAssets.plusWhite,
              color: kAddNowTextColor,
            ),
          ),
      ],
    );
  }
}

class CustomerIdApproved extends StatefulWidget {
  const CustomerIdApproved({
    super.key,
    required this.orgName,
  });

  final String orgName;

  @override
  State<CustomerIdApproved> createState() => _CustomerIdApprovedState();
}

class _CustomerIdApprovedState extends State<CustomerIdApproved> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            onPressed: () => app<AppNavigator>().pop(),
            padding: EdgeInsets.zero,
            icon: Icon(CupertinoIcons.chevron_down,
                size: 22, color: kDarkGreyColor),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // SizedBox(height: 20),
                Spacer(),
                CircularContainer(
                  asset: SvgAssets.check,
                  assetSize: 20,
                  color: kCircleColor,
                  size: 64,
                ),
                SizedBox(height: 30),
                HeadingText("Customer ID added"),
                Padding(
                  padding: EdgeInsets.only(top: 5),
                  child: AppText(
                    "We have sucessfully added ${widget.orgName} to the list of your Customer ID.",
                    color: kDarkGreyTextColor,
                    align: TextAlign.center,
                  ),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: Column(
                    children: [
                      AppButton.elevated(
                        text: "Done",
                        onTap: () {
                          app<AppNavigator>()
                              .pushNamedAndRemoveUntil(DashboardHome.route);
                        },
                      ),
                      AppButton.outlined(
                        text: "View ID Information",
                        onTap: () {
                          // app<AppNavigator>().pop();
                          app<AppNavigator>().pushNamed(ViewIdScreen.route);
                        },
                      ),
                      // Spacer(flex: 2),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CustomerIdInfoWidget extends StatelessWidget {
  const CustomerIdInfoWidget({super.key, required this.customerInfo});

  final String customerInfo;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircularContainer(
          asset: SvgAssets.check,
          assetSize: 6,
          color: kCircleColorBg,
          size: 17,
        ),
        Expanded(
          child: AppText(
            customerInfo,
            color: kDarkGreyTextColor,
          ),
        )
      ],
    );
  }
}
