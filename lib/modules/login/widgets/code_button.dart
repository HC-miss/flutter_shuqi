import 'package:flutter/material.dart';

class CodeButton extends StatefulWidget {
  final Future<void> Function() onPressed;
  final int coldDownSeconds;
  final String title;
  final String resendTitle;

  const CodeButton({
    super.key,
    required this.onPressed,
    required this.coldDownSeconds,
    this.title = '获取验证码',
    this.resendTitle = '重新发送',
  });

  @override
  State<CodeButton> createState() => _CodeButtonState();
}

class _CodeButtonState extends State<CodeButton> {
  bool isLoading = false;

  Future onPressed() async {
    if (isLoading) {
      return;
    }

    setState(() {
      isLoading = true;
    });
    try {
      await widget.onPressed();
    } catch (e) {
      rethrow;
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.coldDownSeconds > 0) {
      return SizedBox(
        child: Center(
          child: Text(
            '${widget.resendTitle}(${widget.coldDownSeconds})',
            style: TextStyle(color: Theme.of(context).dividerColor),
          ),
        ),
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(elevation: 0),
      child: isLoading
          ? const CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 2,
              constraints: BoxConstraints(minWidth: 16, minHeight: 16),
            )
          : Text(widget.title),
    );
  }
}
