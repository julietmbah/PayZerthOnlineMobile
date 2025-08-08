import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:get/get.dart';
import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/utils/custom_color.dart';
import 'package:qrpay/agentlib/utils/custom_style.dart';
import 'package:qrpay/agentlib/utils/dimensions.dart';
import 'package:qrpay/agentlib/utils/size.dart';
import 'package:qrpay/agentlib/widgets/buttons/primary_button.dart';
import 'package:qrpay/agentlib/widgets/dropdown/input_dropdown.dart';
import 'package:qrpay/agentlib/widgets/inputs/primary_text_input_widget.dart';
import 'package:qrpay/agentlib/widgets/text_labels/custom_title_heading_widget.dart';
import 'package:qrpay/userProviders/dataProvider.dart';

class NgnDataTopupWidget extends StatefulWidget {
  final TextEditingController phoneNumberController;

  const NgnDataTopupWidget({
    super.key,
    required this.phoneNumberController,
  });

  @override
  State<NgnDataTopupWidget> createState() => _NgnDataTopupWidgetState();
}

class _NgnDataTopupWidgetState extends State<NgnDataTopupWidget> {
  @override
  void initState() {
    super.initState();
    // Load networks when widget initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DataTopupProvider>().getNetworks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DataTopupProvider>(
      builder: (context, dataProvider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(Dimensions.heightSize),

            // Phone Number Input
            CustomTitleHeadingWidget(
              text: "Phone Number",
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.0),

            PrimaryTextInputWidget(
              controller: widget.phoneNumberController,
              labelText: "",
              keyboardType: TextInputType.phone,
            ),

            verticalSpace(Dimensions.heightSize),

            // Network Selection
            CustomTitleHeadingWidget(
              text: "Select Network",
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.5),

            dataProvider.isNetworksLoading
                ? const CustomLoadingAPI()
                : InputDropDown(
                    itemsList: dataProvider.networks.values.toList(),
                    selectMethod: RxString(dataProvider.selectedNetworkName),
                    onChanged: (value) {
                      if (value != null) {
                        // Find the network ID for the selected name
                        final networkId = dataProvider.networks.entries
                            .firstWhere((entry) => entry.value == value)
                            .key;
                        dataProvider.selectNetwork(networkId, value);
                      }
                    },
                  ),

            verticalSpace(Dimensions.heightSize),

            // // Phone Number Input
            // CustomTitleHeadingWidget(
            //   text: "Phone Number",
            //   style: CustomStyle.darkHeading4TextStyle.copyWith(
            //     fontWeight: FontWeight.w600,
            //     color: Get.isDarkMode
            //         ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
            //         : CustomColor.primaryTextColor,
            //   ),
            // ),
            // verticalSpace(Dimensions.heightSize * 0.5),
            //
            // PrimaryTextInputWidget(
            //   controller: widget.phoneNumberController,
            //   labelText: "Enter phone number",
            //   keyboardType: TextInputType.phone,
            // ),

            // Data Bundles Selection
            if (dataProvider.selectedNetworkId.isNotEmpty) ...[
              verticalSpace(Dimensions.heightSize),
              CustomTitleHeadingWidget(
                text: "Select Data Bundle",
                style: CustomStyle.darkHeading4TextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Get.isDarkMode
                      ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                      : CustomColor.primaryTextColor,
                ),
              ),
              verticalSpace(Dimensions.heightSize * 0.5),
              dataProvider.isBundlesLoading
                  ? const CustomLoadingAPI()
                  : dataProvider.bundles.isEmpty
                      ? Text(
                          "No bundles available for selected network",
                          style: CustomStyle.darkHeading4TextStyle.copyWith(
                            color: Colors.red,
                          ),
                        )
                      : Column(
                          children: [
                            InputDropDown(
                              itemsList: dataProvider.bundles
                                  .map((bundle) => bundle.name)
                                  .toList(),
                              selectMethod: RxString(
                                dataProvider.selectedBundle?.name ?? '',
                              ),
                              onChanged: (value) {
                                if (value != null) {
                                  final bundle = dataProvider.bundles
                                      .firstWhere((b) => b.name == value);
                                  dataProvider.selectBundle(bundle);
                                }
                              },
                            ),

                            // Show selected bundle details
                            if (dataProvider.selectedBundle != null) ...[
                              verticalSpace(Dimensions.heightSize * 0.5),
                              Container(
                                padding: EdgeInsets.all(Dimensions.paddingSize),
                                decoration: BoxDecoration(
                                  color: Get.isDarkMode
                                      ? CustomColor
                                          .primaryDarkScaffoldBackgroundColor
                                      : CustomColor.whiteColor,
                                  borderRadius: BorderRadius.circular(
                                    Dimensions.radius,
                                  ),
                                  border: Border.all(
                                    color: CustomColor.primaryLightColor
                                        .withOpacity(0.2),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Bundle Details",
                                      style: CustomStyle.darkHeading4TextStyle
                                          .copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: Get.isDarkMode
                                            ? CustomColor.primaryDarkTextColor
                                            : CustomColor.primaryTextColor,
                                      ),
                                    ),
                                    verticalSpace(Dimensions.heightSize * 0.3),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "Amount:",
                                          style: CustomStyle
                                              .lightHeading4TextStyle
                                              .copyWith(
                                            color: Get.isDarkMode
                                                ? CustomColor
                                                    .primaryDarkTextColor
                                                    .withOpacity(0.7)
                                                : CustomColor.primaryTextColor
                                                    .withOpacity(0.7),
                                          ),
                                        ),
                                        Text(
                                          "₦${dataProvider.selectedBundle!.variationAmount}",
                                          style: CustomStyle
                                              .darkHeading4TextStyle
                                              .copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: CustomColor.primaryTextColor
                                            
                                      ,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
            ],

            // verticalSpace(Dimensions.heightSize),
            //
            // // Phone Number Input
            // CustomTitleHeadingWidget(
            //   text: "Phone Number",
            //   style: CustomStyle.darkHeading4TextStyle.copyWith(
            //     fontWeight: FontWeight.w600,
            //     color: Get.isDarkMode
            //         ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
            //         : CustomColor.primaryTextColor,
            //   ),
            // ),
            // verticalSpace(Dimensions.heightSize * 0.5),
            //
            // PrimaryTextInputWidget(
            //   controller: widget.phoneNumberController,
            //   labelText: "Enter phone number",
            //   keyboardType: TextInputType.phone,
            // ),

            // Error Message
            if (dataProvider.errorMessage.isNotEmpty) ...[
              verticalSpace(Dimensions.heightSize * 0.5),
              Container(
                padding: EdgeInsets.all(Dimensions.paddingSize * 0.5),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(Dimensions.radius * 0.5),
                ),
                child: Text(
                  dataProvider.errorMessage,
                  style: CustomStyle.lightHeading4TextStyle.copyWith(
                    color: Colors.red,
                  ),
                ),
              ),
            ],

            // Purchase Button
            if (dataProvider.selectedBundle != null &&
                widget.phoneNumberController.text.isNotEmpty) ...[
              verticalSpace(Dimensions.heightSize),
              PrimaryButton(
                title: dataProvider.isPurchasing
                    ? "Processing..."
                    : "Purchase Data",
                onPressed:


                       () => dataProvider.isPurchasing ? null : _handlePurchase(),
              ),
            ],

            verticalSpace(Dimensions.heightSize * 2),
          ],
        );
      },
    );
  }

  void _handlePurchase() async {
    final dataProvider = context.read<DataTopupProvider>();

    if (widget.phoneNumberController.text.isEmpty) {
      _showSnackBar("Please enter phone number", isError: true);
      return;
    }

    final result = await dataProvider.purchaseBundle(
      widget.phoneNumberController.text,
    );

    if (result != null) {
      _showSuccessDialog(result);
    } else {
      _showSnackBar(
        dataProvider.errorMessage.isNotEmpty
            ? dataProvider.errorMessage
            : "Purchase failed",
        isError: true,
      );
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showSuccessDialog(PurchaseResponse response) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Purchase Successful"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Transaction ID: ${response.requestId}"),
            Text("Amount: ₦${response.amount}"),
            Text("Status: ${response.responseDescription}"),
            Text("Date: ${response.transactionDate}"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Clear form
              widget.phoneNumberController.clear();
              context.read<DataTopupProvider>().clearSelection();
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}
