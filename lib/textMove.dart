import 'package:flutter/material.dart';
import 'dart:async';
import 'UI.dart';

class BounceMove extends StatefulWidget {
  final double speed;
  final double height;
  final Widget content;
  const BounceMove({
    super.key,
    this.speed = 1.0,
    this.height = 60,
    required this.content,
  }) : assert(
         content is Text || content is coolText,
         'BounceMove 的 content 只能是 Text 或 coolText',
       );

  @override
  State<BounceMove> createState() => _BounceMoveState();
}

class _BounceMoveState extends State<BounceMove>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  double x = 0;
  double dir = 1;
  final GlobalKey _contentKey = GlobalKey();
  double contentW = 0;
  double boxW = 0;
  double boxH = 0;
  double safeMaxX = 0;
  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(days: 365))
      ..addListener(() {
        // 每一幀更新位置
        setState(() {
          x += dir * widget.speed;
          if (x >= safeMaxX) {
            x = safeMaxX;
            dir = -1;
          } else if (x <= 0) {
            x = 0;
            dir = 1;
          }
        });
      });

    // 第一次畫完後量一次寬度（最準）
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measureContentWidth();
      _c.repeat(); // 再開始跑
    });
  }

  // 如果文字/樣式之後可能變，也可以在這裡重量
  /* @override
  void didUpdateWidget(covariant BounceMove oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.content != widget.content) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _measureContentWidth(),
      );
    }
  }*/

  void _measureContentWidth() {
    final box = _contentKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null) return;

    final w = box.size.width;
    if (w != contentW) {
      setState(() => contentW = w);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: LayoutBuilder(
        builder: (context, cons) {
          boxW = cons.maxWidth.isFinite ? cons.maxWidth : 0.0;
          boxH = (cons.maxHeight.isFinite && cons.maxHeight > 0)
              ? cons.maxHeight
              : widget.height;
          final maxX = boxW - contentW;
          safeMaxX = maxX < 0 ? 0.0 : maxX;
          return ClipRect(
            // 避免跑出去
            child: Stack(
              children: [
                Positioned(
                  left: x,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: KeyedSubtree(
                      key: _contentKey,
                      child: widget.content,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
