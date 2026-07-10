import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/home_mock_data.dart';
import '../l10n/app_locale.dart';
import '../models/home_models.dart';
import '../widgets/category_grid_section.dart';
import '../widgets/rolling_alert_banner.dart';

/// 앱의 루트 셸(shell). 하단 네비게이션 바로 4개 탭을 전환하며,
/// 실제 홈 콘텐츠는 [_HomeTabBody]가 담당한다.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleProvider>();

    final tabBodies = [
      const _HomeTabBody(),
      _PlaceholderTab(textKey: 'placeholder_search'),
      _PlaceholderTab(textKey: 'placeholder_checklist'),
      _PlaceholderTab(textKey: 'placeholder_mypage'),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF111827),
        title: Text(
          locale.t('app_title'),
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
        actions: [_LanguageSwitcher(locale: locale)],
      ),
      body: IndexedStack(index: _tabIndex, children: tabBodies),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) => setState(() => _tabIndex = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: locale.t('nav_home'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.search_outlined),
            selectedIcon: const Icon(Icons.search_rounded),
            label: locale.t('nav_search'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.checklist_outlined),
            selectedIcon: const Icon(Icons.checklist_rounded),
            label: locale.t('nav_checklist'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline_rounded),
            selectedIcon: const Icon(Icons.person_rounded),
            label: locale.t('nav_mypage'),
          ),
        ],
      ),
    );
  }
}

/// 언어 전환 버튼. 선택 즉시 LocaleProvider.setLanguage() -> notifyListeners()
/// 가 호출되어 위 AppBar, 배너, 카테고리 라벨, 하단 네비 라벨까지 전부 즉시 갱신된다.
class _LanguageSwitcher extends StatelessWidget {
  final LocaleProvider locale;

  const _LanguageSwitcher({required this.locale});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<AppLanguage>(
      initialValue: locale.language,
      onSelected: (lang) => locale.setLanguage(lang),
      itemBuilder: (context) => AppLanguage.values
          .map(
            (lang) => PopupMenuItem(
              value: lang,
              child: Text('${lang.flag}  ${lang.displayName}'),
            ),
          )
          .toList(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          child: Text(locale.language.flag, style: const TextStyle(fontSize: 20)),
        ),
      ),
    );
  }
}

class _HomeTabBody extends StatelessWidget {
  const _HomeTabBody();

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleProvider>();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        children: [
          RollingAlertBanner(alerts: mockAlerts),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              locale.t('section_category'),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111827),
              ),
            ),
          ),
          const SizedBox(height: 12),
          CategoryGridSection(
            categories: mockCategories,
            onTapCategory: (category) {
              final label = locale.t(category.labelKey);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${locale.t('moved_to')} $label')),
              );
              // TODO: 실제 상세 화면으로 Navigator.pushNamed(context, '/${category.labelKey}') 연결
            },
          ),
        ],
      ),
    );
  }
}

class _PlaceholderTab extends StatelessWidget {
  final String textKey;

  const _PlaceholderTab({required this.textKey});

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleProvider>();
    return Center(
      child: Text(
        locale.t(textKey),
        style: const TextStyle(color: Color(0xFF6B7280), fontSize: 14),
      ),
    );
  }
}
