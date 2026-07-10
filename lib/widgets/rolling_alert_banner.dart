import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_locale.dart';
import '../models/home_models.dart';

/// 홈 화면 최상단에 배치되는 실시간 알림 롤링 배너.
/// PageView + Timer.periodic으로 자동 슬라이드되며, 좌우 스와이프로도 넘길 수 있다.
class RollingAlertBanner extends StatefulWidget {
  final List<AlertBannerItem> alerts;
  final Duration interval;

  const RollingAlertBanner({
    super.key,
    required this.alerts,
    this.interval = const Duration(seconds: 4),
  });

  @override
  State<RollingAlertBanner> createState() => _RollingAlertBannerState();
}

class _RollingAlertBannerState extends State<RollingAlertBanner> {
  late final PageController _controller;
  Timer? _timer;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
    if (widget.alerts.length > 1) {
      _timer = Timer.periodic(widget.interval, (_) => _advance());
    }
  }

  void _advance() {
    if (!mounted || !_controller.hasClients) return;
    final next = (_page + 1) % widget.alerts.length;
    _controller.animateToPage(
      next,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.alerts.isEmpty) return const SizedBox.shrink();
    final lang = context.watch<LocaleProvider>().language;

    return SizedBox(
      height: 52,
      child: PageView.builder(
        controller: _controller,
        itemCount: widget.alerts.length,
        onPageChanged: (i) => setState(() => _page = i),
        itemBuilder: (context, index) {
          final alert = widget.alerts[index];
          return _AlertBannerTile(
            text: alert.localized(lang),
            level: alert.level,
          );
        },
      ),
    );
  }
}

class _AlertBannerTile extends StatelessWidget {
  final String text;
  final AlertLevel level;

  const _AlertBannerTile({required this.text, required this.level});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: level.color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: level.color.withOpacity(0.35)),
      ),
      child: Row(
        children: [
          Icon(level.icon, color: level.color, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: level.color,
              ),
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: level.color, size: 18),
        ],
      ),
    );
  }
}
