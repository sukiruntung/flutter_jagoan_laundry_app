import 'package:flutter/material.dart';
import '../model/order_model.dart';

class StatusChipsWidget extends StatelessWidget {
  const StatusChipsWidget({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final OrderStatus selected;
  final ValueChanged<OrderStatus> onChanged;

  @override
  Widget build(BuildContext context) {
    final map = {
      OrderStatus.antrian: 'Antrian',
      OrderStatus.proses: 'Proses',
      OrderStatus.siap: 'Siap',
      OrderStatus.selesai: 'Selesai',
      OrderStatus.batal: 'Batal',
    };

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: Row(
        children: map.entries.map((e) {
          final bool isSel = selected == e.key;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ChoiceChip(
              label: Text(e.value),
              selected: isSel,
              onSelected: (_) => onChanged(e.key),
              labelStyle: TextStyle(
                color: isSel ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w600,
              ),
              shape: StadiumBorder(
                side: BorderSide(
                  color: isSel ? Colors.transparent : Colors.grey.shade300,
                ),
              ),
              selectedColor: const Color(0xFF0D6E62),
              backgroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          );
        }).toList(),
      ),
    );
  }
}
