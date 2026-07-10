import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'l10n/app_locale.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ChinaFoodSourcingApp());
}

class ChinaFoodSourcingApp extends StatelessWidget {
  const ChinaFoodSourcingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        // 다른 전역 상태(예: AuthProvider, CartProvider 등)도 이 리스트에 추가한다.
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Pretendard',
          colorSchemeSeed: const Color(0xFF2563EB),
          scaffoldBackgroundColor: const Color(0xFFF5F6F8),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
