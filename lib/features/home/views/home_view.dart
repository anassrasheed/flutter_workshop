import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/app_feedback.dart';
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
  bool _isBalanceVisible = true;
  int _selectedTab = 0;

  void _comingSoon(String feature) {
    AppFeedback.show(context, '$feature is coming soon');
  }

  @override
  Widget build(BuildContext context) {
    final isHome = _selectedTab == 0;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isHome ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: isHome
            ? _buildDashboard()
            : Center(
                child: Text(
                  '${HomeData.navItems[_selectedTab].label} is coming soon',
                  style: AppTextStyles.body,
                ),
              ),
        bottomNavigationBar: HomeBottomNav(
          items: HomeData.navItems,
          selectedIndex: _selectedTab,
          onSelected: (index) => setState(() => _selectedTab = index),
          onScan: () => _comingSoon('Scan'),
        ),
      ),
    );
  }

  Widget _buildDashboard() {
    final summary = HomeData.summary;

    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: Column(
        children: [
          HomeHeader(
            summary: summary,
            balanceText: _isBalanceVisible
                ? CurrencyFormatter.format(summary.balance)
                : '••••••',
            isBalanceVisible: _isBalanceVisible,
            onToggleBalance: () {
              setState(() => _isBalanceVisible = !_isBalanceVisible);
            },
            actions: HomeData.quickActions,
            onAction: (action) => _comingSoon(action.label),
            onNotifications: () => _comingSoon('Notifications'),
          ),
          Padding(
            padding: const EdgeInsets.all(AppDimens.screenPadding),
            child: Column(
              children: [
                InviteBanner(onTap: () => _comingSoon('Invite')),
                const SizedBox(height: 24),
                SectionHeader(
                  title: 'Transactions',
                  actionLabel: 'See All',
                  onAction: () => _comingSoon('Transactions'),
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
    );
  }
}
