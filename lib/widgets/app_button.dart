import 'package:flutter/material.dart';

import '../theme.dart';

// Bouton au style du site, avec fond surface, bordure et texte vert
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.grand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool grand;

  @override
  Widget build(BuildContext context) {
    final actif = onPressed != null;
    final couleur = actif ? AppColors.accent : AppColors.border;
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          padding: WidgetStatePropertyAll(EdgeInsets.all(grand ? 18 : 12)),
          backgroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.pressed)
                ? AppColors.accent
                : AppColors.surface,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.pressed) ? AppColors.bg : couleur,
          ),
          side: WidgetStatePropertyAll(BorderSide(color: couleur)),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: fontTitre,
            fontVariations: poidsGras,
            fontSize: grand ? 19 : 16,
          ),
        ),
      ),
    );
  }
}
