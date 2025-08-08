// Add this widget to your BillPayScreen file

import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';

import 'package:qrpay/agentlib/backend/utils/custom_snackbar.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/utils/basic_screen_imports.dart';
import 'package:qrpay/widgets/inputs/primary_text_input_widget.dart';
import 'package:qrpay/widgets/others/congratulation_widget.dart';
import 'package:qrpay/userProviders/airtimeProvider.dart';
import 'package:qrpay/widgets/admob/banner_ad_widget.dart';

class NgnAirtimeTopupWidget extends StatefulWidget {
  final TextEditingController phoneNumberController;
  final TextEditingController amountController;

  const NgnAirtimeTopupWidget({
    super.key,
    required this.phoneNumberController,
    required this.amountController,
  });

  @override
  State<NgnAirtimeTopupWidget> createState() => _NgnAirtimeTopupWidgetState();
}

class _NgnAirtimeTopupWidgetState extends State<NgnAirtimeTopupWidget> {
  @override
  Widget build(BuildContext context) {
    return Consumer<AirtimeProvider>(
      builder: (context, airtimeProvider, child) {
        return Column(
          children: [
            _inputWidget(context, airtimeProvider),
            _buttonWidget(context, airtimeProvider),
            const BannerAdWidget(),
          ],
        );
      },
    );
  }

  _inputWidget(BuildContext context, AirtimeProvider airtimeProvider) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 0.4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Network Provider Selection
          CustomTitleHeadingWidget(
            text: 'Network Provider',
            style: CustomStyle.darkHeading4TextStyle.copyWith(
              fontWeight: FontWeight.w600,
              color: Get.isDarkMode
                  ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                  : CustomColor.primaryTextColor,
            ),
          ),
          verticalSpace(Dimensions.heightSize * 0.5),

          // Network Provider Dropdown
          if (airtimeProvider.networks != null)
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(Dimensions.radius * 0.5),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingHorizontalSize,
                  vertical: Dimensions.paddingVerticalSize,
                ),
              ),
              hint: const Text('Select Network Provider'),
              value: airtimeProvider.selectedNetwork,
              items: airtimeProvider.networks!.entries.map((entry) {
                return DropdownMenuItem<String>(
                  value: entry.key,
                  child: Text(entry.value),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  airtimeProvider.setSelectedNetwork(value);
                }
              },
            ),

          verticalSpace(Dimensions.heightSize),

          // Phone Number Input
          if (airtimeProvider.selectedNetwork != null) ...[
            PrimaryInputWidget(
              controller: widget.phoneNumberController,
              hint: "Enter Phone Number".tr,
              label: Strings.phoneNumber,
              keyboardType: TextInputType.phone,
            ),

            verticalSpace(Dimensions.heightSize),

            // Amount Input
            PrimaryTextInputWidget(
              controller: widget.amountController,
              hint: Strings.zero00,
              labelText: Strings.amount,
              keyboardType: TextInputType.number,
              suffixIcon: Container(
                height: Dimensions.inputBoxHeight,
                alignment: Alignment.center,
                width: Dimensions.widthSize * 7.5,
                decoration: BoxDecoration(
                  color: CustomColor.primaryLightColor,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(Dimensions.radius * 0.5),
                    bottomRight: Radius.circular(Dimensions.radius * 0.5),
                  ),
                ),
                child: Text(
                  'NGN',
                  style: GoogleFonts.inter(
                    color: CustomColor.whiteColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],

          // Error Message
          if (airtimeProvider.errorMessage != null)
            Padding(
              padding: EdgeInsets.only(top: Dimensions.heightSize * 0.5),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red, width: 1.5),
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.red.withOpacity(0.1),
                ),
                child: Text(
                  airtimeProvider.errorMessage!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            ),
        ],
      ),
    );
  }

  _buttonWidget(BuildContext context, AirtimeProvider airtimeProvider) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: Dimensions.marginSizeVertical * 2,
      ),
      child: airtimeProvider.isPurchaseLoading
          ? const CustomLoadingAPI()
          : PrimaryButton(
              title: "Buy Airtime".tr,
              onPressed: () async {
                if (_canPurchase(airtimeProvider)) {
                  final success = await airtimeProvider.purchaseAirtime(
                    serviceCategoryId: airtimeProvider.selectedNetwork!,
                    amount: widget.amountController.text,
                    phoneNumber: widget.phoneNumberController.text,
                  );

                  if (success) {
                    // Show success screen
                    StatusScreen.show(
                      context: context,
                      subTitle: "Airtime Purchase Successful".tr,
                      onPressed: () {
                        Get.offAllNamed(Routes.bottomNavBarScreen);
                        // Get.offAllNamed(Routes.bottomNavBarScreen);
                      },
                    );
                  } else {
                    // Show error
                    CustomSnackBar.error(
                      airtimeProvider.errorMessage ?? 'Purchase failed',
                    );
                  }
                }
              },
            ),
    );
  }

  bool _canPurchase(AirtimeProvider airtimeProvider) {
    return airtimeProvider.selectedNetwork != null &&
        widget.phoneNumberController.text.isNotEmpty &&
        widget.amountController.text.isNotEmpty &&
        double.tryParse(widget.amountController.text) != null &&
        double.parse(widget.amountController.text) > 0;
  }
}