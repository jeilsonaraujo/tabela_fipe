import 'package:flutter/material.dart';

class MarcaRow extends StatelessWidget {
  final String marca;
  const MarcaRow({super.key, required this.marca});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Container(
        height: 62,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: const Color(0xFF4E61F6)),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(children: [
          Text(marca, style: const TextStyle(fontSize: 24, color: Colors.white)),
          Spacer(),
          Icon(Icons.arrow_forward_ios, color: Colors.white),
        ]),
      ),
    );
  }
}
