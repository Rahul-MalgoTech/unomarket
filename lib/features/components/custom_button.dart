import 'package:fantacy11/app_config/styles.dart';
import 'package:fantacy11/generated/l10n.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.text,
    this.onTap,
    this.margin,
    this.isLoading = false, // Add this parameter
  });
  final String? text;
  final Function? onTap;
  final EdgeInsetsGeometry? margin;
  final bool isLoading; // Add this field

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? const EdgeInsets.all(16),
      child: TextButton(
        style: TextButton.styleFrom(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          backgroundColor: appTheme.primaryColor,
          //onSurface: Colors.grey,
        ),
        onPressed: isLoading ? null : onTap as void Function()?, // Disable when loading
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: isLoading
              ? const SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.white,
            ),
          )
              : Text(
            text == null
                ? S.of(context).continueText.toUpperCase()
                : text!.toUpperCase(),
            style: Theme.of(context).textTheme.labelLarge!.copyWith(
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}