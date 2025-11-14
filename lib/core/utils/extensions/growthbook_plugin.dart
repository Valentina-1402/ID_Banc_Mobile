import 'dart:async';
import 'package:growthbook_sdk_flutter/growthbook_sdk_flutter.dart';

List<Map<String, dynamic>> featureTags = [
  {"tag": "little_shop", "status": false},
  {"tag": "school", "status": true},
  {"tag": "school_fees", "status": true},
  {"tag": "referral", "status": false},
  {"tag": "rating", "status": true},
  {"tag": "help_and_support", "status": true},
  {"tag": "family_invite", "status": true},
  {"tag": "allowance", "status": true},
  {"tag": "gift_links", "status": true},
  {"tag": "request_money", "status": false},
  {"tag": "kids_onboarding", "status": true},
  {"tag": "parents_onboarding", "status": true},
  {"tag": "forgot_password", "status": true},
  {"tag": "link_school", "status": false},
  {"tag": "cards", "status": true},
  {"tag": "tasks", "status": false},
  {"tag": "fund_parent_wallet", "status": true},
  {"tag": "request_card", "status": true},
  {"tag": "quick_transfer", "status": true},
  {"tag": "scan_to_pay", "status": false},
  {"tag": "app_update_and_feature_release", "status": true}
];

class GrowthBookPlugin {
  static GrowthBookSDK? _sdkInstance;

  static Future<void> initialize() async {
    Map<String, dynamic> attrs = {};
    for (var feature in featureTags) {
      attrs.putIfAbsent(feature['tag'], () => feature['status']);
    }

    _sdkInstance = await GBSDKBuilderApp(
      apiKey: "key_prod_de6029835e545aad",
      hostURL: 'https://cdn.growthbook.io/',
      attributes: {"attrs": attrs},
      growthBookTrackingCallBack: (gbExperiment, gbExperimentResult) {
        print("tracking callback called");
      },
      gbFeatures: {
        'some-feature': GBFeature(defaultValue: true),
      },
    ).initialize();

    print("ID Banc Features fetched Successfully...");
  }

  static GrowthBookSDK get instance {
    if (_sdkInstance == null) throw ("Growthbook not initialized!");
    return _sdkInstance!;
  }
}
