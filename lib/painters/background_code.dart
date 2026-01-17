import 'package:flutter/material.dart';

class BackgroundCodePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final lines = [
      'import \'package:flutter/material.dart\';',
      'class MyApp extends StatelessWidget {',
      '  Widget build(BuildContext context) {',
      '    return MaterialApp(',
      '      home: Scaffold(',
      '        body: Column(',
      '          children:['
      '            for (int i = 0; i < lines.length; i++) {',
      '            final textSpan = TextSpan(,'
      '            text: lines[i],',
      '            style: TextStyle(',
      '            color: const Color(0xFF2a4a6a).withValues(alpha: 0.4),',
      '            fontSize: 13,',
      '            fontFamily: monospace,',
      '            height: 1.8,',
      '              ),'
      '            );'
      '          ],',
      '        ),',
      '      ),',
      '    );',
      '  }',
      '}',
    ];

    for (int i = 0; i < lines.length; i++) {
      final textSpan = TextSpan(
        text: lines[i],
        style: TextStyle(color: const Color(0xFF2a4a6a).withValues(alpha: 0.3), fontSize: 13, height: 1.8),
      );

      final textPainter = TextPainter(text: textSpan, textDirection: .ltr);
      textPainter.layout();
      textPainter.paint(canvas, Offset(40, 60 + i * 50.0));
      if (i % 2 == 0) {
        textPainter.paint(canvas, Offset(size.width - textPainter.width - 40, 100 + i * 45.0));
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
