import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SocialWidget extends StatelessWidget {
  final String iconPath; 

  const SocialWidget({
    super.key,
    required this.iconPath,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 31,
      child: SvgPicture.asset(
        iconPath,
        width: 62,
        height: 62,
      ),
    );
  }
}
