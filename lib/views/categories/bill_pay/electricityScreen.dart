import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/utils/custom_color.dart';
import 'package:qrpay/agentlib/utils/custom_style.dart';
import 'package:qrpay/agentlib/utils/dimensions.dart';
import 'package:qrpay/agentlib/utils/size.dart';
import 'package:qrpay/agentlib/widgets/buttons/primary_button.dart';
import 'package:qrpay/agentlib/widgets/dropdown/input_dropdown.dart';
import 'package:qrpay/agentlib/widgets/inputs/primary_text_input_widget.dart';
import 'package:qrpay/agentlib/widgets/others/congratulation_widget.dart';
import 'package:qrpay/agentlib/widgets/text_labels/custom_title_heading_widget.dart';
import 'package:qrpay/userProviders/electricityProvider.dart';

// class NgnElectricityWidget extends StatefulWidget {
//   final ElectricityProvider electricityProvider;
//   final TextEditingController meterNumberController;
//   final TextEditingController amountController;

//   const NgnElectricityWidget({
//     Key? key,
//     required this.electricityProvider,
//     required this.meterNumberController,
//     required this.amountController,
//   }) : super(key: key);

//   @override
//   State<NgnElectricityWidget> createState() => _NgnElectricityWidgetState();
// }

// class _NgnElectricityWidgetState extends State<NgnElectricityWidget> {
//   String selectedProvider = '';
//   String selectedMeterType = '';
//   bool meterVerified = false;
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

//   @override
//   void initState() {
//     super.initState();
//     selectedMeterType = 'prepaid';
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<ElectricityProvider>(
//       builder: (context, provider, child) {
//         return Form(
//           key: _formKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               verticalSpace(Dimensions.heightSize),

//               // Electricity Provider Dropdown
//               CustomTitleHeadingWidget(
//                 text: "Select Electricity Provider",
//                 style: CustomStyle.darkHeading4TextStyle.copyWith(
//                   fontWeight: FontWeight.w600,
//                   color: Get.isDarkMode
//                       ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                       : CustomColor.primaryTextColor,
//                 ),
//               ),
//               verticalSpace(Dimensions.heightSize * 0.5),

//               provider.electricityProviders.isEmpty
//                   ? const CustomLoadingAPI()
//                   : InputDropDown(
//                       itemsList: provider.electricityProviders.values.toList(),
//                       selectMethod: RxString(selectedProvider),
//                       onChanged: (value) {
//                         if (value != null) {
//                           setState(() {
//                             selectedProvider = value;
//                             meterVerified = false;
//                           });
//                         }
//                       },
//                     ),

//               verticalSpace(Dimensions.heightSize),

//               // Meter Type Dropdown
//               CustomTitleHeadingWidget(
//                 text: "Meter Type",
//                 style: CustomStyle.darkHeading4TextStyle.copyWith(
//                   fontWeight: FontWeight.w600,
//                   color: Get.isDarkMode
//                       ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                       : CustomColor.primaryTextColor,
//                 ),
//               ),
//               verticalSpace(Dimensions.heightSize * 0.5),

//               InputDropDown(
//                 itemsList: const ['Prepaid', 'Postpaid'],
//                 selectMethod: RxString(selectedMeterType.capitalize!),
//                 onChanged: (value) {
//                   if (value != null) {
//                     setState(() {
//                       selectedMeterType = value.toLowerCase();
//                       meterVerified = false;
//                     });
//                   }
//                 },
//               ),

//               verticalSpace(Dimensions.heightSize),

//               // Meter Number Input
//               CustomTitleHeadingWidget(
//                 text: "Meter Number",
//                 style: CustomStyle.darkHeading4TextStyle.copyWith(
//                   fontWeight: FontWeight.w600,
//                   color: Get.isDarkMode
//                       ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                       : CustomColor.primaryTextColor,
//                 ),
//               ),
//               verticalSpace(Dimensions.heightSize * 0.5),

//               // PrimaryTextInputWidget(
//               //   controller: widget.meterNumberController,
//               //   labelText: "Meter Number",
//               //   suffixIcon: Container(
//               //     margin: EdgeInsets.all(Dimensions.heightSize * 0.5),
//               //     // child:
//               //   ),
//               // ),
//                             verticalSpace(Dimensions.heightSize * 0.5),

//                PrimaryTextInputWidget(
//                 controller: widget.meterNumberController,
//                 labelText: "Meter Number",
//               ),

//               PrimaryButton(
//                 title: provider.isVerifying ? "Verifying..." : "Verify",
//                 onPressed: () => provider.isVerifying
//                     ? null
//                     : () async {
//                         if (widget.meterNumberController.text.isEmpty) {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Please enter meter number",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                           return;
//                         }

//                         if (selectedProvider.isEmpty) {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Please select electricity provider",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                           return;
//                         }

//                         // Get provider key from selected provider name
//                         String providerKey = provider
//                             .electricityProviders.entries
//                             .firstWhere(
//                                 (entry) => entry.value == selectedProvider)
//                             .key;

//                         bool success = await provider.verifyMeterNumber(
//                           meterNumber: widget.meterNumberController.text,
//                           serviceCategoryId: providerKey,
//                           meterType: selectedMeterType,
//                         );

//                         if (success) {
//                           setState(() {
//                             meterVerified = true;
//                           });
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Meter verified successfully",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                         } else {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Failed to verify meter",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                         }
//                       },
//                 // borderRadiusSize: Dimensions.radius * 0.7,
//                 fontWeight: FontWeight.w600,
//               ),
//               // Customer Details (shown after verification)
//               if (meterVerified &&
//                   provider.meterVerificationData.isNotEmpty) ...[
//                 verticalSpace(Dimensions.heightSize),
//                 Container(
//                   padding: EdgeInsets.all(Dimensions.paddingSize),
//                   decoration: BoxDecoration(
//                     color: Get.isDarkMode
//                         ? CustomColor.primaryDarkScaffoldBackgroundColor
//                         : CustomColor.whiteColor,
//                     borderRadius: BorderRadius.circular(Dimensions.radius),
//                     border: Border.all(
//                       color: CustomColor.primaryLightColor.withOpacity(0.2),
//                     ),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Customer Details",
//                         style: CustomStyle.darkHeading4TextStyle.copyWith(
//                           fontWeight: FontWeight.w600,
//                           color: CustomColor.primaryLightColor,
//                         ),
//                       ),
//                       verticalSpace(Dimensions.heightSize * 0.5),
//                       _buildDetailRow(
//                           "Customer Name",
//                           provider.meterVerificationData['Customer_Name'] ??
//                               'N/A'),
//                       _buildDetailRow(
//                           "Account Number",
//                           provider.meterVerificationData['Account_Number'] ??
//                               'N/A'),
//                       _buildDetailRow(
//                           "Meter Type",
//                           provider.meterVerificationData['Meter_Type'] ??
//                               'N/A'),
//                       _buildDetailRow("Address",
//                           provider.meterVerificationData['Address'] ?? 'N/A'),
//                       _buildDetailRow("District",
//                           provider.meterVerificationData['District'] ?? 'N/A'),
//                       if (provider.meterVerificationData['Outstanding'] != null)
//                         _buildDetailRow("Outstanding",
//                             "₦${provider.meterVerificationData['Outstanding'].toString()}"),
//                     ],
//                   ),
//                 ),
//               ],

//               verticalSpace(Dimensions.heightSize),

//               // Amount Input
//               CustomTitleHeadingWidget(
//                 text: "Amount",
//                 style: CustomStyle.darkHeading4TextStyle.copyWith(
//                   fontWeight: FontWeight.w600,
//                   color: Get.isDarkMode
//                       ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                       : CustomColor.primaryTextColor,
//                 ),
//               ),
//               verticalSpace(Dimensions.heightSize * 0.5),

//               PrimaryTextInputWidget(
//                 controller: widget.amountController,
//                 labelText: "Amount",
//               ),

//               verticalSpace(Dimensions.heightSize * 1.5),

//               // Pay Bill Button
//               PrimaryButton(
//                 title: provider.isPaying ? "Processing..." : "Pay Bill",
//                 onPressed: () => provider.isPaying
//                     ? null
//                     : () async {
//                         if (widget.meterNumberController.text.isEmpty) {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Please enter meter number",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                           return;
//                         }

//                         if (widget.amountController.text.isEmpty) {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Please enter amount",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                           return;
//                         }

//                         if (!meterVerified) {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Please verify meter number first",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                           return;
//                         }

//                         // Get provider key from selected provider name
//                         String providerKey = provider
//                             .electricityProviders.entries
//                             .firstWhere(
//                                 (entry) => entry.value == selectedProvider)
//                             .key;

//                         bool success = await provider.payElectricityBill(
//                           serviceCategoryId: providerKey,
//                           amount: widget.amountController.text,
//                           meterNumber: widget.meterNumberController.text,
//                           vendType: selectedMeterType,
//                         );

//                         if (success) {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Bill payment successful",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );

//                           // Clear form after successful payment
//                           widget.meterNumberController.clear();
//                           widget.amountController.clear();
//                           setState(() {
//                             meterVerified = false;
//                             selectedProvider = '';
//                           });
//                         } else {
//                           StatusScreen.show(
//                             context: context,
//                             subTitle: "Payment failed",
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                             },
//                           );
//                         }
//                       },
//               ),

//               verticalSpace(Dimensions.heightSize * 2),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildDetailRow(String label, String value) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: Dimensions.heightSize * 0.3),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(
//             flex: 2,
//             child: Text(
//               "$label:",
//               style: CustomStyle.darkHeading5TextStyle.copyWith(
//                 color: Get.isDarkMode
//                     ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
//                     : CustomColor.primaryTextColor.withOpacity(0.7),
//               ),
//             ),
//           ),
//           Expanded(
//             flex: 3,
//             child: Text(
//               value,
//               style: CustomStyle.darkHeading5TextStyle.copyWith(
//                 fontWeight: FontWeight.w600,
//                 color: Get.isDarkMode
//                     ? CustomColor.primaryDarkTextColor
//                     : CustomColor.primaryTextColor,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class NgnElectricityWidget extends StatefulWidget {
  final ElectricityProvider electricityProvider;
  final TextEditingController meterNumberController;
  final TextEditingController amountController;

  const NgnElectricityWidget({
    super.key,
    required this.electricityProvider,
    required this.meterNumberController,
    required this.amountController,
  });

  @override
  State<NgnElectricityWidget> createState() => _NgnElectricityWidgetState();
}

class _NgnElectricityWidgetState extends State<NgnElectricityWidget> {
  String selectedProvider = '';
  String selectedMeterType = '';
  bool meterVerified = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    selectedMeterType = 'prepaid';
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ElectricityProvider>(
      builder: (context, provider, child) {
        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              verticalSpace(Dimensions.heightSize),

              // Electricity Provider Dropdown
              CustomTitleHeadingWidget(
                text: "Select Electricity Provider",
                style: CustomStyle.darkHeading4TextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Get.isDarkMode
                      ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                      : CustomColor.primaryTextColor,
                ),
              ),
              verticalSpace(Dimensions.heightSize * 0.5),

              provider.electricityProviders.isEmpty
                  ? const CustomLoadingAPI()
                  : InputDropDown(
                      itemsList: provider.electricityProviders.values.toList(),
                      selectMethod: RxString(selectedProvider),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            selectedProvider = value;
                            meterVerified = false;
                          });
                        }
                      },
                    ),

              verticalSpace(Dimensions.heightSize),

              // Meter Type Dropdown
              CustomTitleHeadingWidget(
                text: "Meter Type",
                style: CustomStyle.darkHeading4TextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Get.isDarkMode
                      ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                      : CustomColor.primaryTextColor,
                ),
              ),
              verticalSpace(Dimensions.heightSize * 0.5),

              InputDropDown(
                itemsList: const ['Prepaid', 'Postpaid'],
                selectMethod: RxString(selectedMeterType.capitalize!),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedMeterType = value.toLowerCase();
                      meterVerified = false;
                    });
                  }
                },
              ),

              verticalSpace(Dimensions.heightSize),

              // Meter Number Input
              CustomTitleHeadingWidget(
                text: "Meter Number",
                style: CustomStyle.darkHeading4TextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Get.isDarkMode
                      ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                      : CustomColor.primaryTextColor,
                ),
              ),
              verticalSpace(Dimensions.heightSize * 0.5),

              PrimaryTextInputWidget(
                controller: widget.meterNumberController,
                labelText: "Meter Number",
              ),

              verticalSpace(Dimensions.heightSize * 0.5),

              // FIXED: Verify Button
              PrimaryButton(
                title: provider.isVerifying ? "Verifying..." : "Verify",
                onPressed: provider.isVerifying
                    ? () {}
                    : () async {
                        if (widget.meterNumberController.text.isEmpty) {
                          StatusScreen.show(
                            context: context,
                            subTitle: "Please enter meter number",
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          );
                          return;
                        }

                        if (selectedProvider.isEmpty) {
                          StatusScreen.show(
                            context: context,
                            subTitle: "Please select electricity provider",
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          );
                          return;
                        }

                        // Get provider key from selected provider name
                        String providerKey = provider
                            .electricityProviders.entries
                            .firstWhere(
                                (entry) => entry.value == selectedProvider)
                            .key;

                        bool success = await provider.verifyMeterNumber(
                          meterNumber: widget.meterNumberController.text,
                          serviceCategoryId: providerKey,
                          meterType: selectedMeterType,
                        );

                        if (success) {
                          setState(() {
                            meterVerified = true;
                          });
                          StatusScreen.show(
                            context: context,
                            subTitle: "Meter verified successfully",
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          );
                        } else {
                          StatusScreen.show(
                            context: context,
                            subTitle: "Failed to verify meter",
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          );
                        }
                      },
                fontWeight: FontWeight.w600,
              ),

              // Customer Details (shown after verification)
              if (meterVerified &&
                  provider.meterVerificationData.isNotEmpty) ...[
                verticalSpace(Dimensions.heightSize),
                Container(
                  padding: EdgeInsets.all(Dimensions.paddingSize),
                  decoration: BoxDecoration(
                    color: Get.isDarkMode
                        ? CustomColor.primaryDarkScaffoldBackgroundColor
                        : CustomColor.whiteColor,
                    borderRadius: BorderRadius.circular(Dimensions.radius),
                    border: Border.all(
                      color: CustomColor.primaryLightColor.withOpacity(0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Customer Details",
                        style: CustomStyle.darkHeading4TextStyle.copyWith(
                          fontWeight: FontWeight.w600,
                          color: CustomColor.primaryLightColor,
                        ),
                      ),
                      verticalSpace(Dimensions.heightSize * 0.5),
                      _buildDetailRow(
                          "Customer Name",
                          provider.meterVerificationData['Customer_Name'] ??
                              'N/A'),
                      _buildDetailRow(
                          "Account Number",
                          provider.meterVerificationData['Account_Number'] ??
                              'N/A'),
                      _buildDetailRow(
                          "Meter Type",
                          provider.meterVerificationData['Meter_Type'] ??
                              'N/A'),
                      _buildDetailRow("Address",
                          provider.meterVerificationData['Address'] ?? 'N/A'),
                      _buildDetailRow("District",
                          provider.meterVerificationData['District'] ?? 'N/A'),
                      if (provider.meterVerificationData['Outstanding'] != null)
                        _buildDetailRow("Outstanding",
                            "₦${provider.meterVerificationData['Outstanding'].toString()}"),
                    ],
                  ),
                ),
              ],

              verticalSpace(Dimensions.heightSize),

              // Amount Input
              CustomTitleHeadingWidget(
                text: "Amount",
                style: CustomStyle.darkHeading4TextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Get.isDarkMode
                      ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                      : CustomColor.primaryTextColor,
                ),
              ),
              verticalSpace(Dimensions.heightSize * 0.5),

              PrimaryTextInputWidget(
                controller: widget.amountController,
                labelText: "Amount",
              ),

              verticalSpace(Dimensions.heightSize * 1.5),

              // FIXED: Pay Bill Button
              PrimaryButton(
                title: provider.isPaying ? "Processing..." : "Pay Bill",
                onPressed: provider.isPaying
                    ? () {}
                    : () async {
                        if (widget.meterNumberController.text.isEmpty) {
                          StatusScreen.show(
                            context: context,
                            subTitle: "Please enter meter number",
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          );
                          return;
                        }

                        if (widget.amountController.text.isEmpty) {
                          StatusScreen.show(
                            context: context,
                            subTitle: "Please enter amount",
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          );
                          return;
                        }

                        if (!meterVerified) {
                          StatusScreen.show(
                            context: context,
                            subTitle: "Please verify meter number first",
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          );
                          return;
                        }

                        // Get provider key from selected provider name
                        String providerKey = provider
                            .electricityProviders.entries
                            .firstWhere(
                                (entry) => entry.value == selectedProvider)
                            .key;

                        bool success = await provider.payElectricityBill(
                          serviceCategoryId: providerKey,
                          amount: widget.amountController.text,
                          meterNumber: widget.meterNumberController.text,
                          vendType: selectedMeterType,
                        );

                        if (success) {
                          StatusScreen.show(
                            context: context,
                            subTitle: "Bill payment successful",
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          );

                          // Clear form after successful payment
                          widget.meterNumberController.clear();
                          widget.amountController.clear();
                          setState(() {
                            meterVerified = false;
                            selectedProvider = '';
                          });
                        } else {
                          StatusScreen.show(
                            context: context,
                            subTitle: "Payment failed",
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          );
                        }
                      },
              ),

              verticalSpace(Dimensions.heightSize * 2),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: Dimensions.heightSize * 0.3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              "$label:",
              style: CustomStyle.darkHeading5TextStyle.copyWith(
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor.withOpacity(0.7),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: CustomStyle.darkHeading5TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor
                    : CustomColor.primaryTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
