// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:id_banc_mobile/core/dto/trans_history_res/trans_history_response.dart';
import 'package:id_banc_mobile/feature/authentication/data/model/bvn_verification_option.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/forget_password/account_password_changed_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/forget_password/change_password_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/forget_password/check_email_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/forget_password_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_in.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_in/account_otp_login_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_in/account_verify_otp_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_in/welcome_back.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_activate_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_bvn_otp_verification_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_bvn_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_created_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_email_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_liveness_check_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_nin_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_nin_verification_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_password_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_verification_info_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_verification_method_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_verification_template_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_verify_account_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_verify_email_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_verify_phone_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/widgets/liveness_verify_sheet.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/widgets/otp_method_modal_sheet.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home/view_id_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer_debit_card_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer_id_information_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer_transaction_history_detail_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer_transaction_history_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/nfc/customer_nfc_card_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/qr_code_scan_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/verification/bvn_verification.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/verification/nin_verification.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/verification/nin_verification_info.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/debit_card_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/employee_id_information_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/employee_id_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/nfc/activity_history_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/nfc/nfc_card_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/transaction_history_detail_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/transaction_history_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/invoice/due/security_levy_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/invoice/paid/paid_security_levy_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/invoice/residence_invoice_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/residence_qr_code_scan_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/residence_id_information_screen.dart';
import 'package:id_banc_mobile/feature/home/ui/views/onboarding_screen.dart';
import 'package:id_banc_mobile/feature/user_account/views/document_upload/id_verification.dart';
import 'package:id_banc_mobile/feature/user_account/views/user_account_screen.dart';
import 'package:logger/logger.dart';

final Logger _log = Logger();

/// Determines what [PageRoute] is used for the new route.
///
/// This determines the transition animation for the new route.
enum RouteType {
  defaultRoute,
  fade,
}

/// The [AppNavigator] contains the [Navigator] key used by the root
/// [MaterialApp]
///
/// This allows for navigation without access to the [BuildContext]
class AppNavigator {
  final GlobalKey<NavigatorState> key = GlobalKey<NavigatorState>();

  NavigatorState? get state => key.currentState;

  void pop<T extends Object>([T? result]) => state?.pop<T>(result);

  void popUntil<T extends Object>(RoutePredicate predicate) =>
      state?.popUntil(predicate);

  void popUntilNamed(String route) =>
      state?.popUntil(ModalRoute.withName(route));

  void popUntilWithParam<T extends Object>(RoutePredicate predicate) =>
      state?.popUntil(predicate);

  Future<bool>? maybePop<T extends Object>([T? result]) =>
      state?.maybePop(result);

  Future<T?>? push<T>(Route<T> route) => state?.push(route);

  void pushReplacementNamed(String route,
      {RouteType type = RouteType.defaultRoute,
      Map<String, dynamic>? arguments}) {
    state?.pushReplacementNamed(route,
        arguments: <String, dynamic>{'routeType': type, ...?arguments});
  }

  void pushNamed(String route,
      {RouteType type = RouteType.defaultRoute,
      Map<String, dynamic>? arguments}) {
    state?.pushNamed(route,
        arguments: <String, dynamic>{'routeType': type, ...?arguments});
  }

  void pushNamedAndRemoveUntil(String route,
      {bool Function(Route<dynamic>)? predicate,
      RouteType type = RouteType.defaultRoute,
      Map<String, dynamic>? arguments}) {
    state?.pushNamedAndRemoveUntil(route, predicate ?? (route) => false,
        arguments: <String, dynamic>{'routeType': type, ...?arguments});
  }
}

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  final routeName = settings.name;
  _log.i('Navigating to $routeName');

  final arguments =
      settings.arguments as Map<String, dynamic>? ?? <String, dynamic>{};
  RouteType routeType =
      arguments['routeType'] as RouteType? ?? RouteType.defaultRoute;

  Widget screen;

  switch (routeName) {
    case '/':
    case SignInScreen.route:
      screen = const SignInScreen();
      break;

    case SignUpScreen.route:
      screen = const SignUpScreen();
      break;

    case AccountPasswordScreen.route:
      screen = const AccountPasswordScreen();
      break;

    case AccountVerifyEmailScreen.route:
      screen =
          AccountVerifyEmailScreen(emailAddress: arguments["emailAddress"]);
      break;

    case AccountEmailScreen.route:
      screen = const AccountEmailScreen();
      break;

    case AccountVerifyPhoneScreen.route:
      screen = AccountVerifyPhoneScreen(phoneNumber: arguments["phoneNumber"]);
      break;

    case AccountCreatedScreen.route:
      screen = const AccountCreatedScreen();
      break;

    case WelcomeBackScreen.route:
      screen = WelcomeBackScreen();
      break;

    case AccountOtpLoginScreen.route:
      screen = const AccountOtpLoginScreen();
      break;

    case BvnVerificationScreen.route:
      screen = const BvnVerificationScreen();
      break;

    case ForgetPasswordScreen.route:
      screen = const ForgetPasswordScreen();
      break;

    case AccountVerifyOtpScreen.route:
      screen = const AccountVerifyOtpScreen();
      break;

    case AccountActivatescreen.route:
      screen = const AccountActivatescreen();
      break;

    case ChangePasswordScreen.route:
      screen = ChangePasswordScreen(emailAddress: arguments["emailAddress"]);
      break;

    case AccountPasswordChangedScreen.route:
      screen = const AccountPasswordChangedScreen();
      break;

    case NinVerificationInfoScreen.route:
      screen = const NinVerificationInfoScreen();
      break;

    case NinVerificationScreen.route:
      screen = const NinVerificationScreen();
      break;

    case CheckEmailScreen.route:
      screen = CheckEmailScreen(emailAddress: arguments["emailAddress"]);
      break;

    case AccountVerifyAccountScreen.route:
      final email = arguments['email'] as String;
      final otpId = arguments['otpId'] as String;
      screen = AccountVerifyAccountScreen(
        email: email,
        otpId: otpId,
      );
      break;

    case AccountVerificationInfoScreen.route:
      screen = const AccountVerificationInfoScreen();
      break;

    case AccountVerificationTemplateScreen.route:
      screen = const AccountVerificationTemplateScreen();
      break;

    case AccountVerificationScreen.route:
      screen = const AccountVerificationScreen();
      break;

    case IdVerificationScreen.route:
      screen = IdVerificationScreen(idType: arguments["idType"]);
      break;

    case AccountNinScreen.route:
      screen = const AccountNinScreen();
      break;

    case OTPVerificationOptionSheet.route:
      // final proceed = arguments['proceed'] as Method;
      final options = arguments['options'] as ExternalServiceResponseData;
      screen = OTPVerificationOptionSheet(options: options);
      break;

    case AccountBvnOtpVeirifcationScreen.route:
      final otpMethod = arguments['otpMethod'] as Method;
      screen = AccountBvnOtpVeirifcationScreen(
        sessionId: arguments["sessionId"],
        bvn: arguments["bvn"],
        otpMethod: otpMethod,
      );
      break;

    case AccountNinVerificationScreen.route:
      screen = const AccountNinVerificationScreen();
      break;

    case AccountBvnScreen.route:
      screen = const AccountBvnScreen();
      break;

    case AccountLivenessCheckScreen.route:
      screen = const AccountLivenessCheckScreen();
      break;

    case DashboardHome.route:
      screen = const DashboardHome();
      break;

    case ViewIdScreen.route:
      screen = const ViewIdScreen();
      break;

    case EmployeeIdScreen.route:
      screen = const EmployeeIdScreen();
      break;

    case EmployeeIdInfoScreen.route:
      screen = const EmployeeIdInfoScreen();
      break;

    case DebitCardScreen.route:
      screen = const DebitCardScreen();
      break;

    case TransactionHistoryScreen.route:
      screen = const TransactionHistoryScreen();
      break;

    case TransactionHistoryDetailScreen.route:
      screen = const TransactionHistoryDetailScreen();
      break;

    case NfcCardScreen.route:
      screen = const NfcCardScreen();
      break;

    case ActivityHistoryScreen.route:
      screen = const ActivityHistoryScreen();
      break;

    case CustomerIdInformationScreen.route:
      final customerData = arguments['customerData'] as CustomerData;
      screen = CustomerIdInformationScreen(
        customerData: customerData,
      );
      break;

    case CustomerQrCodeScreen.route:
      screen = const CustomerQrCodeScreen();
      break;

    case CustomerDebitCardScreen.route:
      screen = const CustomerDebitCardScreen();
      break;

    case CustomerTransactionHistorySceeen.route:
      final cardId = arguments['cardId'] as String;
      screen = CustomerTransactionHistorySceeen(cardId: cardId);
      break;

    case CustomerTransactionHistoryDetailScreen.route:
      final transHistoryData =
          arguments['transHistoryData'] as TransHistoryData;
      screen = CustomerTransactionHistoryDetailScreen(
        transHistoryData: transHistoryData,
      );
      break;

    case CustomerNfcCardScreen.route:
      screen = const CustomerNfcCardScreen();
      break;

    case UserAccountScreen.route:
      final heroTag = arguments['heroTag'] as String;
      screen = UserAccountScreen(heroTag: heroTag);
      break;

    case ResiidenceQrCodeScreen.route:
      screen = const ResiidenceQrCodeScreen();
      break;

    case ResidenceIdInformationScreen.route:
      screen = const ResidenceIdInformationScreen();
      break;

    case LivenessVerifySheet.route:
      screen = const LivenessVerifySheet();
      break;

    case ResidenceInvoiceScreen.route:
      screen = const ResidenceInvoiceScreen();
      break;

    case SecurityLevyScreen.route:
      screen = const SecurityLevyScreen();
      break;

    case PaidSecurityLevyScreen.route:
      screen = const PaidSecurityLevyScreen();
      break;

    default:
      screen = OnboardingScreen();
  }

  switch (routeType) {
    case RouteType.fade:
      return MaterialPageRoute<void>(
        builder: (_) => screen,
        settings: RouteSettings(name: routeName, arguments: arguments),
      );

    case RouteType.defaultRoute:
      return MaterialPageRoute<void>(
        builder: (_) => screen,
        settings: RouteSettings(name: routeName, arguments: arguments),
      );

    default:
      return MaterialPageRoute<void>(
        builder: (_) => screen,
        settings: RouteSettings(name: routeName, arguments: arguments),
      );
  }
}
