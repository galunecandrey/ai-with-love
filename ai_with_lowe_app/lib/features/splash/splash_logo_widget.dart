import 'package:ai_with_love_app/common/localization/localizations.dart';
import 'package:ai_with_love_app/theme/text_styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vitals_arch/vitals_arch.dart';
import 'package:vitals_core/vitals_core.dart';

class SplashLogo extends StatefulWidget {
  const SplashLogo({super.key});

  @override
  State<SplashLogo> createState() => _SplashLogoState();
}

class _SplashLogoState extends State<SplashLogo> with SingleTickerProviderStateMixin {
  late Animation<double> animation;
  late AnimationController controller;

  late final _opacityTween = Tween<double>(begin: 0.1, end: 1);
  late final _sizeTween = Tween<double>(begin: 0, end: 480);

  @override
  void initState() {
    super.initState();
    controller = AnimationController(duration: const Duration(seconds: 2), vsync: this);
    animation = CurvedAnimation(parent: controller, curve: Curves.easeIn);
    animation.addListener(() {
      setState(() {});
    });
    controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.read<PlatformProvider>().isMobile;
    return Opacity(
      opacity: _opacityTween.evaluate(animation),
      child: SizedBox(
        height: isMobile ? 56 : 72,
        width: _sizeTween.evaluate(animation),
        child: Hero(
          tag: 'login_logo',
          child: Center(
            child: Text(
              context.translate(CommonTranslationKeys.kGlobalAppName),
              style: isMobile ? TextStyles.styles().boldWhiteLogo32 : TextStyles.styles().boldWhiteLogo64,
              overflow: TextOverflow.fade,
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
