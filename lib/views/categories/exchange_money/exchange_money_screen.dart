import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/utils/basic_screen_imports.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/widgets/admob/native_ad_widget.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';

import '../../../controller/categories/money_exchange/money_exchange_controller.dart';
import '../../../widgets/inputs/exchange_money_input.dart';
import '../../../widgets/others/limit_widget.dart';

class ExchangeMoneyScreen extends StatelessWidget {
  ExchangeMoneyScreen({super.key});

  final controller = Get.put(MoneyExchangeController());
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: Strings.moneyExchange),
        body: Obx(
          () => controller.isLoading
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    int precision = controller.selectFromWallet.value!.currency.type == 'FIAT'
        ? LocalStorages.getFiatPrecision()
        : LocalStorages.getCryptoPrecision();
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize * 0.9),
      physics: const BouncingScrollPhysics(),
      children: [
        _inputWidget(context),
        Obx(
          () {
            return LimitWidget(
              fee:
                  '${controller.totalFee.value.toStringAsFixed(precision)} ${controller.selectFromWallet.value!.currency.code}',
              limit:
                  '${controller.limitMin.value.toStringAsFixed(precision)} - ${controller.limitMax.value.toStringAsFixed(precision)} ${controller.selectFromWallet.value!.currency.code}',
            );
          },
        ),
        _buttonWidget(context),
        NativeAdWidget(),
      ],
    );
  }

  _inputWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 1.6),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            ExchangeMoneyInputWithDropdown(
              controller: controller.exchangeFromAmountController,
              hint: Strings.enterAmount,
              label: Strings.exchangeFrom,
              selectWallet: controller.selectFromWallet,
            ),
            verticalSpace(Dimensions.heightSize),
            ExchangeMoneyInputWithDropdown(
              controller: controller.exchangeToAmountController,
              hint: Strings.zero00,
              label: Strings.exchangeTo,
              selectWallet: controller.selectToWallet,
            ),
          ],
        ),
      ),
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: Dimensions.marginSizeVertical * 1, //down from 4 to 1
        bottom: Dimensions.marginSizeVertical,
      ),
      child: Obx(
        () => controller.isMoneyExchangeLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.moneyExchange,
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    Get.toNamed(Routes.exchangeMoneyPreviewScreen);
                  }
                },
              ),
      ),
    );
  }
}
