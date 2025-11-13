import 'package:flutter/material.dart';
import 'package:flutter_jagoan_laundry_app/core/components/buttons.dart';
import 'package:flutter_jagoan_laundry_app/core/components/spaces.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/extensions/build_context_ext.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/widgets/home_header_widget.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/widgets/revenue_widget.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/widgets/menu_grid_widget.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/pages/outlet_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white.withValues(alpha: 0.75),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            const HomeHeaderWidget(),
            // Revenue Card
            const RevenueWidget(),

            const SpaceHeight(32),

            // Menu Grid
            const MenuGridWidget(),

            const Spacer(),

            // Manajemen Outlet Button
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: context.deviceWidth,
                height: 48,
                child: Button.filled(
                  label: "Manajemen Outlet",
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OutletPage(),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
