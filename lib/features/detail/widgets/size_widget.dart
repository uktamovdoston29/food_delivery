

import 'package:flutter/material.dart';
import 'package:take_exam/core/colors/app_colors.dart';

class SizeWidget extends StatelessWidget {
  const SizeWidget({
    super.key, required this.size,
  });
  final int size;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 24,
      backgroundColor: AppColors.orange,
      child: Text("$size``"),
    );
  }
}
