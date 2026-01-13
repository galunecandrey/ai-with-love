import 'package:ai_with_love_app/common/widgets/buttons/vitals_button_widget.dart';
import 'package:ai_with_love_app/theme/colors.dart';
import 'package:flutter/material.dart';

class BottomExpandedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final Color color;

  const BottomExpandedButton({
    required this.onPressed,
    required this.text,
    this.color = AppColors.visionableMidBlue,
    super.key,
  });

  @override
  Widget build(BuildContext context) => Container(
        color: onPressed == null ? AppColors.lightGray : color,
        child: SafeArea(
          child: VitalsButton(
            text: text,
            style: VitalsButtonStyle.bottomExpanded,
            onPressed: onPressed,
            color: color,
          ),
        ),
      );
}
