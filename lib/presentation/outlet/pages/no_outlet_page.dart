import 'package:flutter/material.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/components/buttons.dart';
import 'package:flutter_jagoan_laundry_app/core/extensions/build_context_ext.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/pages/outlet_page.dart';

class NoOutletPage extends StatelessWidget {
  const NoOutletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Illustration
                        Container(
                          width: 200,
                          height: 200,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Icon(
                            Icons.store_outlined,
                            size: 80,
                            color: Colors.grey.shade400,
                          ),
                        ),
                        const SizedBox(height: 40),

                        // Title
                        const Text(
                          'Belum Ada Outlet',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),

                        // Description
                        Text(
                          'Anda belum memiliki outlet laundry yang terdaftar. Silakan tambahkan outlet pertama Anda untuk memulai bisnis laundry.',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade600,
                            height: 1.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 40),

                        // Manage Outlet Button
                        SizedBox(
                          width: context.deviceWidth,
                          height: 48,
                          child: Button.filled(
                            label: 'Tambah Outlet',
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const OutletPage(
                                    showAddOutletImmediately: true,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Skip Button (temporary for testing)
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacementNamed(context, '/home');
                          },
                          child: const Text(
                            'Lewati untuk sekarang',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
