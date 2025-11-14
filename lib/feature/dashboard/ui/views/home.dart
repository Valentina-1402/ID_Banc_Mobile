// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/services/message_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/core/widgets/custom_appbar.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/connect/connect_screen.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home/home_screen.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/scan_to_pay/scan_to_pay.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_state.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer__id_details_sheet.dart';

class DashboardHome extends StatefulWidget {
  const DashboardHome({super.key});

  static const route = 'home_screen';

  @override
  State<DashboardHome> createState() => _DashboardHomeState();
}

class _DashboardHomeState extends State<DashboardHome> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
  }

  final tabScreens = [
    HomeScreen(),
    ScanToPayWithQrScreen(),
    ConnectScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    EdgeInsetsGeometry padding = const EdgeInsets.only(top: 15, bottom: 10);
    return WillPopScope(
      onWillPop: () async => false,
      child: BlocConsumer<IdBloc, IdState>(listener: (context, state) {
        if (state is VerifyingOrganization) {
          MyApp.of(context)?.showLoaderOverlay("Verifying Organization...");
        }
        if (state is OrganizationVerifiedSuccessful) {
          MyApp.of(context)?.hideLoaderOverLay();
          showModalBottomSheet(
            context: context,
            elevation: 10,
            isScrollControlled: true,
            builder: (context) {
              return CustomerIdDetailsScreen(
                organizationInfoData: state.organizationInfoRes!.data,
              );
            },
          );
        }
        if (state is OrganizationVerificationError) {
          MyApp.of(context)?.hideLoaderOverLay();
          app<MessageService>().showError(context, state.errMsg);
        }
      }, builder: (context, state) {
        return Scaffold(
          appBar: const CustomAppBar(height: 0),
          body: tabScreens[_currentIndex],
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: kShadowColor.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: BottomNavigationBar(
              currentIndex: _currentIndex,
              selectedItemColor: kDarkTextColor,
              unselectedItemColor: kIndicatorColor,
              backgroundColor: kWhite,
              selectedIconTheme: const IconThemeData(color: kContrastColor),
              unselectedIconTheme: const IconThemeData(color: kIndicatorColor),
              selectedLabelStyle: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: kContrastColor,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: kIconInactive,
              ),
              onTap: (index) => setState(() => _currentIndex = index),
              items: [
                BottomNavigationBarItem(
                  icon: Padding(
                    padding: padding,
                    child: SvgPicture.asset(SvgAssets.homeInactive),
                  ),
                  activeIcon: Padding(
                    padding: padding,
                    child: SvgPicture.asset(SvgAssets.homeActive),
                  ),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Padding(
                    padding: padding,
                    child: SvgPicture.asset(SvgAssets.connectInactive),
                  ),
                  activeIcon: Padding(
                    padding: padding,
                    child: SvgPicture.asset(SvgAssets.connectActive),
                  ),
                  label: "Scan to pay",
                ),
                BottomNavigationBarItem(
                  icon: Padding(
                    padding: padding,
                    child: SvgPicture.asset(SvgAssets.scanIcon),
                  ),
                  activeIcon: Padding(
                    padding: padding,
                    child: SvgPicture.asset(SvgAssets.scanIconBlack,
                        color: kContrastColor),
                  ),
                  label: "Connect",
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
