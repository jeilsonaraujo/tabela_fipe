import 'package:flutter/material.dart';

class ItemRow extends StatelessWidget {
  final String marca;
  final Function onTap;
  const ItemRow({super.key, required this.marca, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: InkWell(
        onTap: () => onTap(),
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: const Color(0xFF4E61F6)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Flexible(child: Text(marca, style: const TextStyle(fontSize: 24, color: Colors.white))),
            Icon(Icons.arrow_forward_ios, color: Colors.white),
          ]),
        ),
      ),
    );
  }
}
