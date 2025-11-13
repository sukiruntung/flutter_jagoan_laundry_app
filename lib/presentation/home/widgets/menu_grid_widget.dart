import 'package:flutter/material.dart';
import 'package:flutter_jagoan_laundry_app/core/assets/assets.gen.dart';
import 'package:flutter_jagoan_laundry_app/core/extensions/build_context_ext.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/pages/expense_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/pages/checkout_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/pages/search_page.dart';
import '../model/menu_item_data.dart';
import 'menu_item_card.dart';

class MenuGridWidget extends StatelessWidget {
  const MenuGridWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = <MenuItemData>[
      MenuItemData(
        iconPath: Assets.icons.documentAdd.path,
        title: 'Tambah\nTransaksi',
        onTap: () {
          context.push(CheckoutPage());
        },
      ),
      MenuItemData(
        iconPath: Assets.icons.vector.path,
        title: 'Cari\nTransaksi',
        onTap: () {
          // TODO: Implement search transaction
          context.push(SearchPage());
        },
      ),
      MenuItemData(
        iconPath: Assets.icons.vector2.path,
        title: 'Tambah\nPengeluaran',
        onTap: () {
          // TODO: Implement add expense
          context.push(ExpensePage());
        },
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          for (int i = 0; i < menuItems.length; i++) ...[
            MenuItemCard(item: menuItems[i]),
            if (i < menuItems.length - 1) const SizedBox(width: 12),
          ],
        ],
      ),
    );
  }
}
