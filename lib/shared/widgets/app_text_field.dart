import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_text_styles.dart';
import 'app_icon.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.controller,
    this.label,
    this.hint,
    this.isPassword = false,
    this.readOnly = false,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String? label;
  final String? hint;
  final bool isPassword;
  final bool readOnly;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onSubmitted;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  final _focusNode = FocusNode();
  late bool _obscured = widget.isPassword;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChanged);
  }

  void _onFocusChanged() => setState(() {});

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppDimens.radius),
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
    final focused = _focusNode.hasFocus || widget.readOnly;

    final field = TextFormField(
      controller: widget.controller,
      focusNode: _focusNode,
      obscureText: _obscured,
      readOnly: widget.readOnly,
      autofocus: widget.readOnly,
      showCursor: widget.readOnly ? true : null,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      validator: widget.validator,
      onFieldSubmitted: widget.onSubmitted,
      style: AppTextStyles.bodyStrong,
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: AppTextStyles.bodyStrong.copyWith(
          color: AppColors.textHint,
          fontWeight: FontWeight.w400,
        ),
        filled: true,
        fillColor: focused ? AppColors.white : AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 17,
        ),
        enabledBorder: _border(
          widget.readOnly ? AppColors.textPrimary : Colors.transparent,
        ),
        focusedBorder: _border(AppColors.textPrimary),
        errorBorder: _border(AppColors.danger),
        focusedErrorBorder: _border(AppColors.danger),
        suffixIcon: widget.isPassword
            ? Padding(
                padding: const EdgeInsets.only(right: 4),
                child: IconButton(
                  tooltip: _obscured ? 'Show password' : 'Hide password',
                  onPressed: () => setState(() => _obscured = !_obscured),
                  icon: AppIcon(
                    _obscured ? AppIcons.eyeOff : AppIcons.eye,
                    color: AppColors.textSecondary,
                  ),
                ),
              )
            : null,
      ),
    );

    if (widget.label == null) return field;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(widget.label!),
        const SizedBox(height: 12),
        field,
      ],
    );
  }
}

class AppFieldLabel extends StatelessWidget {
  const AppFieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Text(text, style: AppTextStyles.body);
}
