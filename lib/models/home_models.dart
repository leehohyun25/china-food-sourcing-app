import 'package:flutter/material.dart';
import '../l10n/app_locale.dart';

enum AlertLevel { info, warning, critical }

extension AlertLevelStyle on AlertLevel {
  Color get color {
    switch (this) {
      case AlertLevel.info:
        return const Color(0xFF2563EB);
      case AlertLevel.warning:
        return const Color(0xFFD97706);
      case AlertLevel.critical:
        return const Color(0xFFDC2626);
    }
  }

  IconData get icon {
    switch (this) {
      case AlertLevel.info:
        return Icons.campaign_rounded;
      case AlertLevel.warning:
        return Icons.warning_amber_rounded;
      case AlertLevel.critical:
        return Icons.error_rounded;
    }
  }
}

/// 상단 롤링 배너에 표시되는 알림/속보 한 건.
class AlertBannerItem {
  final AlertLevel level;
  final Map<AppLanguage, String> title;

  const AlertBannerItem({required this.level, required this.title});

  String localized(AppLanguage lang) =>
      title[lang] ?? title[AppLanguage.ko] ?? '';
}

/// 홈 화면 카테고리 그리드의 항목 하나.
class CategoryItem {
  final String labelKey;
  final IconData icon;
  final Color color;

  const CategoryItem({
    required this.labelKey,
    required this.icon,
    required this.color,
  });
}
