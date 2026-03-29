import 'package:flutter/material.dart';
import 'textMove.dart';

class ExpandButton extends StatelessWidget {
  final VoidCallback onPressed;
  final ButtonStyle? style;
  final Widget child;
  const ExpandButton({
    Key? key,
    required this.child,
    required this.onPressed,
    this.style,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ElevatedButton(onPressed: onPressed, style: style, child: child),
    );
  }
}

class ExpandButton1 extends StatelessWidget {
  final VoidCallback onPressed;
  final ButtonStyle? style;
  final Widget child;

  const ExpandButton1({
    super.key,
    required this.onPressed,
    required this.child,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // 填滿格子寬度
      child: ElevatedButton(onPressed: onPressed, style: style, child: child),
    );
  }
}

class paddingExpandButton extends StatelessWidget {
  final VoidCallback onPressed;
  final ButtonStyle? style;
  final Widget child;
  const paddingExpandButton({
    Key? key,
    required this.child,
    required this.onPressed,
    this.style,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    /*return Expanded(
      child: Container(
        padding: const EdgeInsets.all(4), // 外框與按鈕之間的間距（可調整）
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.black, // 邊框顏色
            width: 1,
          ),
        ),
        child: ElevatedButton(onPressed: onPressed, style: style, child: child),
      ),
    );
  }*/
    return Container(
      padding: const EdgeInsets.all(4.2),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 0.2),
      ),
      child: ElevatedButton(onPressed: onPressed, style: style, child: child),
    );
  }
}

class coolText extends StatelessWidget {
  final String text;
  final double? fontSize; // 👈 字體大小
  final Color? color;
  const coolText({Key? key, required this.text, this.fontSize, this.color})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Text(
          text,
          style: TextStyle(
            fontSize: fontSize ?? 12,
            fontWeight: FontWeight.bold,
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 3
              ..color = Colors.black,
          ),
        ),
        // 內層白色文字
        Text(
          text,
          style: TextStyle(
            fontSize: fontSize ?? 12,
            fontWeight: FontWeight.bold,
            color: color ?? Colors.white,
          ),
        ),
      ],
    );
  }
}

class Gradient_Expand_Button extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget child;
  final Color? color1;
  final Color? color2;
  const Gradient_Expand_Button({
    Key? key,
    required this.child,
    required this.onPressed,
    this.color1,
    this.color2,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              color1 ?? Color(0xFFFFB1B1), // 上淺紅
              color2 ?? Color(0xFFFF5A42), // 下橘紅
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ExpandButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.zero, // 讓高度吃滿
            backgroundColor: Colors.transparent, // 讓背景透明以顯示漸層
            shadowColor: Colors.transparent, // 移除陰影，維持乾淨 UI
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

class ExpandLable extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final TextStyle? style;
  final TextOverflow? textOverflow;
  final int? maxLines;
  final int flex;
  const ExpandLable({
    Key? key,
    required this.text,
    required this.flex,
    this.backgroundColor,
    this.style,
    this.textOverflow,
    this.maxLines,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Label(
        text: text,
        backgroundColor: backgroundColor,
        style: style,
        textOverflow: textOverflow,
        maxLines: maxLines,
      ),
    );
  }
}

class Label extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final TextStyle? style;
  final TextOverflow? textOverflow;
  final int? maxLines;
  const Label({
    Key? key,
    required this.text,
    this.backgroundColor,
    this.style,
    this.textOverflow,
    this.maxLines,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      child: Text(
        text,
        overflow: textOverflow,
        maxLines: maxLines,
        textAlign: TextAlign.center,
        style: style,
      ),
    );
  }
}

class GradientExpandButton2 extends StatefulWidget {
  final VoidCallback onPressed;
  final Widget child;
  final Widget? hoverChild;
  final Color? color1;
  final Color? color2;
  final Color? hover_color1;
  final Color? hover_color2;
  final Border? border;
  final BorderRadius? borderRadius;

  const GradientExpandButton2({
    super.key,
    required this.child,
    this.hoverChild,
    required this.onPressed,
    this.color1,
    this.color2,
    this.hover_color1,
    this.hover_color2,
    this.border,
    this.borderRadius,
  });

  @override
  State<GradientExpandButton2> createState() => _GradientExpandButton2State();
}

class _GradientExpandButton2State extends State<GradientExpandButton2> {
  bool isHovered = false;
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: InkWell(
        onTap: widget.onPressed,
        borderRadius: widget.borderRadius ?? BorderRadius.circular(8),
        splashColor: Colors.white.withOpacity(0.25), // ✨水波紋可保留
        highlightColor: Colors.transparent, // ❗避免蓋掉漸層
        onTapDown: (_) => setState(() => isPressed = true),
        onTapUp: (_) => setState(() => isPressed = false),
        onTapCancel: () => setState(() => isPressed = false),

        child: AnimatedContainer(
          duration: Duration(milliseconds: 120),
          padding: const EdgeInsets.symmetric(vertical: 10),
          alignment: Alignment.center,

          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isPressed
                  ? [
                      // 👉 手指按壓
                      widget.hover_color1 ?? const Color(0xFFFFB1B1),
                      widget.hover_color2 ?? const Color(0xFFFF5A42),
                    ]
                  : isHovered
                  ? [
                      // 👉 Hover 橘色亮起
                      widget.hover_color1 ?? const Color(0xFFFFB1B1),
                      widget.hover_color2 ?? const Color(0xFFFF5A42),
                    ]
                  : [
                      widget.color1 ?? const Color(0xFFFFB1B1),
                      widget.color2 ?? const Color(0xFFFF5A42),
                    ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            border: widget.border,
            borderRadius: widget.borderRadius ?? BorderRadius.circular(8),
          ),

          child: /*FittedBox(
            fit: BoxFit.scaleDown,
            child: isPressed
                ? widget.hoverChild ?? widget.child
                : isHovered
                ? widget.hoverChild ?? widget.child
                : widget.child,
          ),*/ Center(
            child: isPressed
                ? widget.hoverChild ?? widget.child
                : isHovered
                ? widget.hoverChild ?? widget.child
                : widget.child,
          ),
          /*SizedBox(
                width: double.infinity, // ⭐ 關鍵
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.center,
                  child: isPressed || isHovered
                      ? widget.hoverChild ?? widget.child
                      : widget.child,
                ),
              ),*/
        ),
      ),
    );
  }
}
