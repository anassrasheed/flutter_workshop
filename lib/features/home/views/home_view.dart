import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_workshop/core/contstants/app_assets.dart';
import 'package:flutter_workshop/core/theme/app_colors.dart';
import 'package:flutter_workshop/core/utils/currency_formater.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final String userName = 'Anas Rasheed';
  final String greeting = 'Good Morning!';
  final double balance = 12345.345;
  final bool hasNotification = true;
  bool _isBalanceVisible = true;
  final quickActions = [
    (label: 'Top Up', icon: AppIcons.plus),
    (label: 'Transfer', icon: AppIcons.arrowUp),
    (label: 'Receive', icon: AppIcons.arrowDown),
  ];
  final navItems = [
    (label: 'Home', icon: AppIcons.home),
    (label: 'Insights', icon: AppIcons.insights),
    (label: 'My Cards', icon: AppIcons.myCards),
    (label: 'Profile', icon: AppIcons.user),
  ];

  final transactions = [
    (
      title: 'Figma',
      date: 'Today, 12:30 PM',
      amount: -250.0,
      icon: AppIcons.figma,
      category: 'Subscription',
      background: AppColors.primarySoft,
    ),
    (
      title: 'Sent to Moderic',
      date: 'May 12, 07:45 AM',
      amount: -890.0,
      icon: AppIcons.arrowUp,
      category: 'Money In',
      background: AppColors.dangerSoft,
    ),
    (
      title: 'Figma',
      date: 'Today, 12:30 PM',
      amount: -250.0,
      icon: AppIcons.figma,
      category: 'Subscription',
      background: AppColors.primarySoft,
    ),
    (
      title: 'Sent to Moderic',
      date: 'May 12, 07:45 AM',
      amount: -890.0,
      icon: AppIcons.arrowUp,
      category: 'Money In',
      background: AppColors.dangerSoft,
    ),
  ];
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildHeader(),
            Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                children: [
                  _buildInviteBanner(),
                  SizedBox(height: 24),
                  _buildTransactionHeader(),
                  SizedBox(height: 16),
                  for (var index = 0; index < transactions.length; index++)
                    Padding(
                      padding: EdgeInsets.only(bottom: 12),
                      child: _buildTransactionItem(index),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildHeader() {
    final topInset = MediaQuery.of(context).padding.top;

    return Container(
      color: AppColors.primary,
      padding: EdgeInsets.fromLTRB(24, topInset + 10, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      greeting,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.onPrimaryMuted,
                        fontWeight: FontWeight.w500,
                        height: 20 / 13,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      userName,
                      style: TextStyle(
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        height: 22 / 15,
                      ),
                    ),
                  ],
                ),
              ),
              _buildNotificationButton(),
              InkWell(
                child: Icon(Icons.login),
                onTap: () {
                  Navigator.of(context).maybePop();
                },
              ),
            ],
          ),
          SizedBox(height: 24),
          InkWell(
            onTap: () {
              setState(() {
                _isBalanceVisible = !_isBalanceVisible;
              });
            },
            child: Row(
              children: [
                Text(
                  'Total Balance',
                  style: TextStyle(
                    color: AppColors.onPrimaryMuted,
                    fontWeight: FontWeight.w400,
                    fontSize: 13,
                    height: 20 / 13,
                  ),
                ),
                SizedBox(width: 8),
                SvgPicture.asset(
                  _isBalanceVisible ? AppIcons.eye : AppIcons.eyeOff,
                  width: 16,
                  height: 16,
                  colorFilter: ColorFilter.mode(
                    AppColors.onPrimaryMuted,
                    BlendMode.srcIn,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft, // regex
            child: Text(
              _isBalanceVisible
                  ? CurrencyFormatter.format(balance, showSign: false)
                  : '*******',
              style: TextStyle(
                fontSize: 40,
                color: AppColors.white,
                fontWeight: FontWeight.w700,
                height: 48 / 40,
              ),
            ),
          ),
          SizedBox(height: 20),
          _buildQuickActions(),
        ],
      ),
    );
  }

  Widget _buildNotificationButton() {
    return Semantics(
      button: true,
      label: 'Notifications',
      child: Material(
        color: Colors.transparent,
        shape: CircleBorder(side: BorderSide(color: AppColors.onPrimaryBorder)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {},
          child: SizedBox.square(
            dimension: 40,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SvgPicture.asset(
                  'assets/icons/bell.svg',
                  width: 20,
                  height: 20,
                  colorFilter: ColorFilter.mode(
                    AppColors.white,
                    BlendMode.srcIn,
                  ),
                ),
                if (hasNotification)
                  Positioned(
                    top: 11,
                    right: 11,
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.accent,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Material(
      color: AppColors.onPrimarySurface,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          for (var i = 0; i < quickActions.length; i++) ...[
            if (i > 0)
              Container(
                width: 1,
                height: 40,
                color: AppColors.onPrimaryDivider,
              ),
            Expanded(
              child: InkWell(
                onTap: () {},
                child: Padding(
                  padding: EdgeInsets.fromLTRB(22, 16, 8, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: SvgPicture.asset(
                          quickActions[i].icon,
                          width: 13,
                          height: 13,
                          colorFilter: ColorFilter.mode(
                            AppColors.textPrimary,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      SizedBox(height: 14),
                      Text(
                        quickActions[i].label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          height: 18 / 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget? _buildBottomNavBar() {
    final middle = navItems.length ~/ 2;
    return Container(
      color: AppColors.white,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(10, 12, 10, 6),
          child: Row(
            children: [
              for (var index = 0; index < middle; index++) _buildNavItem(index),
              Expanded(
                child: Center(
                  heightFactor: 1,
                  child: Semantics(
                    button: true,
                    label: 'Scan',
                    child: Material(
                      color: AppColors.accent,
                      shape: CircleBorder(),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () {
                          // todo navigate
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: SvgPicture.asset(
                            AppIcons.scan,
                            height: 30,
                            width: 30,
                            colorFilter: ColorFilter.mode(
                              AppColors.textPrimary,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              for (var index = middle; index < navItems.length; index++)
                _buildNavItem(index),
            ],
          ),
        ),
      ),
    );
  }

  _buildNavItem(int index) {
    final item = navItems[index];
    final color = index == selectedTab
        ? AppColors.textPrimary
        : AppColors.textHint;
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              item.icon,
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              width: 25,
              height: 24,
            ),
            SizedBox(height: 6),
            Text(
              item.label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w500,
                fontSize: 12,
                height: 18 / 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInviteBanner() {
    return Material(
      color: AppColors.accent,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          //todo something
        },
        child: SizedBox(
          height: 120,
          width: double.infinity,
          child: Stack(
            children: [
              Positioned(
                top: 0,
                right: 0,
                child: Image.asset(
                  'assets/images/invite_arrow.png',
                  width: 111,
                  height: 120,
                  filterQuality: FilterQuality.high,
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20, 18, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Invite a friend and\nboth earn cashback',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 20,
                        height: 28 / 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Invite friends',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                            fontSize: 13,
                            height: 20 / 13,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(width: 6),
                        SvgPicture.asset(
                          AppIcons.arrowRight,
                          width: 14,
                          height: 14,
                          colorFilter: ColorFilter.mode(
                            AppColors.textPrimary,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _buildTransactionHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Transactions',
          style: TextStyle(
            fontSize: 18,
            height: 26 / 18,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        InkWell(
          onTap: () {
            //todo go to another screen
          },
          child: Text(
            'See All',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
              fontSize: 14,
              height: 20 / 13,
            ),
          ),
        ),
      ],
    );
  }

  Widget? _buildTransactionItem(int index) {
    final trans = transactions[index];
    final valueStyle = TextStyle(
      fontSize: 14,
      height: 20 / 13,
      fontWeight: FontWeight.w500,
      color: AppColors.textPrimary,
    );
    return Container(
      padding: EdgeInsets.fromLTRB(11, 11, 15, 11),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: trans.background,
            ),
            child: SvgPicture.asset(
              trans.icon,
              width: 20,
              height: 20,
              colorFilter: ColorFilter.mode(
                AppColors.textPrimary,
                BlendMode.srcIn,
              ),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trans.title,
                  style: valueStyle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 6),
                Text(
                  trans.date,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                    height: 18 / 12,
                    fontWeight: FontWeight.w400,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                CurrencyFormatter.format(trans.amount, showSign: true),
                style: valueStyle,
              ),
              SizedBox(height: 6),
              Text(
                trans.category,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                  height: 18 / 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
