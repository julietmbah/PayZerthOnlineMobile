// ignore_for_file: unrelated_type_equality_checks

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qrpay/backend/model/wallets/wallets_model.dart';

import '../../utils/custom_color.dart';
import '../../utils/custom_style.dart';
import '../../utils/dimensions.dart';

class CustomMainWalletDropDown extends StatelessWidget {
  final RxString selectMethod;
  final List<MainUserWallet> itemsList;
  final void Function(MainUserWallet?)? onChanged;

  const CustomMainWalletDropDown({
    required this.itemsList,
    super.key,
    required this.selectMethod,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        height: Dimensions.inputBoxHeight * 0.72,
        decoration: BoxDecoration(
          border: Border.all(
            color: CustomColor.primaryLightColor,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(Dimensions.radius * 0.5),
        ),
        child: DropdownButtonHideUnderline(
          child: Padding(
            padding: const EdgeInsets.only(left: 5, right: 20),
            child: DropdownButton<MainUserWallet>(
              hint: Padding(
                padding: EdgeInsets.only(left: Dimensions.paddingSize * 0.7),
                child: Text(
                  selectMethod.value,
                  style: GoogleFonts.inter(
                      fontSize: Dimensions.headingTextSize4,
                      fontWeight: FontWeight.w600,
                      color: CustomColor.primaryLightColor),
                ),
              ),
              icon: const Padding(
                padding: EdgeInsets.only(right: 4),
                child: Icon(
                  Icons.arrow_drop_down,
                  color: CustomColor.primaryTextColor,
                ),
              ),
              isExpanded: true,
              underline: Container(),
              borderRadius: BorderRadius.circular(Dimensions.radius),
              items: itemsList.map<DropdownMenuItem<MainUserWallet>>((value) {
                return DropdownMenuItem<MainUserWallet>(
                  value: value,
                  child: Text(
                    value.title,
                    style: CustomStyle.lightHeading3TextStyle,
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ),
    );
  }
}
