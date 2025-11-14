// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/core/widgets/custom_appbar.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_nin_verification_screen.dart';

class AccountNinScreen extends StatelessWidget {
  const AccountNinScreen({super.key});

  static const route = 'account_nin_screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        hasLeading: true,
        title: "Verify your profile",
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeadingText(
                "Generate your virtual NIN using the following options:",
                align: TextAlign.start,
              ),
              Image.asset(ImageAssets.quickActions),
              AppText(
                "Option 1: ",
                size: 15,
                weight: FontWeight.w600,
                color: kContrastColor,
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(bottom: 5, left: 15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: Icon(Icons.circle, size: 7, color: Colors.black),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: RichText(
                        textAlign: TextAlign.start,
                        text: TextSpan(
                          text: "Open the ",
                          style: TextStyle(
                            fontFamily: 'General Sans',
                            fontSize: 15,
                            height: 1.5,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                          children: [
                            TextSpan(
                              text: "NIMC mobile app ",
                              style: TextStyle(
                                fontFamily: 'General Sans',
                                fontSize: 15,
                                height: 1.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            TextSpan(
                              text: "and enter your 6-digit PIN to log in. ",
                              style: TextStyle(
                                fontFamily: 'General Sans',
                                fontSize: 15,
                                height: 1.5,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(bottom: 5, left: 15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: Icon(Icons.circle, size: 7, color: Colors.black),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: AppText(
                        "Once you are logged in, click on Get Virtual NIN.",
                        size: 15,
                        weight: FontWeight.w400,
                        color: kContrastColor,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(bottom: 5, left: 15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: Icon(Icons.circle, size: 7, color: Colors.black),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: AppText(
                        "Click on “Search Approved Enterprise” and specify SEAMFIX as the enterprise",
                        size: 15,
                        weight: FontWeight.w400,
                        color: kContrastColor,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(bottom: 5, left: 15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: Icon(Icons.circle, size: 7, color: Colors.black),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: RichText(
                        textAlign: TextAlign.start,
                        text: TextSpan(
                          text:
                              "Click the copy button to copy the code and paste into Payed App by tapping",
                          style: TextStyle(
                            fontFamily: 'General Sans',
                            fontSize: 15,
                            height: 1.5,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                          children: [
                            TextSpan(
                              text: " “I have my Virtual NIN” ",
                              style: TextStyle(
                                fontFamily: 'General Sans',
                                fontSize: 15,
                                height: 1.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            TextSpan(
                              text: "below to continue. ",
                              style: TextStyle(
                                fontFamily: 'General Sans',
                                fontSize: 15,
                                height: 1.5,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),
              Container(
                height: 1,
                color: Colors.grey,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    30,
                    (index) => Container(
                      width: 5,
                      height: 1,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              AppText(
                "Option 2: ",
                size: 15,
                weight: FontWeight.w600,
                color: kContrastColor,
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(bottom: 5, left: 15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: Icon(Icons.circle, size: 7, color: Colors.black),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: RichText(
                        textAlign: TextAlign.start,
                        text: TextSpan(
                          text:
                              "Generate your Virtual NIN using USSD, by specifying SEAMFIX Agent ID: ",
                          style: TextStyle(
                            fontFamily: 'General Sans',
                            fontSize: 15,
                            height: 1.5,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                          children: [
                            TextSpan(
                              text: "951641",
                              style: TextStyle(
                                fontFamily: 'General Sans',
                                fontSize: 15,
                                height: 1.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(bottom: 5, left: 35),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 5),
                    Expanded(
                      child: RichText(
                        textAlign: TextAlign.start,
                        text: TextSpan(
                          text: "E.g ",
                          style: TextStyle(
                            fontFamily: 'General Sans',
                            fontSize: 15,
                            height: 1.5,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                          children: [
                            TextSpan(
                              text: "*346*3*Your NIN*951641#",
                              style: TextStyle(
                                fontFamily: 'General Sans',
                                fontSize: 18,
                                height: 1.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(bottom: 5, left: 15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: Icon(Icons.circle, size: 7, color: Colors.black),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: AppText(
                        "An SMS message will be sent back to you containing the Virtual NIN generated.",
                        size: 15,
                        weight: FontWeight.w400,
                        color: kContrastColor,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(bottom: 5, left: 15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: Icon(Icons.circle, size: 7, color: Colors.black),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: RichText(
                        textAlign: TextAlign.start,
                        text: TextSpan(
                          text:
                              "Copy the code and paste into Payed App by tapping",
                          style: TextStyle(
                            fontFamily: 'General Sans',
                            fontSize: 15,
                            height: 1.5,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                          children: [
                            TextSpan(
                              text: " “I have my Virtual NIN” ",
                              style: TextStyle(
                                fontFamily: 'General Sans',
                                fontSize: 15,
                                height: 1.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            TextSpan(
                              text: "below to continue.",
                              style: TextStyle(
                                fontFamily: 'General Sans',
                                fontSize: 15,
                                height: 1.5,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(top: 32.0),
                child: AppButton.elevated(
                  onTap: () {
                    app<AppNavigator>()
                        .pushNamed(AccountNinVerificationScreen.route);
                  },
                  text: "I have my Virtual NIN",
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
