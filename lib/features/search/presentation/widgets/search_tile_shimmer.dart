import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerListTile extends StatelessWidget {
  const ShimmerListTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      period: Duration(milliseconds: 2600),
      highlightColor: Colors.grey[100]!,
      direction: ShimmerDirection.ltr,
      child: ListView.builder(
          itemCount: 3,
          shrinkWrap: true,
          itemBuilder: (context, i) {
            return ListTile(
              leading: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                width: 50.0,
                height: 50.0,
              ),
              title: Container(
                margin: EdgeInsets.only(
                  right: 100,
                ),
                width: double.infinity,
                height: 16.0,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.white,
                ),
              ),
              subtitle: Container(
                margin: EdgeInsets.only(
                  right: 180,
                ),
                width: double.infinity,
                height: 14.0,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.white,
                ),
              ),
            );
          }),
    );
  }
}
