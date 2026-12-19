import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../models/suit.dart';
import '../theme.dart';

// Icone d'un palo, rouge pour coeurs et carreaux
class SuitIcon extends StatelessWidget {
  const SuitIcon({super.key, required this.suit, this.size = 20});

  final Suit suit;
  final double size;

  @override
  Widget build(BuildContext context) {
    final couleur = suit.rouge ? AppColors.red : AppColors.text;
    return SvgPicture.string(
      suit.svg,
      width: size,
      height: size,
      theme: SvgTheme(currentColor: couleur),
    );
  }
}
