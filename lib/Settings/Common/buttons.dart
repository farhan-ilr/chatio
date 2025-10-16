import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CommonButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final Color bg;
  final BorderRadius? borderRadius;
  final double? width;
  final double height;

  const CommonButton({Key? key, required this.onPressed, required this.child, required this.bg, this.borderRadius, this.width, this.height = 60.0}) : super(key: key);

  @override
  State<CommonButton> createState() => _CommonButtonState();
}

class _CommonButtonState extends State<CommonButton> {
  @override
  Widget build(BuildContext context) {
    final borderRadius = this.widget.borderRadius ?? BorderRadius.circular(0);
    return Stack(
      children: [
        Container(decoration: BoxDecoration(color: widget.bg, borderRadius: borderRadius), width: widget.width, height: widget.height, alignment: Alignment.center, child: widget.child),
        Positioned.fill(child: Material(color: Colors.transparent, child: InkWell(borderRadius: borderRadius, onTap: widget.onPressed))),
      ],
    );
  }
}
