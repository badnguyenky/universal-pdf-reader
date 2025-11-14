// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class LinearLoading extends StatefulWidget {
  const LinearLoading({
    super.key,
    this.width,
    this.height,
    required this.color,
    required this.bgColor,
    required this.duration,
    required this.onFinish,
  });

  final double? width;
  final double? height;
  final Color color;
  final Color bgColor;
  final int duration; // seconds
  final Future Function() onFinish;

  @override
  State<LinearLoading> createState() => _LinearLoadingState();
}

class _LinearLoadingState extends State<LinearLoading> {
  @override
  void initState() {
    super.initState();

    // Automatically trigger onFinish after duration
    Future.delayed(Duration(seconds: widget.duration), () async {
      if (mounted) {
        await widget.onFinish();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final loadingBar = LinearProgressIndicator(
      value: null, // Always looping animation
      backgroundColor: widget.bgColor,
      valueColor: AlwaysStoppedAnimation<Color>(widget.color),
      minHeight: widget.height ?? 4.0,
    );

    if (widget.width != null) {
      return SizedBox(width: widget.width, child: loadingBar);
    }

    return loadingBar;
  }
}
