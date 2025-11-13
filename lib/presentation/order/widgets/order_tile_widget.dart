import 'package:flutter/material.dart';
import '../model/order_model.dart';
import '../utils/order_utils.dart';

class OrderTileWidget extends StatelessWidget {
  const OrderTileWidget({super.key, required this.order, this.onTap});

  final OrderModel order;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar dalam lingkaran dengan ring hijau muda
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: scheme.primary.withValues(alpha: 0.12),
              ),
              child: CircleAvatar(
                radius: 26,
                backgroundColor: order.gender == Gender.male
                    ? Colors.green.shade100
                    : Colors.pink.shade100,
                child: Icon(
                  order.gender == Gender.male ? Icons.man : Icons.woman,
                  color: order.gender == Gender.male
                      ? Colors.green.shade700
                      : Colors.pink.shade700,
                  size: 32,
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Info utama
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.name,
                    style: text.titleMedium?.copyWith(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  _RowInfo(
                    icon: Icons.access_time_rounded,
                    text: 'Masuk: ${OrderUtils.formatDateTime(order.checkIn)}',
                  ),
                  const SizedBox(height: 2),
                  _RowInfo(
                    icon: Icons.schedule_rounded,
                    text:
                        'Estimasi: ${OrderUtils.formatDateTime(order.estDone)}',
                  ),
                ],
              ),
            ),
            // Kolom kanan: qty layanan & total
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${order.services} Layanan',
                  style: text.bodyMedium?.copyWith(color: Colors.black54),
                ),
                const SizedBox(height: 6),
                Text(
                  OrderUtils.formatCurrency(order.total),
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0D6E62),
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RowInfo extends StatelessWidget {
  const _RowInfo({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey.shade600),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade700),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
