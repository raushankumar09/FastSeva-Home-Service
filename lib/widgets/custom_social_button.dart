import 'package:flutter/material.dart';

class CustomSocialButton extends StatelessWidget {
  final String image;
  final VoidCallback onPressed;

  const CustomSocialButton({
    super.key,
    required this.image,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(16),

      child: Container(
        height: 78,
        width: 85,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Image.asset(image, height: 38, width: 38, fit: BoxFit.contain),
        ),
      ),
    );
  }
}
