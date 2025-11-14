import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/utils/extensions/extensions.dart';

class ProfileBalanceInfo extends StatelessWidget {
  const ProfileBalanceInfo(
      {super.key, required this.availableBalance, required this.onTap});

  final String availableBalance;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => {HapticFeedback.mediumImpact(), onTap()},
      child: Padding(
        padding: const EdgeInsets.only(top: 25.0, bottom: 20),
        child: Row(
          children: [
            SvgPicture.asset(SvgAssets.microsoft),
            Padding(
              padding: const EdgeInsets.only(left: 8.0, right: 4),
              child: AppText(
                "Payed Business Balance - $availableBalance",
                size: 14,
                color: kPrimaryColor,
                weight: FontWeight.w600,
              ),
            ),
            const Icon(CupertinoIcons.chevron_forward,
                color: kPrimaryColor, size: 16)
          ],
        ),
      ),
    );
  }
}
