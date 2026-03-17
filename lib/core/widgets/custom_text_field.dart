import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/models/text_field_model.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({super.key, required this.textFieldModel});
  final TextFieldModel textFieldModel;
  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool isObscure = true;
  final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 2,
      shadowColor: shadowColor,
      child: Theme(
        data: Theme.of(context).copyWith(
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: lightGreen,
            selectionColor: lightGreen.withOpacity(0.35),
            selectionHandleColor: lightGreen,
          ),
        ),
        child: TextFormField(
          controller: widget.textFieldModel.controller,
          keyboardType: widget.textFieldModel.keyboardType,
          inputFormatters:
              widget.textFieldModel.keyboardType ==
                  const TextInputType.numberWithOptions(decimal: true)
              ? [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$'))]
              : [],
          obscureText: widget.textFieldModel.isPassword! ? isObscure : false,
          onFieldSubmitted: widget.textFieldModel.onFieldSubmitted,
          onChanged: widget.textFieldModel.onChange,
          cursorErrorColor: red,
          validator:
              widget.textFieldModel.validator ??
              (value) {
                if (value?.isEmpty ?? true) {
                  return 'Field is Required';
                }
                if (widget.textFieldModel.keyboardType ==
                        TextInputType.emailAddress &&
                    !emailRegex.hasMatch(value!)) {
                  return 'Enter a valid email :...@gmail.com';
                }
                if (widget.textFieldModel.isPassword! &&
                    (value!.length < 8 || value.length > 25)) {
                  return 'The password must be at least 8 characters long and not more than 25 characters long.';
                }
                if (widget.textFieldModel.confirmAgainst != null &&
                    value != widget.textFieldModel.confirmAgainst!.text) {
                  return 'Passwords do not match';
                }
                return null;
              },
          cursorColor: lightGreen,
          decoration: InputDecoration(
            fillColor: Colors.white,
            filled: true,
            hintText: widget.textFieldModel.hintText,
            hintStyle: Styles.styleRegular14,
            border: UnderlineInputBorder(
              borderSide: BorderSide(color: lightGreen),
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: lightGreen),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: lightGreen),
            ),
            suffixIcon: widget.textFieldModel.isPassword!
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        isObscure = !isObscure;
                      });
                    },
                    icon: Icon(
                      isObscure
                          ? FontAwesomeIcons.eyeSlash
                          : FontAwesomeIcons.eye,
                      size: 20,
                      color: lightGreen,
                    ),
                  )
                : Icon(widget.textFieldModel.icon, size: 20, color: lightGreen),
          ),
        ),
      ),
    );
  }
}
