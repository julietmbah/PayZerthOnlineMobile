import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../utils/custom_color.dart';
import '../../utils/dimensions.dart';

class PinInputFieldWidget extends StatelessWidget {
  PinInputFieldWidget({super.key, required this.onChanged, this.length});

  final void Function(String)? onChanged ;
  int? length;


  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      appContext: context,
      cursorColor: CustomColor.primaryLightColor,
      length: length ?? 4,
      obscureText: true,
      keyboardType: TextInputType.number,
      textStyle: TextStyle(color: CustomColor.primaryLightColor),
      animationType: AnimationType.fade,
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        borderRadius: BorderRadius.circular(
          Dimensions.radius * 0.5,
        ),
        selectedColor: CustomColor.primaryTextColor,
        activeColor: CustomColor.primaryLightColor,
        inactiveColor: CustomColor.primaryTextColor,
        fieldHeight: 50,
        fieldWidth: 60,
        activeFillColor: CustomColor.transparent,
        borderWidth: 2,
      ),
      onChanged: onChanged,
    );
  }
}
