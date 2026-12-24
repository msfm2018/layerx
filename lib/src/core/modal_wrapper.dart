import 'package:material_ui/material_ui.dart';

class ModalWrapper<T> extends StatefulWidget {
  final Widget child;
  final bool barrierDismissible;
  final ValueChanged<T?> onClose;

  const ModalWrapper({
    super.key,
    required this.child,
    required this.onClose,
    this.barrierDismissible = true,
  });

  static ModalWrapperState<T>? of<T>(BuildContext context) {
    return context.findAncestorStateOfType<ModalWrapperState<T>>();
  }

  @override
  State<ModalWrapper<T>> createState() => ModalWrapperState<T>();
}

class ModalWrapperState<T> extends State<ModalWrapper<T>>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _dismissing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    )..forward();
  }

  void dismiss(T? result) async {
    if (_dismissing) return;
    _dismissing = true;
    await _controller.reverse();
    if (mounted) widget.onClose(result);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // ModalBarrier blocks pointer events from reaching the page beneath
        // the modal, even when outside-tap dismissal is disabled.
        AnimatedBuilder(
          animation: _controller,
          builder: (_, __) => ModalBarrier(
            color: Color.fromRGBO(0, 0, 0, 0.4 * _controller.value),
            dismissible: widget.barrierDismissible,
            onDismiss: widget.barrierDismissible ? () => dismiss(null) : null,
          ),
        ),
        // 内容
        Center(
          child: ScaleTransition(
            scale: CurvedAnimation(
              parent: _controller,
              curve: Curves.easeOutBack,
            ),
            child: FadeTransition(
              opacity: _controller,
              child: widget.child,
            ),
          ),
        ),
      ],
    );
  }
}
