import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'app_language.dart';
import 'app_strings.dart';

/// Selector ES/EN compacto y accesible. Reconstruye la UI al cambiar de
/// idioma (vía [AppLanguage]), sin recargar la página.
class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key, this.onDark = false});

  /// Ajusta el contraste cuando se monta sobre un fondo oscuro.
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: AppLanguage.instance,
      builder: (context, current, _) {
        final strings = AppStrings.current;
        return Semantics(
          container: true,
          label: strings.languageSelectorLabel,
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: onDark
                  ? AppColors.surface.withAlpha(36)
                  : AppColors.backgroundSoft,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: onDark ? Colors.transparent : AppColors.border,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _LangSegment(
                  code: 'es',
                  label: 'ES',
                  tooltip: strings.spanish,
                  selected: current == 'es',
                  onDark: onDark,
                ),
                _LangSegment(
                  code: 'en',
                  label: 'EN',
                  tooltip: strings.english,
                  selected: current == 'en',
                  onDark: onDark,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _LangSegment extends StatelessWidget {
  const _LangSegment({
    required this.code,
    required this.label,
    required this.tooltip,
    required this.selected,
    required this.onDark,
  });

  final String code;
  final String label;
  final String tooltip;
  final bool selected;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final Color foreground = selected
        ? AppColors.surface
        : (onDark ? AppColors.surface : AppColors.textSecondary);

    return Semantics(
      button: true,
      selected: selected,
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: selected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
          child: InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: selected
                ? null
                : () => AppLanguage.instance.setLanguage(code),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(
                label,
                style: AppTextStyles.labelMedium.copyWith(
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                  color: foreground,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
