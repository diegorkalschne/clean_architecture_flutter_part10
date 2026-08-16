import 'package:flutter/material.dart';

class CsTextFormField extends StatelessWidget {
  const CsTextFormField({
    required this.hintText,
    this.onChanged,
    this.validator,
    this.controller,
    this.enabled = true,
    this.keyboardType,
    this.label,
    super.key,
  });

  final String hintText;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final bool enabled;
  final TextInputType? keyboardType;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Stack(
      children: [
        TextFormField(
          onChanged: onChanged,
          validator: enabled ? validator : null,
          controller: controller,
          enabled: enabled,
          keyboardType: keyboardType,
          style: theme.textTheme.bodyMedium,
          onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          decoration: InputDecoration(
            counterText: '',
            labelText: label,
            alignLabelWithHint: true,
            label: null,
            floatingLabelBehavior: FloatingLabelBehavior.never,
            hintText: hintText,
            contentPadding: const EdgeInsets.all(15),
            enabled: enabled,
          ),
        ),
      ],
    );
  }
}
