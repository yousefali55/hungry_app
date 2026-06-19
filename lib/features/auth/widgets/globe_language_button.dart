import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry_app/core/localization/cubit/language_cubit.dart';
class GlobeLanguageButton extends StatefulWidget {
  const GlobeLanguageButton({super.key});

  @override
  State<GlobeLanguageButton> createState() => _GlobeLanguageButtonState();
}

class _GlobeLanguageButtonState extends State<GlobeLanguageButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    _controller.forward(from: 0);
    context.read<LanguageCubit>().changeLanguage(Locale(
        context.read<LanguageCubit>().state.languageCode == 'en'
            ? 'ar'
            : 'en'));
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LanguageCubit>().state;
    final isEnglish = locale.languageCode == 'en';

    return GestureDetector(
      onTap: _toggle,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final angle = _controller.value * pi;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()..rotateY(angle),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.public,
                    color: isEnglish ? Colors.white : const Color(0xFFD6FF5F),
                  ),

                  const SizedBox(width: 8),

                  // النص ثابت الاتجاه عشان ميقلبش مع RTL
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        isEnglish ? "EN • English" : "AR • العربية",
                        key: ValueKey(isEnglish),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
