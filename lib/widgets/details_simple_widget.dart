import 'package:flutter/material.dart';

class DetailsSimpleWidget extends StatelessWidget{
  final String detail1;
  final String detail2;
  const DetailsSimpleWidget({super.key, required this.detail1, required this.detail2});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(detail1, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(
            detail2,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}