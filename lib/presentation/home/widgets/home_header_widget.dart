import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/assets/assets.gen.dart';
import 'package:flutter_jagoan_laundry_app/core/components/spaces.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_state.dart';

class HomeHeaderWidget extends StatelessWidget {
  const HomeHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: BlocBuilder<OutletBloc, OutletState>(
        builder: (context, state) {
          final activeOutlet = state.maybeWhen(
            listSuccess: (_, active, __, ___) => active,
            orElse: () => null,
          );

          final outletName = activeOutlet?.name ?? 'Outlet belum dipilih';
          final outletAddress = activeOutlet?.address ??
              'Silakan pilih outlet melalui halaman Manajemen Outlet';
          final addressColor =
              activeOutlet == null ? Colors.redAccent : AppColors.grey;

          return Row(
            children: [
              Image.asset(Assets.images.jagoanlaundry3.path, width: 50),
              SpaceWidth(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      outletName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textBlack,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    Text(
                      outletAddress,
                      style: TextStyle(
                        fontSize: 12,
                        color: addressColor,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.notifications_outlined,
                  size: 24,
                  color: Colors.black,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
