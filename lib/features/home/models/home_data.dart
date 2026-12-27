import '../../../core/constants/app_assets.dart';
import 'nav_item.dart';
import 'quick_action.dart';
import 'transaction_model.dart';
import 'wallet_summary.dart';

abstract final class HomeData {
  static const summary = WalletSummary(
    userName: 'Jennifer Lopez',
    greeting: 'Good Morning!',
    balance: 12765,
    hasNotifications: true,
  );

  static const quickActions = [
    QuickAction(label: 'Top Up', icon: AppIcons.plus),
    QuickAction(label: 'Transfer', icon: AppIcons.arrowUp),
    QuickAction(label: 'Receive', icon: AppIcons.arrowDown),
  ];

  static const transactions = [
    TransactionModel(
      title: 'Figma',
      date: 'Today, 12:30 PM',
      amount: -250,
      category: 'Subscriptions',
      type: TransactionType.subscription,
    ),
    TransactionModel(
      title: 'Sent to Modric',
      date: 'May 12, 07:45 AM',
      amount: -890,
      category: 'Money Out',
      type: TransactionType.transferOut,
    ),
  ];

  static const navItems = [
    NavItem(label: 'Home', icon: AppIcons.home),
    NavItem(label: 'Insights', icon: AppIcons.insights),
    NavItem(label: 'My Cards', icon: AppIcons.card),
    NavItem(label: 'Profile', icon: AppIcons.user),
  ];
}
