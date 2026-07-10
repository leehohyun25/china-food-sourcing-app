import 'package:flutter/material.dart';
import '../l10n/app_locale.dart';
import '../models/home_models.dart';

/// 실제 서비스에서는 API 응답으로 교체될 목(mock) 데이터.
final List<AlertBannerItem> mockAlerts = [
  const AlertBannerItem(
    level: AlertLevel.critical,
    title: {
      AppLanguage.ko: '[긴급] 중국 식품첨가물 신규 기준 7/15 시행',
      AppLanguage.en: '[Urgent] New China food additive standard effective Jul 15',
      AppLanguage.zh: '【紧急】中国食品添加剂新标准7月15日起实施',
    },
  ),
  const AlertBannerItem(
    level: AlertLevel.warning,
    title: {
      AppLanguage.ko: '포장재 수출입 라벨 규정 개정 예고',
      AppLanguage.en: 'Packaging export/import labeling rules to be revised',
      AppLanguage.zh: '包装材料进出口标签法规拟修订',
    },
  ),
  const AlertBannerItem(
    level: AlertLevel.info,
    title: {
      AppLanguage.ko: '산둥성 신규 소싱 파트너 공장 3곳 등록',
      AppLanguage.en: '3 new sourcing partner factories added in Shandong',
      AppLanguage.zh: '山东新增3家寻源合作工厂',
    },
  ),
];

final List<CategoryItem> mockCategories = [
  const CategoryItem(
    labelKey: 'cat_ingredient',
    icon: Icons.set_meal_rounded,
    color: Color(0xFF16A34A),
  ),
  const CategoryItem(
    labelKey: 'cat_packaging',
    icon: Icons.inventory_2_rounded,
    color: Color(0xFF2563EB),
  ),
  const CategoryItem(
    labelKey: 'cat_regulation',
    icon: Icons.gavel_rounded,
    color: Color(0xFFD97706),
  ),
  const CategoryItem(
    labelKey: 'cat_news',
    icon: Icons.article_rounded,
    color: Color(0xFF0891B2),
  ),
  const CategoryItem(
    labelKey: 'cat_ai',
    icon: Icons.auto_awesome_rounded,
    color: Color(0xFF7C3AED),
  ),
];
