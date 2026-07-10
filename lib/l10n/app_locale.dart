import 'package:flutter/foundation.dart';

/// 앱이 지원하는 언어 목록. 신규 언어 추가 시 이 enum과 [_dict]에만 추가하면 된다.
enum AppLanguage { ko, en, zh }

extension AppLanguageLabel on AppLanguage {
  String get flag {
    switch (this) {
      case AppLanguage.ko:
        return '🇰🇷';
      case AppLanguage.en:
        return '🇺🇸';
      case AppLanguage.zh:
        return '🇨🇳';
    }
  }

  String get displayName {
    switch (this) {
      case AppLanguage.ko:
        return '한국어';
      case AppLanguage.en:
        return 'English';
      case AppLanguage.zh:
        return '中文';
    }
  }
}

/// 전역 언어 상태를 관리하는 ChangeNotifier.
/// main.dart에서 ChangeNotifierProvider로 앱 최상단에 등록하고,
/// 화면에서는 context.watch<LocaleProvider>() 로 구독하면
/// setLanguage() 호출 시 구독 중인 위젯 트리 전체가 자동으로 리렌더링된다.
class LocaleProvider extends ChangeNotifier {
  AppLanguage _language = AppLanguage.ko;

  AppLanguage get language => _language;

  void setLanguage(AppLanguage lang) {
    if (_language == lang) return;
    _language = lang;
    notifyListeners();
  }

  /// 번역 키를 현재 언어 문자열로 변환하는 헬퍼.
  String t(String key) => AppTranslations.of(_language, key);
}

/// 간단한 key-value 다국어 사전.
/// 앱 규모가 커지면 flutter_localizations + intl_utils(.arb) 기반으로 교체 가능하나,
/// 구조(Provider 구독 -> notifyListeners -> 리렌더링)는 동일하게 유지된다.
class AppTranslations {
  static const Map<AppLanguage, Map<String, String>> _dict = {
    AppLanguage.ko: {
      'app_title': '차이나푸드 소싱',
      'nav_home': '홈',
      'nav_search': '검색',
      'nav_checklist': '체크리스트',
      'nav_mypage': '마이페이지',
      'section_alert': '실시간 알림',
      'section_category': '카테고리',
      'cat_ingredient': '식재소싱',
      'cat_packaging': '포장재소싱',
      'cat_regulation': '법규뉴스',
      'cat_news': '식품뉴스',
      'cat_ai': '중국AI',
      'placeholder_search': '검색 화면 (준비 중)',
      'placeholder_checklist': '체크리스트 화면 (준비 중)',
      'placeholder_mypage': '마이페이지 화면 (준비 중)',
      'moved_to': '이동:',
    },
    AppLanguage.en: {
      'app_title': 'China Food Sourcing',
      'nav_home': 'Home',
      'nav_search': 'Search',
      'nav_checklist': 'Checklist',
      'nav_mypage': 'My Page',
      'section_alert': 'Live Alerts',
      'section_category': 'Categories',
      'cat_ingredient': 'Ingredients',
      'cat_packaging': 'Packaging',
      'cat_regulation': 'Regulations',
      'cat_news': 'Food News',
      'cat_ai': 'China AI',
      'placeholder_search': 'Search screen (coming soon)',
      'placeholder_checklist': 'Checklist screen (coming soon)',
      'placeholder_mypage': 'My Page screen (coming soon)',
      'moved_to': 'Navigating to:',
    },
    AppLanguage.zh: {
      'app_title': '中国食品采购',
      'nav_home': '首页',
      'nav_search': '搜索',
      'nav_checklist': '清单',
      'nav_mypage': '我的',
      'section_alert': '实时提醒',
      'section_category': '分类',
      'cat_ingredient': '食材采购',
      'cat_packaging': '包装采购',
      'cat_regulation': '法规新闻',
      'cat_news': '食品新闻',
      'cat_ai': '中国AI',
      'placeholder_search': '搜索页面（即将推出）',
      'placeholder_checklist': '清单页面（即将推出）',
      'placeholder_mypage': '我的页面（即将推出）',
      'moved_to': '跳转至:',
    },
  };

  static String of(AppLanguage lang, String key) {
    return _dict[lang]?[key] ?? _dict[AppLanguage.ko]![key] ?? key;
  }
}
