import 'package:flutter/material.dart';
import 'package:take_exam/core/colors/app_colors.dart';
import 'package:flutter_svg/svg.dart';

class IngredentsWidgets extends StatelessWidget {
  const IngredentsWidgets({super.key, required this.icons});
  final String icons;
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 25,
      backgroundColor: AppColors.whiteoranhe,
      child: SvgPicture.asset(icons, width: 24, height: 24),
    );
  }
}
