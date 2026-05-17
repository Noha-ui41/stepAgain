import 'package:flutter/material.dart';

class PriceSummaryWidget extends StatelessWidget {
  const PriceSummaryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: const [

          _Row("Product Price", "4,500 SAR"),
          _Row("Shipping & Installation", "Free"),
          _Row("VAT (15%)", "675 SAR"),

          SizedBox(height: 10),

          _Row("Grand Total", "5,175 SAR", bold: true),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String title;
  final String value;
  final bool bold;

  const _Row(this.title, this.value, {this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              color: bold ? Color(0xFF6BAA75) : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}