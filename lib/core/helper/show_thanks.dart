import 'package:athar/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

void showThanks(BuildContext context) => showModalBottomSheet(
      context: context,
      backgroundColor: cream,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(26),
        child: Column(mainAxisSize: MainAxisSize.min, children: const [
          Icon(Icons.favorite, size: 42, color: gold),
          SizedBox(height: 14),
          Text('تقبّل الله دعاءك',
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold, color: forest)),
          SizedBox(height: 8),
          Text('رحم الله موتانا وموتاكم، وجعل دعاءك نورًا يصل إليه.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF718078))),
          SizedBox(height: 20),
        ]),
      ),
    );
