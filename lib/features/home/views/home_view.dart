import 'package:flutter/material.dart';

import '../../../core/theme/app_dimens.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../shared/widgets/section_header.dart';
import '../models/home_data.dart';
import '../widgets/home_bottom_nav.dart';
import '../widgets/home_header.dart';
import '../widgets/invite_banner.dart';
import '../widgets/transaction_tile.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  bool isBalanceVisible = true;
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            HomeHeader(
              summary: HomeData.summary,
              balanceText: isBalanceVisible
                  ? CurrencyFormatter.format(HomeData.summary.balance)
                  : '••••••',
              isBalanceVisible: isBalanceVisible,
              onToggleBalance: () {
                setState(() {
                  isBalanceVisible = !isBalanceVisible;
                });
              },
              actions: HomeData.quickActions,
              onAction: (action) {},
              onNotifications: () {},
            ),
            Padding(
              padding: const EdgeInsets.all(AppDimens.screenPadding),
              child: Column(
                children: [
                  InviteBanner(onTap: () {}),
                  const SizedBox(height: 24),
                  SectionHeader(
                    title: 'Transactions',
                    actionLabel: 'See All',
                    onAction: () {},
                  ),
                  const SizedBox(height: 16),
                  for (final transaction in HomeData.transactions)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: TransactionTile(transaction: transaction),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomNav(
        items: HomeData.navItems,
        selectedIndex: selectedTab,
        onSelected: (index) {
          setState(() {
            selectedTab = index;
          });
        },
        onScan: () {},
      ),
    );
  }
}
