import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sukira_ecom/constants/app_theme.dart';
import 'package:sukira_ecom/provider/cartprovider.dart';
import 'package:sukira_ecom/provider/wishlistprovider.dart';
import 'package:sukira_ecom/screens/landingpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
      ],
      child: Builder(
        builder: (context) {
          return MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(1.0)),
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Sukira',
              // Premium beauty design system — see constants/app_theme.dart
              // and constants/appcolors.dart / app_typography.dart etc. for
              // the underlying tokens. themeMode is pinned to light for now
              // since not every screen has been migrated to dark-safe
              // colors yet (Priority 5 in the phased plan); AppTheme.dark
              // is ready to enable once that pass is done.
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: ThemeMode.light,
              home: Landingpage(),
            ),
          );
        },
      ),
    );
  }
}

