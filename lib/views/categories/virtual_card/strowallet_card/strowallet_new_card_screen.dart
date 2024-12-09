import '../../../../backend/model/wallets/wallets_model.dart';
import '../../../../backend/utils/custom_loading_api.dart';
import '../../../../backend/utils/custom_snackbar.dart';
import '../../../../controller/categories/virtual_card/strowallet_card/strowallelt_info_controller.dart';
import '../../../../custom_assets/assets.gen.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/appbar/appbar_widget.dart';
import '../../../../widgets/inputs/custom_input_with_drop_down.dart';
import '../../../../widgets/others/limit_widget.dart';
import '../../../../widgets/others/strowallet_flipcard.dart';
import '../../../../widgets/payment_link/custom_drop_down.dart';

class CrateStrowalletScreen extends StatelessWidget {
  CrateStrowalletScreen({super.key});
  final controller = Get.put(VirtualStrowalletCardController());
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(text: Strings.createCard),
      body: Obx(
        () => controller.isLoading || controller.isBuyCardLoading
            ? const CustomLoadingAPI()
            : _bodyWidget(context),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize * 0.7),
      children: [
        _imageWidget(context),
        _amountFields(context),
        _chargeAndFee(context),
        _inputWidget(context),
        _buttonWidget(context),
      ],
    );
  }

  _imageWidget(BuildContext context) {
    return StrowalletFlipCardWidget(
      title: Strings.visa,
      availableBalance: Strings.cardHolder,
      cardNumber: 'xxxx xxxx xxxx xxxx',
      expiryDate: 'xx/xx',
      balance: 'xx',
      validAt: 'xx',
      cvv: 'xxx',
      logo: Assets.logo.appLauncher.path,
      isNetworkImage: false,
    );
  }

  _amountFields(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.paddingSize),
      child: Column(
        children: [
          PrimaryInputWidget(
            keyboardType: TextInputType.text,
            hint: Strings.enterCardHolderName,
            label: Strings.cardHolderName,
            controller: controller.cardHolderNameController,
          ),
          verticalSpace(Dimensions.marginBetweenInputBox),
          Container(
            margin: EdgeInsets.only(top: Dimensions.paddingSize),
            child: CustomInputWithDropDown(
              controller: controller.fundAmountController,
              hint: Strings.zero00,
              label: Strings.amount,
              selectedItem: controller.selectedSupportedCurrency,
              itemList: controller.supportedCurrencyList,
              displayItem: (item) => item.code,
              onDropChanged: (value) {
                controller.selectedSupportedCurrency.value = value;
                // controller.updateLimit();
                // controller.calculation();
              },
              onFieldChanged: (value) {
                // controller.calculation();
              },
            ),
          ),
          verticalSpace(Dimensions.marginBetweenInputBox),
          _fromWallet(context),
        ],
      ),
    );
  }

  _chargeAndFee(BuildContext context) {
    return Obx(
      () => Padding(
        padding: EdgeInsets.only(
          top: Dimensions.paddingVerticalSize * 0.4,
          bottom: Dimensions.paddingVerticalSize * 0.4,
        ),
        child: LimitWidget(
          fee:
              '${controller.totalCharge.value.toStringAsFixed(4)} ${controller.selectMainWallet.value!.currency.code}',
          limit:
              '${controller.limitMin} - ${controller.limitMax} ${controller.selectedSupportedCurrency.value!.code}',
        ),
      ),
    );
  }

  _inputWidget(BuildContext context) {
    return Visibility(
      visible: controller.strowalletCardModel.data.user.strowalletCustomer == ""
          ? true
          : false,
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: crossStart,
          children: [
            Row(
              children: [
                Expanded(
                  child: PrimaryInputWidget(
                    hint: Strings.enterFirstName,
                    label: Strings.firstName,
                    controller: controller.firstNameController,
                  ),
                ),
                horizontalSpace(Dimensions.widthSize),
                Expanded(
                  child: PrimaryInputWidget(
                    hint: Strings.enterLastName,
                    label: Strings.lastName,
                    controller: controller.lastNameController,
                  ),
                ),
              ],
            ),
            verticalSpace(Dimensions.heightSize),
            PrimaryInputWidget(
              keyboardType: TextInputType.number,
              hint: Strings.enterHouseNumber,
              label: Strings.houseNumber,
              controller: controller.houseNumberController,
            ),
            verticalSpace(Dimensions.heightSize),
            PrimaryInputWidget(
              keyboardType: TextInputType.emailAddress,
              hint: Strings.enterCustomerEmail,
              label: Strings.customerEmail,
              controller: controller.emailController,
            ),
            verticalSpace(Dimensions.heightSize),
            PrimaryInputWidget(
              keyboardType: TextInputType.number,
              hint: Strings.enterPhoneNumber,
              label: Strings.phoneNumber,
              controller: controller.phoneController,
            ),
            verticalSpace(Dimensions.heightSize),
            PrimaryInputWidget(
              // keyboardType: TextInputType.text,
              hint: Strings.enterDateOfBirth,
              label: Strings.dateOfBirth,
              controller: controller.dateOfBirthController,
            ),
            verticalSpace(Dimensions.heightSize),
            //passport
            PrimaryInputWidget(
              keyboardType: TextInputType.number,
              hint: Strings.enterPassport,
              label: Strings.passport,
              controller: controller.passportController,
            ),
            verticalSpace(Dimensions.heightSize),
            Row(
              children: [
                Expanded(
                  child: PrimaryInputWidget(
                    hint: Strings.line1,
                    label: Strings.line1,
                    controller: controller.lineController,
                  ),
                ),
                horizontalSpace(Dimensions.widthSize),
                Expanded(
                  child: PrimaryInputWidget(
                    // keyboardType: TextInputType.text,
                    hint: Strings.enterZipCode,
                    label: Strings.zipCode,
                    controller: controller.zipcodeController,
                  ),
                ),
              ],
            ),
            verticalSpace(Dimensions.heightSize),
          ],
        ),
      ),
    );
  }

  _buttonWidget(BuildContext context) {
    var data = controller.strowalletCardModel.data.cardCharge;
    return Container(
      margin: EdgeInsets.only(
          top: Dimensions.paddingSize * 1.4,
          bottom: Dimensions.paddingSize * 4.8),
      child: Obx(
        () => controller.isBuyCardLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.confirm,
                onPressed: () {
                  double amount =
                      double.parse(controller.fundAmountController.text);
                  if (data.minLimit >= amount && data.maxLimit >= amount) {
                    controller.buyCardProcess(context);
                  } else {
                    CustomSnackBar.error(Strings.pleaseFollowTheLimit);
                  }
                },
                borderColor: CustomColor.primaryLightColor,
                buttonColor: CustomColor.primaryLightColor,
              ),
      ),
    );
  }

  _fromWallet(BuildContext context) {
    return Obx(
      () => CustomDropDown<MainUserWallet>(
        dropDownHeight: Dimensions.inputBoxHeight * 0.9,
        items: controller.walletsList,
        title: Strings.fromWallet,
        hint: controller.selectMainWallet.value!.title,
        onChanged: (value) {
          controller.selectMainWallet.value = value!;
        },
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.paddingHorizontalSize * 0.25,
        ),
        titleTextColor: CustomColor.primaryLightTextColor,
        borderEnable: true,
        dropDownFieldColor: Colors.transparent,
        dropDownIconColor: CustomColor.primaryLightTextColor,
      ),
    );
  }
}
