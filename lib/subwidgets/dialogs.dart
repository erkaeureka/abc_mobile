import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

enum MessageType { success, error, info, warning }

Future<bool> showConfirmationDialog(
  BuildContext context,
  String title,
  String content,
) {
  return showDialog<bool>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: <Widget>[
          TextButton(
            child: Text('Yes'),
            onPressed: () {
              Navigator.of(context).pop(true); // Return false
            },
          ),
          ElevatedButton(
            child: Text('No'),
            onPressed: () {
              Navigator.of(context).pop(false); // Return true
            },
          ),
        ],
      );
    },
  ).then((value) => value ?? false);
}

class _TypeStyle {
  final IconData icon;
  final Color color;
  const _TypeStyle(this.icon, this.color);
}

const _typeStyles = {
  MessageType.success: _TypeStyle(Icons.check_circle_rounded, Colors.green),
  MessageType.error: _TypeStyle(Icons.error_rounded, Colors.red),
  MessageType.info: _TypeStyle(Icons.info_rounded, Colors.blue),
  MessageType.warning: _TypeStyle(Icons.warning, Colors.orange),
};

class GradientBackground extends StatelessWidget {
  final List<Color> colors;
  final Alignment begin;
  final Alignment end;
  final Widget? child;
  final double borderRadius;

  const GradientBackground({
    super.key,
    required this.colors,
    this.begin = Alignment.topLeft,
    this.end = Alignment.bottomRight,
    this.child,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: begin, end: end, colors: colors),
      ),
      child: child,
    );
  }
}

class AnimatedGradientBackground extends StatefulWidget {
  final List<Color> colors;
  final Widget? child;
  final double borderRadius;
  final double opacity; // 0..1 for overall fade
  final Duration duration; // full cycle speed
  final bool showGlow;

  const AnimatedGradientBackground({
    super.key,
    required this.colors,
    this.child,
    this.borderRadius = 16,
    this.opacity = .9,
    this.duration = const Duration(seconds: 14),
    this.showGlow = true,
  });

  @override
  State<AnimatedGradientBackground> createState() =>
      _AnimatedGradientBackgroundState();
}

class _AnimatedGradientBackgroundState extends State<AnimatedGradientBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final child = widget.child;

    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final t = _c.value; // 0..1
        final angle = t * 2 * math.pi; // rotate gradient
        // drift the middle stop a bit for a living feel
        // final stops = [
        //   0.0,
        //   (0.35 + 0.15 * math.sin(angle)).clamp(0.2, 0.8),
        //   1.0,
        // ];
        final stops = [0.0, 0.3, 0.6, 1.0];

        return Opacity(
          opacity: widget.opacity,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              boxShadow: widget.showGlow
                  ? [
                      // soft ambient glow
                      BoxShadow(
                        color: widget.colors.first.withOpacity(.25),
                        blurRadius: 30,
                        spreadRadius: 2,
                        offset: const Offset(0, 10),
                      ),
                    ]
                  : null,
              gradient: LinearGradient(
                colors: widget.colors.map((c) => c.withOpacity(.85)).toList(),
                stops: stops.cast<double>(),
                transform: GradientRotation(angle),
                tileMode: TileMode.mirror,
              ),
            ),
            clipBehavior: Clip.antiAlias, // keep child inside the radius
            child: Stack(
              children: [
                if (child != null) RepaintBoundary(child: child),
                // subtle diagonal highlight “sheen”
                IgnorePointer(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(widget.borderRadius),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withOpacity(.08),
                          Colors.transparent,
                          Colors.black.withOpacity(.04),
                        ],
                        stops: const [0.0, 0.55, 1.0],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class AnimatedGradientBackground1 extends StatefulWidget {
  final Widget? child;
  const AnimatedGradientBackground1({super.key, this.child});

  @override
  State<AnimatedGradientBackground1> createState() =>
      _AnimatedGradientBackground1State();
}

class _AnimatedGradientBackground1State
    extends State<AnimatedGradientBackground1>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true); // Loop forward & backward
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment(-1 + _controller.value, -1),
                end: Alignment(1 - _controller.value, 1),
                colors: [
                  Color.lerp(Colors.orange, Colors.pink, _controller.value)!,
                  Color.lerp(Colors.pink, Colors.blue, _controller.value)!,
                  Color.lerp(Colors.blue, Colors.cyan, _controller.value)!,
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
            child: widget.child,
          );
        },
      ),
    );
  }
}

Future<bool> showMessageDialog(
  BuildContext context, {
  required String title,
  required String content,
  MessageType type = MessageType.info,
  String confirmText = 'OK',
  String? cancelText, // set to show a Cancel button
  Function()? onConfirm,
  bool barrierDismissible = true, // like a modal by default
}) {
  final style = _typeStyles[type]!;

  return showDialog<bool>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (BuildContext ctx) {
      final theme = Theme.of(ctx);
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        contentPadding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
        titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        title: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 600),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: style.color.withOpacity(0.12),
                child: Icon(style.icon, color: style.color, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(title, style: theme.textTheme.titleLarge)),
            ],
          ),
        ),
        content: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 600),
          child: Text(content, style: theme.textTheme.bodyMedium),
        ),
        actions: <Widget>[
          if (cancelText != null)
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(cancelText),
            ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop(true);
              if (onConfirm != null) {
                onConfirm();
              }
            },
            child: Text(confirmText),
          ),
        ],
      );
    },
  ).then((value) => value ?? false);
}

class ToastNotification {
  static void show(
    BuildContext context, {
    required String message,
    MessageType type = MessageType.info,
    Color backgroundColor = Colors.white,
    Duration duration = const Duration(seconds: 3),
  }) {
    final overlay = Overlay.of(context);
    final style = _typeStyles[type]!;
    // final theme = Theme.of(context);

    late OverlayEntry entry;
    final animationController = AnimationController(
      vsync: Navigator.of(context), // uses Navigator’s ticker
      duration: const Duration(milliseconds: 300),
    );

    final curvedAnimation = CurvedAnimation(
      parent: animationController,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn,
    );

    entry = OverlayEntry(
      builder: (context) {
        return Positioned(
          top: 50,
          right: 16,
          child: Material(
            color: Colors.transparent,
            child: FadeTransition(
              opacity: curvedAnimation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0.3, 0), // slide in from right
                  end: Offset.zero,
                ).animate(curvedAnimation),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 8,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: style.color.withOpacity(0.12),
                        child: Icon(style.icon, color: style.color, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Text(message),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );

    overlay.insert(entry);

    // Animate in
    animationController.forward();

    // Wait and animate out
    Future.delayed(duration, () async {
      await animationController.reverse();
      entry.remove();
      animationController.dispose();
    });
  }
}
