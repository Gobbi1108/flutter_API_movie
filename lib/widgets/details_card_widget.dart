import 'package:flutter/material.dart';

class DetailsCardWidget extends StatelessWidget {
  final String detail1;
  final String detail2;
  const DetailsCardWidget({
    super.key,
    required this.detail1,
    required this.detail2,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Row(
          children: [
            Text(
              detail1,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            Text(
              detail2,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
