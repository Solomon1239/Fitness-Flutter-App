import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ads_app_fitness_model/ui/style.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/app_svg.dart';

class InputField extends StatefulWidget {
  final String? label;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final String? initialValue;
  final FormFieldSetter<String>? onSaved;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final FocusNode? focusNode;
  final bool readOnly;
  final VoidCallback? onTap;
  final VoidCallback? onEditingComplete;
  final Function(String value)? onChanged;
  final String? prefixIcon;
  final String? suffixIcon;
  final double? borderRadius;
  final bool floatingLabel;
  final bool isObscure;
  final bool needBorder;
  final TextAlign? textAlign;
  final EdgeInsets? contentPadding;
  final int? maxLines;
  final Color? iconColor;

  const InputField({
    super.key,
    this.label,
    this.controller,
    this.validator,
    this.initialValue,
    this.onSaved,
    this.inputFormatters,
    this.keyboardType,
    this.focusNode,
    this.readOnly = false,
    this.onEditingComplete,
    this.onTap,
    this.prefixIcon,
    this.borderRadius,
    this.floatingLabel = false,
    this.isObscure = false,
    this.suffixIcon,
    this.needBorder = true,
    this.textAlign,
    this.contentPadding,
    this.onChanged,
    this.maxLines,
    this.iconColor,
  });

  @override
  _InputFieldState createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  final ValueNotifier<bool> _hasError = ValueNotifier<bool>(false);
  bool _obscure = false;

  @override
  void initState() {
    super.initState();
    _obscure = widget.isObscure;
  }

  @override
  void dispose() {
    _hasError.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _hasError,
      builder: (context, hasError, child) {
        return TextFormField(
          initialValue: widget.initialValue,
          controller: widget.controller,
          focusNode: widget.focusNode,
          onChanged: widget.onChanged,
          maxLines: widget.maxLines,
          validator: (value) {
            final error = widget.validator?.call(value);
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _hasError.value = error != null;
            });
            return error;
          },
          cursorColor: AppColors.black,
          obscureText: _obscure,
          autovalidateMode: _hasError.value ? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
          onSaved: widget.onSaved,
          inputFormatters: widget.inputFormatters,
          keyboardType: widget.keyboardType,
          readOnly: widget.readOnly,
          onTap: widget.onTap,
          textAlign: widget.textAlign ?? TextAlign.start,
          style: _textStyle(),
          onEditingComplete: widget.onEditingComplete,
          decoration: InputDecoration(
            alignLabelWithHint: true,
            isDense: true,
            contentPadding: widget.contentPadding ??
                EdgeInsets.symmetric(
                  vertical: 12.sp,
                  horizontal: 25.sp,
                ),
            labelText: widget.label,
            labelStyle: widget.floatingLabel
                ? _textStyle().copyWith(color: _hasErrorColor(hasError), fontSize: 16.sp)
                : _textStyle().copyWith(color: _hasErrorColor(hasError)),
            floatingLabelBehavior: widget.floatingLabel ? FloatingLabelBehavior.always : FloatingLabelBehavior.never,
            floatingLabelStyle: _textStyle().copyWith(color: _hasErrorColor(hasError), fontSize: 16.sp),
            hintStyle: _textStyle().copyWith(color: _hasErrorColor(hasError), fontSize: 16.sp),
            filled: true,
            fillColor: AppColors.white,
            focusedBorder: _getBorder(hasError),
            enabledBorder: _getBorder(hasError),
            errorBorder: _getBorder(true),
            focusedErrorBorder: _getBorder(true),
            border: _getBorder(hasError),
            prefixIcon: widget.prefixIcon != null
                ? Padding(
                    padding: EdgeInsets.fromLTRB(12.sp, 10.sp, 4.sp, 10.sp),
                    child: AppSvg(
                      icon: widget.prefixIcon!,
                      size: Size(20.sp, 20.sp),
                      fit: BoxFit.fitHeight,
                      color: widget.iconColor,
                    ),
                  )
                : null,
            suffixIcon: widget.suffixIcon != null || widget.isObscure
                ? GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      if (widget.isObscure) {
                        setState(() => _obscure = !_obscure);
                      }
                    },
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(12.sp, 4.sp, 10.sp, 5.sp),
                      child: AppSvg(
                        icon: widget.isObscure ? 'assets/images/common/obscure.svg' : widget.suffixIcon!,
                        size: Size(24.sp, 24.sp),
                        fit: BoxFit.fitWidth,
                        color: widget.iconColor,
                      ),
                    ),
                  )
                : null,
            errorStyle: const TextStyle(
              height: 0,
              fontSize: 0,
            ),
          ),
        );
      },
    );
  }

  InputBorder _getBorder(bool hasError) {
    if (!widget.needBorder) {
      return InputBorder.none;
    }
    return OutlineInputBorder(
      borderSide: BorderSide(color: _hasErrorColor(hasError)),
      borderRadius: BorderRadius.circular(widget.borderRadius ?? 32.sp),
    );
  }

  TextStyle _textStyle() => TextStyle(
        fontSize: 14.sp,
        fontFamily: AppFontFamily.primary,
        fontWeight: FontWeight.w600,
        color: AppColors.black,
      );

  Color _hasErrorColor(bool hasError) {
    return hasError ? Colors.red : AppColors.white;
  }
}
