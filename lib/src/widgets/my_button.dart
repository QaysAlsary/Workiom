import 'package:flutter/material.dart';
class MyButton extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed;
  final bool isActive;
  final bool isGoogle;
  final bool isLoading;
  final Widget? leading;
  final double height;

  const MyButton({
    Key? key,
    required this.title,
    this.onPressed,
    this.isActive = true,
    this.isGoogle = false,
    this.isLoading = false,
    this.leading,
    this.height = 50,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const activeColor = Color(0xFF246BFF);
    final disabledColor = Colors.grey.shade300;

    final enabled = !isLoading && (isGoogle ? true : isActive);
    final effectiveOnPressed = enabled ? onPressed : null;

    Widget spinner(Color color) => SizedBox(
      height: 18,
      width: 18,
      child: CircularProgressIndicator(
        strokeWidth: 2.0,
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );

    if (isGoogle) {
      return SizedBox(
        width: double.infinity,
        height: height,
        child: ElevatedButton.icon(
          onPressed: effectiveOnPressed,
          icon: isLoading
              ? spinner(Colors.black87)
              : (leading ?? const SizedBox.shrink()),
          label: isLoading
              ? const SizedBox.shrink()
              : Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey.shade300,
            foregroundColor: Colors.black87,
            elevation: 0,
            alignment: Alignment.center,
            minimumSize: Size(double.infinity, height),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            side: BorderSide(color: Colors.grey.shade200),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            textStyle: const TextStyle(fontSize: 16),
          ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: effectiveOnPressed,
        style: ButtonStyle(
          minimumSize: MaterialStateProperty.all(Size(double.infinity, height)),
          shape: MaterialStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          backgroundColor: MaterialStateProperty.resolveWith<Color?>((states) {
            if (!enabled) return disabledColor;
            return activeColor;
          }),
          foregroundColor: MaterialStateProperty.resolveWith<Color?>((states) {
            if (!enabled) return Colors.black54;
            return Colors.white;
          }),
          elevation: MaterialStateProperty.resolveWith<double?>((states) {
            if (!enabled) return 0;
            return 2;
          }),
          textStyle: MaterialStateProperty.all(const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        ),
        child: isLoading
            ? spinner(Colors.white)
            : Row( children: [ Spacer(), Text(title), Spacer(), Image(image: AssetImage('assets/images/enter.png')), ], ),
      ),
    );
  }
}
