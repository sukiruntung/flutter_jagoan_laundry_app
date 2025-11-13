import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_jagoan_laundry_app/presentation/setting/model/setting_item_data.dart';
import 'package:flutter_jagoan_laundry_app/presentation/setting/widgets/circle_icon.dart';

class SettingCard extends StatelessWidget {
  const SettingCard({super.key, required this.item});
  final SettingsItemData item;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: item.onTap,
      borderRadius: BorderRadius.circular(24),
      child: Ink(
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? cs.surface
              : Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            // soft glow di sekeliling card
            BoxShadow(
              color: cs.primary.withOpacity(0.08),
              blurRadius: 24,
              spreadRadius: 4,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(flex: 3, child: CircleIcon(icon: item.icon)),
              const SizedBox(height: 12),
              Flexible(
                flex: 1,
                child: Text(
                  item.title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.2,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Flexible(
                flex: 1,
                child: Text(
                  item.subtitle,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black.withOpacity(0.6),
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
