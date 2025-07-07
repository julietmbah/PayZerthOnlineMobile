// ignore_for_file: overridden_fields

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qrpay/fynix/constants.dart';

import '../../widgets/text_labels/title_heading3_widget.dart';


class CElevatedButton extends StatefulWidget {
const CElevatedButton({
    required this.title,
    required this.onPressed,
    this.focusNode,
    this.onFocusChange,
    this.onHover,
    this.onLongPress,
    this.key,
  }) : super(key: key);

  final VoidCallback onPressed;
  final String title;
  final FocusNode? focusNode;
  final void Function(bool)? onFocusChange;
  final void Function(bool)? onHover;
  final void Function()? onLongPress;

  @override
  final Key? key;

  @override
  State<CElevatedButton> createState() => _CElevatedButtonState();
}

class _CElevatedButtonState extends State<CElevatedButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      child: ElevatedButton(
        onPressed: widget.onPressed,
        style: ElevatedButton.styleFrom(

          //disabledBackgroundColor: Color(0xFF292E32),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6.r),
          ),
          padding: EdgeInsets.symmetric(vertical: 12.h),
          backgroundColor: primaryColor,
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            color: whiteColor,
          ),
        ),
        focusNode: widget.focusNode,
        onFocusChange: widget.onFocusChange,
        onHover: widget.onHover,
        onLongPress: widget.onLongPress,
        key: widget.key,
        child: TitleHeading3Widget(
          text: widget.title,
          //fontWeight: FontWeight.w600,
         // color: CustomColor.whiteColor,
        ),
      ),
    );
  }
}
