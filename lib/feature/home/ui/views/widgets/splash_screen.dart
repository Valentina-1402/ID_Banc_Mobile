// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:id_banc_pos/core/dto/login_response/user.dart';
// import 'package:id_banc_pos/core/widgets/app_text.dart';
// import 'package:id_banc_pos/feature/authentication/ui/bloc/authentication_bloc.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({Key? key}) : super(key: key);
//   static const route = 'splash_screen';

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   late AuthenticationBloc _authBloc;
//   late UserAccount _authUser;

//   @override
//   void initState() {
//     _authBloc = context.read<AuthenticationBloc>();

//     _authUser = _authBloc.state.userAccount!;

//     super.initState();
//   }

//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final isSmallScreen = size.height <= 700;
//     return SingleChildScrollView(
//       physics: const AlwaysScrollableScrollPhysics(),
//       padding: EdgeInsets.only(top: isSmallScreen ? 20 : 24),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [AppText('text')],
//       ),
//     );
//   }
// }
