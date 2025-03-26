// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qrpay/backend/model/categories/ngn_bll_model/billCountryModel.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/backend/utils/custom_snackbar.dart';
import 'package:qrpay/controller/wallets/wallets_controller.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/utils/size.dart';
import 'package:qrpay/views/categories/pdf/pdf_receipt_service.dart';
import 'package:qrpay/widgets/admob/banner_ad_widget.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/widgets/buttons/primary_button.dart';
import 'package:qrpay/widgets/dropdown/custom_bundle_dropdown.dart';
import 'package:qrpay/widgets/dropdown/custom_data_dropdown.dart';
import 'package:qrpay/widgets/dropdown/custom_mainwallets_input_drop_down.dart';
import 'package:qrpay/widgets/dropdown/custom_pacage_dropdown.dart';
import 'package:qrpay/widgets/dropdown/custom_tv_dropdown.dart';
import 'package:qrpay/widgets/dropdown/input_dropdown.dart';
import 'package:qrpay/widgets/inputs/primary_input_filed.dart';
import 'package:qrpay/widgets/others/limit_widget.dart';

import '../../../backend/local_storage/local_storage.dart';
import '../../../backend/model/wallets/wallets_model.dart';
import '../../../controller/categories/bill_pay/bill_pay_controller.dart';
import '../../../language/english.dart';
import '../../../merchantlib/widgets/others/custom_loading.dart';
import '../../../routes/routes.dart';
import '../../../utils/custom_color.dart';
import '../../../utils/custom_style.dart';
import '../../../widgets/dropdown/custom_country_dropdown.dart';
import '../../../widgets/dropdown/custom_input_drop_down.dart';
import '../../../widgets/dropdown/custom_ngn_bll_dropdown.dart';
import '../../../widgets/inputs/primary_text_input_widget.dart';
import '../../../widgets/others/congratulation_widget.dart';
import '../../../widgets/text_labels/custom_title_heading_widget.dart';

class BillPayScreen extends StatefulWidget {
  const BillPayScreen({super.key});

  @override
  State<BillPayScreen> createState() => _BillPayScreenState();
}

class _BillPayScreenState extends State<BillPayScreen> {
  BillPayController controller = Get.put(BillPayController());
  late final WalletsController walletsController;
  PdfReceiptService receiptService = PdfReceiptService();

  Rx<MainUserWallet?>? selectedWallet;
  String selectedCountry = '';

  @override
  void initState() {
    super.initState();
    selectedWallet = null;
    selectedCountry = 'Nigeria';

    walletsController = Get.find<WalletsController>();
    controller.getBillCountryModelData();
    //controller.updateNgnBillPayInfoData();
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: Strings.billPay),
        body: Obx(
          () => (controller.isLoading)
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        final mainUserWallet = selectedWallet?.value;
        if (mainUserWallet != null) {
          await controller.updateBillPayInfoData();
        }
      },
      child: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.marginSizeHorizontal,
        ),
        children: [
          CustomTitleHeadingWidget(
            text: "Select Country",
            style: CustomStyle.darkHeading4TextStyle.copyWith(
              fontWeight: FontWeight.w600,
              color: Get.isDarkMode
                  ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                  : CustomColor.primaryTextColor,
            ),
          ),
          verticalSpace(Dimensions.heightSize * 0.5),
          CustomCountryDropDown(
            itemsList: controller.billCountryModelData?.data ?? <Country>[],
            selectMethod: RxString(selectedCountry ?? ""),
            onChanged: ((value) async {
              if (value != null) {
                if (value.name == 'Nigeria') {
                  //  await controller.updateNgnBillPayInfoData();
                } else {
                  await controller.updateBillPayInfoData();
                }

                setState(() {
                  selectedCountry = value.name ?? '';
                  selectedWallet = null;
                });
              }
            }),
          ),
          verticalSpace(Dimensions.heightSize * 0.5),
          selectedCountry == 'Nigeria'
              ? CustomTitleHeadingWidget(
                  text: Strings.billType.tr,
                  style: CustomStyle.darkHeading4TextStyle.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Get.isDarkMode
                        ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                        : CustomColor.primaryTextColor,
                  ),
                )
              : SizedBox(),
          verticalSpace(Dimensions.heightSize * 0.5),
          selectedCountry == 'Nigeria'
              ? InputDropDown(
                  itemsList: ['TV Subscription', "Data", "Electricity"],
                  selectMethod: controller.billTypeSelected,
                  onChanged: ((vd) {
                    final billType = vd;
                    if (billType != null) {
                      controller.billTypeSelected.value = vd!;
                      billType == 'TV Subscription'
                          ? controller.updateNgnTVInfoData()
                          : billType == 'Data'
                              ? controller.updateNgnDataInfoData()
                              : controller.updateNgnBillPayInfoData();
                    } else {}
                  }),
                )
              : SizedBox(),
          selectedCountry == 'Nigeria' && selectedWallet == null
              ? NgnBillPayListWidget(
                  selectedCountry: selectedCountry, context: context)
              : SizedBox(),
          verticalSpace(Dimensions.heightSize * 0.5),
          selectedCountry != 'Nigeria'
              ? CustomTitleHeadingWidget(
                  text: "Select Wallet",
                  style: CustomStyle.darkHeading4TextStyle.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Get.isDarkMode
                        ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                        : CustomColor.primaryTextColor,
                  ),
                )
              : SizedBox(),
          verticalSpace(Dimensions.heightSize * 0.5),
          selectedCountry != 'Nigeria'
              ? CustomMainWalletDropDown(
                  itemsList:
                      walletsController.walletsInfoModel.data?.userWallets ??
                          <MainUserWallet>[],
                  selectMethod: RxString(selectedWallet?.value?.title ?? " "),
                  onChanged: ((value) async {
                    if (value != null) {
                      final mainUserWallet = value;
                      print(value);
                      await controller.updateBillPayInfoData();
                      setState(() {
                        selectedWallet = Rx<MainUserWallet>(mainUserWallet);
                      });
                    }
                  }),
                )
              : SizedBox(),
          selectedCountry != 'Nigeria' && selectedWallet != null
              ? BillPayListWidget(selectedWallet: selectedWallet)
              : SizedBox(),
        ],
      ),
    );
  }

  Visibility NgnBillPayListWidget(
      {String? selectedCountry, required BuildContext context}) {
    final BillPayController controller = Get.put(BillPayController());

    return Visibility(
      visible: selectedCountry != null,
      child: Column(
        children: [
          _inputWidget(context),
          _buttonWidget(context),
          const BannerAdWidget(),
        ],
      ),
    );
  }

  // Drop down input, bill number input ,and amount input
  _inputWidget(BuildContext context) {
    int precision = LocalStorages.getFiatPrecision();
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 0.4),
      child: Column(
        crossAxisAlignment: crossStart,
        children: [
          if (selectedCountry != null &&
              controller.billTypeSelected.value != '') ...[
            CustomTitleHeadingWidget(
              text: 'Provider',
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            //   verticalSpace(Dimensions.heightSize * 0.5),
            if (controller.billTypeSelected.value == 'TV Subscription') ...[
              CustomTvDropDown(
                itemsList: controller.tvInfoModel.data!,
                selectMethod: controller.billMethodselected,
                onChanged: ((vd) {
                  final providerType = vd;
                  if (providerType != null) {
                    controller.billMethodselected.value = providerType.name!;
                    controller.serv.value = providerType.sId!;
                    controller.selectNgnTv();
                  }
                }),
              ),
              verticalSpace(Dimensions.heightSize),
              controller.selectTvData == null
                  ? SizedBox()
                  : CustomTitleHeadingWidget(
                      text: 'Package',
                      style: CustomStyle.darkHeading4TextStyle.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Get.isDarkMode
                            ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                            : CustomColor.primaryTextColor,
                      ),
                    ),
              verticalSpace(Dimensions.heightSize * 0.5),
              controller.selectTvData == null
                  ? SizedBox()
                  : CustomPackageDropDown(
                      itemsList: controller.selectTvData!.data!,
                      selectMethod: controller.billBundleselected,
                      onChanged: ((vd) {
                        final package = vd;
                        if (package != null) {
                          controller.billBundleselected.value =
                              package.bundleCode!;
                          controller.code.value = package.bundleCode!;
                          controller.amountController.text =
                              package.amount.toString();
                        }
                      }),
                    ),
              verticalSpace(Dimensions.heightSize),
              PrimaryInputWidget(
                  controller: controller.cardNumberController,
                  hint: "enter Card Number".tr,
                  label: Strings.cardNumber,
                  keyboardType: TextInputType.number,
                  onFieldSubmitted: (v) {
                    controller.verfyNgnTVInfo().then((value) {
                      setState(() {
                        controller.cardName.value =
                            value?.data?.data?.name ?? '';
                        controller.cardSucess.value =
                            value?.data?.message ?? 'An error occurred';
                      });
                    });
                  }),
              Text(
                  "${controller.cardName.value}  ${controller.cardSucess.value}"),
              //  verticalSpace(Dimensions.heightSize),
              controller.isVerifyLoading
                  ? Padding(
                      padding: EdgeInsets.only(
                        top: Dimensions.paddingVerticalSize * 0.35,
                      ),
                      child: CustomSwitchLoading(
                        color: CustomColor.primaryDarkColor,
                      ),
                    )
                  : SizedBox(),
              //  verticalSpace(Dimensions.heightSize),
              PrimaryTextInputWidget(
                controller: controller.amountController,
                hint: Strings.zero00,
                readOnly: true,
                labelText: Strings.amount,
                onChanged: (v) {
                  controller.exchangeRateUpdate();
                  controller.getAutomaticFee();
                  controller.getFee(rate: controller.rate.value);
                },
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
              Obx(
                () {
                  return controller.isAutomatic.value
                      ? LimitWidget(
                          fee:
                              '${controller.automaticTotalFee.value.toStringAsFixed(precision)} NGN',
                          limit:
                              '${controller.automaticLimitMin.value.toStringAsFixed(precision)} - ${controller.automaticLimitMax.value.toStringAsFixed(precision)} NGN')
                      : LimitWidget(
                          fee:
                              '${controller.totalFee.value.toStringAsFixed(precision)} NGN',
                          limit:
                              '${controller.manualLimitMin.value.toStringAsFixed(precision)} - ${controller.manualLimitMax.value.toStringAsFixed(precision)} NGN',
                        );
                },
              ),
            ] else if (controller.billTypeSelected.value == 'Data') ...[
              CustomDataDropDown(
                itemsList: controller.dataInfoModel.data!.data!,
                selectMethod: controller.billMethodselected,
                onChanged: ((vd) {
                  final providerType = vd;
                  if (providerType != null) {
                    controller.billMethodselected.value = providerType.name!;
                    controller.serv.value = providerType.sId!;
                    controller.selectNgnData();
                  }
                }),
              ),
              verticalSpace(Dimensions.heightSize),
              controller.selectDataModel == null
                  ? SizedBox()
                  : CustomTitleHeadingWidget(
                      text: 'Bundle Plan',
                      style: CustomStyle.darkHeading4TextStyle.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Get.isDarkMode
                            ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                            : CustomColor.primaryTextColor,
                      ),
                    ),
              verticalSpace(Dimensions.heightSize * 0.5),
              controller.selectDataModel == null
                  ? SizedBox()
                  : CustomBundleDropDown(
                      itemsList: controller.selectDataModel!.data!,
                      selectMethod: controller.billBundleselected,
                      onChanged: ((vd) {
                        final bundle = vd;
                        if (bundle != null) {
                          controller.billBundleselected.value =
                              bundle.bundleCode!;
                          controller.code.value = bundle.bundleCode!;
                          controller.amountController.text = bundle.amount!;
                        }
                      }),
                    ),
              verticalSpace(Dimensions.heightSize),
              PrimaryInputWidget(
                controller: controller.phoneNumberController,
                hint: Strings.enterPhoneNumber.tr,
                label: Strings.phoneNumber,
              ),
              verticalSpace(Dimensions.heightSize),
              PrimaryTextInputWidget(
                controller: controller.amountController,
                hint: Strings.zero00,
                readOnly: true,
                labelText: Strings.amount,
                onChanged: (v) {
                  controller.exchangeRateUpdate();
                  controller.getAutomaticFee();
                  controller.getFee(rate: controller.rate.value);
                },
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
              Obx(
                () {
                  return controller.isAutomatic.value
                      ? LimitWidget(
                          fee:
                              '${controller.automaticTotalFee.value.toStringAsFixed(precision)} NGN',
                          limit:
                              '${controller.automaticLimitMin.value.toStringAsFixed(precision)} - ${controller.automaticLimitMax.value.toStringAsFixed(precision)} NGN')
                      : LimitWidget(
                          fee:
                              '${controller.totalFee.value.toStringAsFixed(precision)} NGN',
                          limit:
                              '${controller.manualLimitMin.value.toStringAsFixed(precision)} - ${controller.manualLimitMax.value.toStringAsFixed(precision)} NGN',
                        );
                },
              ),
            ] else if (controller.billTypeSelected.value == 'Electricity') ...[
              CustomNgnBillDropDown(
                itemsList: controller.ngnBillPayInfoData!.data!,
                selectMethod: controller.billMethodselected,
                onChanged: ((vd) {
                  final providerType = vd;
                  if (providerType != null) {
                    controller.billMethodselected.value = providerType.name!;
                    controller.serv.value = providerType.sId!;
                  }
                }),
              ),
              verticalSpace(Dimensions.heightSize),
              _billMonthWidget(context),
              PrimaryInputWidget(
                  controller: controller.meterNumberController,
                  hint: Strings.enterMeterNumber.tr,
                  label: Strings.meterNumber,
                  onFieldSubmitted: (v) {
                    controller.billNumberController.text = v;
                    controller.verifyMeterApiProcess(context).then((value) {
                      setState(() {
                        controller.cardName.value =
                            value?.data?.data?.name ?? '';
                        controller.cardSucess.value =
                            value?.data?.message ?? 'An error occurred';
                      });
                    });
                  }),
              controller.isVerifyLoading
                  ? Padding(
                      padding: EdgeInsets.only(
                        top: Dimensions.paddingVerticalSize * 0.35,
                      ),
                      child: CustomSwitchLoading(
                        color: CustomColor.primaryDarkColor,
                      ),
                    )
                  : SizedBox(),
              verticalSpace(Dimensions.heightSize),
              controller.verifyMeterModel != null ? Container(
                width: double.infinity,
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  //  color: Colors.white,
                    border: Border.all(color:  CustomColor.primaryDarkColor, width: 1.9),
                    borderRadius: BorderRadius.circular(5)
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTitleHeadingWidget(
                      text: "Confirm your meter details below".tr,
                      style: CustomStyle.darkHeading4TextStyle.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Get.isDarkMode
                            ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                            : CustomColor.primaryTextColor,
                      ),
                    ),
                    verticalSpace(Dimensions.heightSize),
                    Text(controller.cardSucess.value),
                    verticalSpace(Dimensions.heightSize),
                    Text("Name: ${controller.verifyMeterModel?.data?.data?.name}"),
                    verticalSpace(Dimensions.heightSize),
                    Text("Token: ${controller.verifyMeterModel?.data?.data?.meterNo}"),
                    verticalSpace(Dimensions.heightSize),
                    Text("Min amount: ${controller.verifyMeterModel?.data?.data?.minVendAmount}"),
                    verticalSpace(Dimensions.heightSize),
                    Text("Max amount: ${controller.verifyMeterModel?.data?.data?.maxVendAmount}"),
                    verticalSpace(Dimensions.heightSize),
                    Text("Owner address: ${controller.verifyMeterModel?.data?.data?.address}"),


                  ],
                ),
              ) : SizedBox(),

              verticalSpace(Dimensions.heightSize),
              PrimaryTextInputWidget(
                controller: controller.amountController,
                hint: Strings.zero00,
                readOnly: false,
                labelText: Strings.amount,
                onChanged: (v) {
                  controller.exchangeRateUpdate();
                  controller.getAutomaticFee();
                  controller.getFee(rate: controller.rate.value);
                },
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
              Obx(
                () {
                  return controller.isAutomatic.value
                      ? LimitWidget(
                          fee:
                              '${controller.automaticTotalFee.value.toStringAsFixed(precision)} NGN',
                          limit:
                              '${controller.automaticLimitMin.value.toStringAsFixed(precision)} - ${controller.automaticLimitMax.value.toStringAsFixed(precision)} NGN')
                      : LimitWidget(
                          fee:
                              '${controller.totalFee.value.toStringAsFixed(precision)} NGN',
                          limit:
                              '${controller.manualLimitMin.value.toStringAsFixed(precision)} - ${controller.manualLimitMax.value.toStringAsFixed(precision)} NGN',
                        );
                },
              ),
            ]
          ]
        ],
      ),
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
        margin: EdgeInsets.symmetric(
          vertical: Dimensions.marginSizeVertical * 2,
        ),
        child: Obx(
          () => controller.isInsertLoading.value
              ? const CustomLoadingAPI()
              : PrimaryButton(
                  title: Strings.payBill.tr,
                  onPressed: () async {
                    controller.billTypeSelected.value == 'TV Subscription'
                        ? controller.payNgnTV().then(
                              (value) => StatusScreen.show(
                                context: context,
                                subTitle: Strings.yourTopUpSuccess.tr,
                                onPressed: () {
                                  Get.offAllNamed(Routes.bottomNavBarScreen);
                                },
                                showrecept: true,
                                download: () async {
                                  final receipt =
                                      await receiptService.downloadTvReceipt(
                                          controller.billResponseModel);
                                  receiptService.saveReceipt(
                                      'ZerthPay_${controller.billResponseModel.data.billData?.metaData?.receiptNo}',
                                      receipt);
                                },
                              ),
                            )
                        : controller.billTypeSelected.value == 'Data'
                            ? controller.payNgnData().then(
                                  (value) => StatusScreen.show(
                                    context: context,
                                    subTitle: Strings.yourTopUpSuccess.tr,
                                    onPressed: () {
                                      Get.offAllNamed(
                                          Routes.bottomNavBarScreen);
                                    },
                                    showrecept: true,
                                    download: () async {
                                      final receipt = await receiptService
                                          .downloadTvReceipt(
                                              controller.billResponseModel);
                                      receiptService.saveReceipt(
                                          'ZerthPay_${controller.billResponseModel.data.billData?.metaData?.receiptNo}',
                                          receipt);
                                    },
                                  ),
                                )
                            : controller
                                .ngnBillPayApiProcess(
                                  context: context,
                                  amount: controller.amountController.text,
                                  billNumber:
                                      controller.billNumberController.text,
                                )
                                .then((value) =>
                                        Get.dialog(_bllSuccessDalog(context))
                                    // onPressed: () {
                                    //
                                    //  },
                                    );
                  },
                ),
        ));
  }

  _billMonthWidget(BuildContext context) {
    return Column(
      crossAxisAlignment: crossStart,
      children: [
        CustomTitleHeadingWidget(
          text: Strings.billMonths.tr,
          style: CustomStyle.darkHeading4TextStyle.copyWith(
            fontWeight: FontWeight.w600,
            color: Get.isDarkMode
                ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                : CustomColor.primaryTextColor,
          ),
        ),
        verticalSpace(Dimensions.heightSize * 0.5),
        InputDropDown(
          itemsList: [
            'January',
            'February',
            'March',
            'April',
            'May',
            'June',
            'July',
            'August',
            'September',
            'October',
            'November',
            'December'
          ],
          selectMethod: controller.selectedBillMonths,
          onChanged: ((v) => controller.selectedBillMonths.value = v!),
        ),
        verticalSpace(Dimensions.heightSize),
      ],
    );
  }

  Widget _bllSuccessDalog(BuildContext context) {
    return Material(
      color: Colors.black.withOpacity(0.5),
      child: Center(
        child: Container(
          height: 450,
          width: 300,
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(10)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text('Utility bill payment Details',
                      style: GoogleFonts.inter(
                        color: CustomColor.blackColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      )),
                ),
                verticalSpace(Dimensions.heightSize * 0.4),
                Center(
                  child: Text('Copy and Save token for future reference',
                      style: GoogleFonts.inter(
                        color: CustomColor.blackColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      )),
                ),
                verticalSpace(Dimensions.heightSize * 0.9),
                Text(
                    'Status: ${controller.billResponseModel.data.billData?.status}',
                    style: GoogleFonts.inter(
                      color: CustomColor.blackColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    )),
                verticalSpace(Dimensions.heightSize * 0.6),
                Text(
                    'Reference number: ${controller.billResponseModel.data.billData?.reference}',
                    style: GoogleFonts.inter(
                      color: CustomColor.blackColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    )),
                verticalSpace(Dimensions.heightSize * 0.6),
                Text(
                    'Amount Paid: ${controller.billResponseModel.data.billData?.metaData?.totalAmountPaid}',
                    style: GoogleFonts.inter(
                      color: CustomColor.blackColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    )),
                verticalSpace(Dimensions.heightSize * 0.6),
                Text(
                    'Units: ${controller.billResponseModel.data.billData?.metaData?.units}',
                    style: GoogleFonts.inter(
                      color: CustomColor.blackColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    )),
                verticalSpace(Dimensions.heightSize * 0.6),
                Text(
                    'Receipt Number: ${controller.billResponseModel.data.billData?.metaData?.receiptNo}',
                    style: GoogleFonts.inter(
                      color: CustomColor.blackColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    )),
                verticalSpace(Dimensions.heightSize * 0.6),
                InkWell(
                  onTap: () {
                    Clipboard.setData(ClipboardData(
                            text: controller.billResponseModel.data.billData
                                    ?.metaData?.token ??
                                ''))
                        .then(
                      (value) => CustomSnackBar.success(
                        'Copied',
                      ),
                    );
                  },
                  child: Text(
                      'Token: ${controller.billResponseModel.data.billData?.metaData?.token}',
                      style: GoogleFonts.inter(
                        color: CustomColor.blackColor,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      )),
                ),
                verticalSpace(Dimensions.heightSize * 5),
                Center(
                  child: Row(
                    children: [
                      ElevatedButton(
                        onPressed: () async {
                          final receipt = await receiptService
                              .downloadEleReceipt(controller.billResponseModel);
                          receiptService.saveReceipt(
                              'ZerthPay_${controller.billResponseModel.data.billData?.metaData?.receiptNo}',
                              receipt);
                        },
                        style: ElevatedButton.styleFrom(
                          foregroundColor: CustomColor.whiteColor,
                          backgroundColor: CustomColor.primaryLightColor,
                        ),
                        child: const Text("Download Receipt"),
                      ),
                      ElevatedButton(
                        onPressed: () async {
                          Get.offAllNamed(Routes.bottomNavBarScreen);
                        },
                        style: ElevatedButton.styleFrom(
                          foregroundColor: CustomColor.whiteColor,
                          backgroundColor: CustomColor.primaryLightColor,
                        ),
                        child: const Text("Go to Dashboard"),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BillPayListWidget extends StatelessWidget {
  BillPayListWidget({
    super.key,
    required this.selectedWallet,
  });

  final Rx<MainUserWallet?>? selectedWallet;
  final BillPayController controller = Get.find<BillPayController>();

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: selectedWallet != null,
      child: Column(
        children: [
          _inputWidget(context),
          _buttonWidget(context),
          const BannerAdWidget(),
        ],
      ),
    );
  }

  // Drop down input, bill number input ,and amount input
  _inputWidget(BuildContext context) {
    int precision = controller.selectMainWallet.value?.currency.type == 'FIAT'
        ? LocalStorages.getFiatPrecision()
        : LocalStorages.getCryptoPrecision();
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 0.8),
      child: Column(
        crossAxisAlignment: crossStart,
        children: [
          if (selectedWallet != null) ...[
            CustomTitleHeadingWidget(
              text: Strings.billType.tr,
              style: CustomStyle.darkHeading4TextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                    : CustomColor.primaryTextColor,
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.5),
            CustomInputDropDown(
              itemsList: controller.billList,
              selectMethod: controller.billMethodselected,
              onChanged: ((vd) {
                final billType = vd;
                if (billType != null) {
                  controller.billMethodselected.value = billType.name!;
                  controller.automaticCharge.value =
                      billType.localTransactionFee!;
                  controller.automaticMin.value =
                      billType.minLocalTransactionAmount!;
                  controller.automaticMax.value =
                      billType.maxLocalTransactionAmount!;
                  // Rate & currency get
                  controller.automaticRate.value =
                      billType.receiverCurrencyRate!;
                  controller.automaticSelectedCurrency.value =
                      billType.receiverCurrencyCode!;
                  controller.getExchangeRate(r: billType.receiverCurrencyRate);
                  if (billType.itemType == "AUTOMATIC") {
                    controller.isAutomatic.value = true;
                    controller.exchangeRateUpdate();
                    controller.getAutomaticFee();
                  } else {
                    controller.isAutomatic.value = false;
                    controller.getFee(rate: controller.rate.value);
                  }
                }
              }),
            ),
            verticalSpace(Dimensions.heightSize),
            _billMonthWidget(context),
            //bill number input
            PrimaryInputWidget(
              controller: controller.billNumberController,
              hint: Strings.enterBillNumber.tr,
              label: Strings.billNumber,
            ),
            verticalSpace(Dimensions.heightSize),

            PrimaryTextInputWidget(
              controller: controller.amountController,
              hint: Strings.zero00,
              labelText: Strings.amount,
              onChanged: (v) {
                if (controller.isAutomatic.value) {
                  controller.exchangeRateUpdate();
                  controller.getAutomaticFee();
                } else {
                  controller.getFee(rate: controller.rate.value);
                }
              },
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
                child: Obx(
                  () => DropdownButton<MainUserWallet>(
                    hint: Text(
                      controller.selectMainWallet.value?.currency.code ?? 'NGN',
                      style: GoogleFonts.inter(
                        color: CustomColor.whiteColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    iconEnabledColor: CustomColor.whiteColor,
                    iconSize: Dimensions.heightSize * 1.5,
                    dropdownColor: CustomColor.primaryLightColor,
                    underline: Container(),
                    items: controller.walletsList
                        .map<DropdownMenuItem<MainUserWallet>>(
                      (value) {
                        return DropdownMenuItem<MainUserWallet>(
                          value: value,
                          child: Text(
                            value.currency.code,
                            style: GoogleFonts.inter(
                              color: CustomColor.whiteColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      },
                    ).toList(),
                    onChanged: (MainUserWallet? value) {
                      controller.selectMainWallet.value = value!;
                      controller.rate.value = value.currency.rate;
                      controller.exchangeRateUpdate();
                      controller.getFee(rate: value.currency.rate);
                      controller.getAutomaticFee();
                    },
                  ),
                ),
              ),
            ),

            Obx(
              () {
                return controller.isAutomatic.value
                    ? LimitWidget(
                        fee:
                            '${controller.automaticTotalFee.value.toStringAsFixed(precision)} ${controller.selectMainWallet.value?.currency.code}',
                        limit:
                            '${controller.automaticLimitMin.value.toStringAsFixed(precision)} - ${controller.automaticLimitMax.value.toStringAsFixed(precision)} ${controller.selectMainWallet.value?.currency.code}')
                    : LimitWidget(
                        fee:
                            '${controller.totalFee.value.toStringAsFixed(precision)} ${controller.selectMainWallet.value?.currency.code}',
                        limit:
                            '${controller.manualLimitMin.value.toStringAsFixed(precision)} - ${controller.manualLimitMax.value.toStringAsFixed(precision)} ${controller.selectMainWallet.value?.currency.code}',
                      );
              },
            ),
          ]
        ],
      ),
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
        margin: EdgeInsets.symmetric(
          vertical: Dimensions.marginSizeVertical * 2,
        ),
        child: Obx(
          () => controller.isInsertLoading.value
              ? const CustomLoadingAPI()
              : PrimaryButton(
                  title: Strings.payBill.tr,
                  onPressed: () async {
                    controller.type.value = controller
                            .getType(controller.billMethodselected.value) ??
                        '';
                    controller
                        .billPayApiProcess(
                            amount: controller.amountController.text,
                            billNumber: controller.billNumberController.text,
                            type: controller.type.value)
                        .then(
                          (value) => StatusScreen.show(
                            context: context,
                            subTitle: Strings.yourBillPaySuccess.tr,
                            onPressed: () {
                              Get.offAllNamed(Routes.bottomNavBarScreen);
                            },
                          ),
                        );
                  },
                ),
        ));
  }

  _billMonthWidget(BuildContext context) {
    return Column(
      crossAxisAlignment: crossStart,
      children: [
        CustomTitleHeadingWidget(
          text: Strings.billMonths.tr,
          style: CustomStyle.darkHeading4TextStyle.copyWith(
            fontWeight: FontWeight.w600,
            color: Get.isDarkMode
                ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                : CustomColor.primaryTextColor,
          ),
        ),
        verticalSpace(Dimensions.heightSize * 0.5),
        InputDropDown(
          itemsList: controller.billMonthsList,
          selectMethod: controller.selectedBillMonths,
          onChanged: ((v) => controller.selectedBillMonths.value = v!),
        ),
        verticalSpace(Dimensions.heightSize),
      ],
    );
  }
}
