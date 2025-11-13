import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/assets/assets.gen.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/pages/home_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/order/pages/order_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/report/pages/report_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/setting/pages/setting_page.dart';
import '../model/navigation_item_data.dart';
import '../widgets/custom_bottom_navigation_bar.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  late final List<NavigationItemData> _navigationItems;

  @override
  void initState() {
    super.initState();
    _navigationItems = [
      NavigationItemData(
        iconPath: Assets.icons.home.path,
        label: 'Home',
        page: const HomePage(),
      ),
      NavigationItemData(
        iconPath: Assets.icons.document.path,
        label: 'Order',
        page: const OrderPage(),
      ),
      NavigationItemData(
        iconPath: Assets.icons.document2.path,
        label: 'Report',
        page: const ReportPage(),
      ),
      NavigationItemData(
        iconPath: Assets.icons.settings.path,
        label: 'Setting',
        page: const SettingPage(),
      ),
    ];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final outletBloc = context.read<OutletBloc>();
      outletBloc.add(const OutletEvent.loadCached());
      outletBloc.add(const OutletEvent.fetchOutlets(showLoading: false));
    });
  }

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _navigationItems[_selectedIndex].page,
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _selectedIndex,
        items: _navigationItems,
        onTap: _onTabTapped,
      ),
    );
  }
}
