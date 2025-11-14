// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/utils/extensions/extensions.dart';
import 'package:id_banc_mobile/core/widgets/shimmer_item.dart';

class ShimmerListItem extends StatelessWidget {
  const ShimmerListItem({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      width: double.infinity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShimmerItem(height: 45, width: 45, shape: CircleBorder()),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShimmerItem(height: 24, width: 144),
                  SizedBox(height: 4),
                  ShimmerItem(height: 16, width: 100),
                ],
              ),
            ),
          ),
          ShimmerItem(
            height: 34,
            width: 95,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(13),
            ),
          ),
        ],
      ),
    );
  }
}

class ShimmerConversationListItem extends StatelessWidget {
  const ShimmerConversationListItem({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      width: double.infinity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShimmerItem(height: 45, width: 45, shape: CircleBorder()),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShimmerItem(height: 24, width: 144),
                  SizedBox(height: 4),
                  ShimmerItem(height: 16, width: 100),
                ],
              ),
            ),
          ),
          Column(
            children: [
              ShimmerItem(
                height: 15,
                width: 75,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              SizedBox(height: 20),
              ShimmerItem(
                height: 20,
                width: 75,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
