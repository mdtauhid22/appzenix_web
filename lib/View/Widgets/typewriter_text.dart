// widgets/typewriter_text.dart
import 'package:flutter/material.dart';

class TypewriterText extends StatefulWidget {
  final String text;
  final Duration duration;
  final TextStyle style;

  const TypewriterText({
    super.key,
    required this.text,
    this.duration = const Duration(milliseconds: 100),
    required this.style,
  });

  @override
  State<TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText> {
  String _displayText = '';
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  void _startTyping() {
    Future.doWhile(() async {
      await Future.delayed(widget.duration);
      if (_currentIndex <= widget.text.length && mounted) {
        setState(() {
          _displayText = widget.text.substring(0, _currentIndex);
          _currentIndex++;
        });
        return true;
      }
      return false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _displayText,
      style: widget.style,
    );
  }
}