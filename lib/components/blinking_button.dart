import 'package:flutter/material.dart';

class BlinkingButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onPressed;
  const BlinkingButton({super.key, required this.child, required this.onPressed});

  @override
  State<BlinkingButton> createState() => _BlinkingButtonState();
}

class _BlinkingButtonState extends State<BlinkingButton> {
  Color _buttonColor = Colors.transparent;

  void _blink() {
    setState(() => _buttonColor = Colors.amber.withOpacity(0.5));
    Future.delayed(const Duration(milliseconds: 150), () {
      if (mounted) setState(() => _buttonColor = Colors.transparent);
    });
    widget.onPressed();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _buttonColor,
      child: IconButton(onPressed: _blink, icon: widget.child),
    );
  }
}