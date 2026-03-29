import 'package:flutter/material.dart';
import 'dart:async';
import 'UI.dart';

Future<int?> showQuantityDialog(
  BuildContext context,
  String MenuItemName,
) async {
  int quantity = 1;

  return await showDialog<int>(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: SizedBox(
          width: 250,
          child: StatefulBuilder(
            builder: (context, setState) {
              return Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      MenuItemName,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Center(
                          child: Text(
                            '數量',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        SizedBox(width: 100),
                        _circleBtn(
                          icon: Icons.remove,
                          onTap: quantity > 1
                              ? () => setState(() => quantity--)
                              : null,
                          color: Colors.orange,
                        ),

                        SizedBox(
                          width: 30,
                          child: Center(
                            child: Text(
                              '$quantity',
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ),

                        _circleBtn(
                          icon: Icons.add,
                          onTap: () => setState(() => quantity++),
                          color: Colors.orange,
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      height: 36,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context, quantity); // ⭐ 回傳
                        },
                        child: const Text('確定'),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      );
    },
  );
}

Widget _circleBtn({
  required IconData icon,
  VoidCallback? onTap,
  Color color = Colors.grey,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(20),
    child: Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: onTap == null ? Colors.grey.shade300 : color.withOpacity(0.2),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 18, color: onTap == null ? Colors.grey : color),
    ),
  );
}
