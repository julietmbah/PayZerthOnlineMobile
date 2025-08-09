// ignore_for_file: prefer_null_aware_operators

import 'package:flutter/material.dart';
import 'package:qrpay/widgets/text_labels/custom_title_heading_widget.dart';

import '../../utils/custom_color.dart';
import '../../utils/custom_style.dart';
import '../../utils/dimensions.dart';
import '../../utils/size.dart';

class TransactionItemTileWidget extends StatelessWidget {
  const TransactionItemTileWidget(
      {super.key,
      required this.title,
      this.value = "",
      this.richText = "",
      this.statusText = "",
      this.color,
      this.richText2 = "",
      this.onTap,
      this.valueColor,
      this.textWrap = false});

  final String title, value, richText, richText2, statusText;
  final Color? color;
  final Color? valueColor;
  final VoidCallback? onTap;
  final bool textWrap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 3,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: CustomTitleHeadingWidget(
                    text: title,
                    style: CustomStyle.whiteTextStyle.copyWith(
                        color: CustomColor.whiteColor.withOpacity(.4),
                        fontSize: Dimensions.headingTextSize4,
                        fontWeight: FontWeight.w400)),
              ),
              if (richText2.isNotEmpty) ...[
                horizontalSpace(Dimensions.marginBetweenInputTitleAndBox),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSize * .2,
                    vertical: Dimensions.paddingSize * .1,
                  ),
                  decoration: BoxDecoration(
                      color: CustomColor.yellowColor,
                      borderRadius:
                          BorderRadius.circular(Dimensions.radius * .4)),
                  child: CustomTitleHeadingWidget(
                      text: richText2,
                      style: CustomStyle.yellowTextStyle
                          .copyWith(color: CustomColor.primaryTextColor)),
                ),
              ]
            ],
          ),
        ),
        Expanded(
          flex: 2,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (richText.isNotEmpty)
                Flexible(
                  child: CustomTitleHeadingWidget(
                      text: richText,
                      style: CustomStyle.yellowTextStyle.copyWith(
                          fontSize: Dimensions.headingTextSize5,
                          fontWeight: FontWeight.w500)),
                ),
              if (value.isNotEmpty)
                Flexible(
                  child: CustomTitleHeadingWidget(
                      text: value,
                      textAlign: TextAlign.right,
                      maxLines: 2,
                      style: CustomStyle.whiteTextStyle.copyWith(
                          color: valueColor ??
                              CustomColor.whiteColor.withOpacity(.6),
                          fontSize: Dimensions.headingTextSize5,
                          fontWeight: FontWeight.w600)),
                )
              else
                Flexible(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: Dimensions.widthSize * .5,
                      vertical: Dimensions.heightSize * .2,
                    ),
                    decoration: BoxDecoration(
                        color: color != null ? color!.withOpacity(.15) : null,
                        borderRadius:
                            BorderRadius.circular(Dimensions.radius * .4)),
                    child: CustomTitleHeadingWidget(
                        text: statusText,
                        maxLines: 1,
                        style:
                            CustomStyle.statusTextStyle.copyWith(color: color)),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
