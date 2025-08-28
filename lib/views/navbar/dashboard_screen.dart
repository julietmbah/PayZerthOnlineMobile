import 'package:intl/intl.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/controller/navbar/dashboard_controller.dart';
import 'package:qrpay/custom_assets/assets.gen.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/utils/basic_screen_imports.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/views/cryptohomescreen.dart';
import 'package:qrpay/views/fcmb/fcmbdashboard.dart';
import 'package:qrpay/views/categories/transfer/transfer_options_screen.dart';
import 'package:qrpay/widgets/bottom_navbar/categorie_widget.dart';
import 'package:qrpay/widgets/others/custom_glass/custom_glass_widget.dart';

import '../../backend/model/bottom_navbar_model/dashboard_model.dart';
import '../../backend/utils/no_data_widget.dart';
import '../../widgets/bottom_navbar/transaction_history_widget.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  final controller = Get.find<DashBoardController>();

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        body: _bodyWidget(context),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return StreamBuilder<DashboardModel>(
      stream: controller.getDashboardDataStream(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Text(Strings.somethingWentWrong));
        }
        if (snapshot.hasData) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            controller.checkAndShowTutorial();
          });
          return Obx(() => Stack(
                children: [
                  ListView(
                    children: [
                      verticalSpace(Dimensions.heightSize * .5),
                      _walletsWidget(context),
                      verticalSpace(Dimensions.heightSize * .3),
                      _categoriesWidget(context),
                    ],
                  ),
                  _draggableSheet(context),
                  if (controller.showTutorial.value) _buildTutorialOverlay(context),
                ],
              ));
        }
        return const Align(
          alignment: Alignment.center,
          child: CustomLoadingAPI(),
        );
      },
    );
  }

  _draggableSheet(BuildContext context) {
    bool isTablet() {
      return MediaQuery.of(context).size.shortestSide >= 600;
    }

    return DraggableScrollableSheet(
      builder: (_, scrollController) {
        return _transactionWidget(context, scrollController);
      },
      initialChildSize: isTablet() ? 0.42 : 0.46,
      minChildSize: isTablet() ? 0.42 : 0.46,
      maxChildSize: 1,
    );
  }

  _categoriesWidget(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Dimensions.paddingSize * 0.6),
      decoration: BoxDecoration(
        color: Get.isDarkMode
            ? CustomColor.whiteColor.withOpacity(0.06)
            : CustomColor.whiteColor,
        borderRadius: BorderRadius.circular(Dimensions.radius * 1.4),
      ),
      margin: EdgeInsets.only(
        right: Dimensions.marginSizeVertical * 0.8,
        left: Dimensions.marginSizeVertical * 0.8,
      ),
      child: GridView.count(
        padding: const EdgeInsets.only(),
        physics: const NeverScrollableScrollPhysics(),
        scrollDirection: Axis.vertical,
        crossAxisCount: 4,
        crossAxisSpacing: 4.0,
        shrinkWrap: true,
        childAspectRatio: 0.8,
        children: List.generate(
            controller.categoriesData.length > 8
                ? 8
                : controller.categoriesData.length, (index) {
          if (controller.categoriesData.length > 8 && index == 7) {
            return CategoriesWidget(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  builder: (BuildContext context) {
                    return Padding(
                      padding: EdgeInsets.only(
                        left: Dimensions.marginSizeHorizontal,
                        right: Dimensions.marginSizeVertical,
                      ),
                      child: Column(
                        mainAxisSize: mainMin,
                        children: [
                          Container(
                            width: Dimensions.widthSize * 4.5,
                            height: Dimensions.heightSize * 0.55,
                            margin: EdgeInsets.only(
                              top: Dimensions.heightSize,
                              bottom: Dimensions.heightSize * 1.5,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                Dimensions.radius,
                              ),
                              color: Colors.grey.shade400,
                            ),
                          ),
                          GridView.count(
                            padding: const EdgeInsets.only(),
                            physics: const NeverScrollableScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            crossAxisCount: 4,
                            crossAxisSpacing: 4.0,
                            mainAxisSpacing: 10.0,
                            childAspectRatio: 0.8,
                            shrinkWrap: true,
                            children: List.generate(
                              controller.categoriesData.length - 7,
                              (index) {
                                final adjustedIndex = index + 7;
                                return CategoriesWidget(
                                  onTap: controller
                                      .categoriesData[adjustedIndex].onTap,
                                  icon: controller
                                      .categoriesData[adjustedIndex].icon,
                                  text: controller
                                      .categoriesData[adjustedIndex].text,
                                );
                              },
                            ),
                          ),
                          verticalSpace(Dimensions.heightSize)
                        ],
                      ),
                    );
                  },
                );
              },
              icon: Assets.icon.more,
              // text: Strings.more,
              text: "Bill Payment & More!",
            );
          }
          if (controller.categoriesData[index].text
              .toLowerCase()
              .contains("virtual")) {
            return CategoriesWidget(
              onTap: () async {
                showModalBottomSheet(
                  context: context,
                  builder: (BuildContext context) {
                    return Padding(
                      padding: EdgeInsets.only(
                        left: Dimensions.marginSizeHorizontal,
                        right: Dimensions.marginSizeVertical,
                      ),
                      child: Column(
                        mainAxisSize: mainMin,
                        children: [
                          Container(
                            width: Dimensions.widthSize * 4.5,
                            height: Dimensions.heightSize * 0.55,
                            margin: EdgeInsets.only(
                              top: Dimensions.heightSize,
                              bottom: Dimensions.heightSize * 1.5,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                Dimensions.radius,
                              ),
                              color: Colors.grey.shade400,
                            ),
                          ),
                          GridView.count(
                            padding: const EdgeInsets.only(),
                            physics: const NeverScrollableScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            crossAxisCount: 4,
                            crossAxisSpacing: 4.0,
                            mainAxisSpacing: 10.0,
                            childAspectRatio: 0.8,
                            shrinkWrap: true,
                            children: [
                              CategoriesWidget(
                                onTap: () async {
                                  Navigator.pop(context); //Remove bottomsheet
                                  
                                  showModalBottomSheet(
                                    context: context,
                                    shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                    ),
                                    builder: (BuildContext context) {
                                      return Padding(
                                        padding: const EdgeInsets.all(20),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              "Choose Account Type",
                                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                            ),
                                            const SizedBox(height: 20),
                                            GestureDetector(
                                              onTap: () {
                                                Navigator.pop(context);
                                                Navigator.of(context).push(MaterialPageRoute(
                                                    builder: (_) => const FCMBDashboardScreen()));
                                              },
                                              child: Container(
                                                padding: const EdgeInsets.all(16),
                                                margin: const EdgeInsets.only(bottom: 12),
                                                decoration: BoxDecoration(
                                                  border: Border.all(color: Colors.grey.shade300),
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: const Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "FCMB Wallet",
                                                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                                    ),
                                                    SizedBox(height: 4),
                                                    Text(
                                                      "Traditional bank account with FCMB. Access to full banking services and physical branches.",
                                                      style: TextStyle(fontSize: 14, color: Colors.grey),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                Navigator.pop(context);
                                                Get.toNamed(Routes.bankAccount);
                                              },
                                              child: Container(
                                                padding: const EdgeInsets.all(16),
                                                decoration: BoxDecoration(
                                                  border: Border.all(color: Colors.grey.shade300),
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: const Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "Safe Heaven Wallet",
                                                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                                    ),
                                                    SizedBox(height: 4),
                                                    Text(
                                                      "Digital wallet for secure transactions. Quick setup with enhanced security features.",
                                                      style: TextStyle(fontSize: 14, color: Colors.grey),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 20),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                                icon: Assets.icon.virtualCard,
                                text: "Naira Bank Account",
                              ),
                              CategoriesWidget(
                                onTap: () async {
                                  Navigator.pop(context); //Remove bottomsheet
                                  Get.toNamed(Routes.bankAccount);
                                },
                                icon: Assets.icon.fund,
                                text: "Dollar Bank Account",
                              ),
                              CategoriesWidget(
                                onTap: () async {
                                  Navigator.pop(context); //Remove bottomsheet
                                  // Fetch data from api
                                  controller.categoriesData[index].onTap.call();
                                },
                                icon: Assets.icon.virtualCard,
                                text: "Naira Card",
                              ),
                              CategoriesWidget(
                                onTap: () async {
                                  Navigator.pop(context); //Remove bottomsheet
                                  // Fetch dollar card data from api
                                  controller.categoriesData[index].onTap.call();
                                },
                                icon: Assets.icon.fund,
                                text: "Dollar Card",
                              ),
                            ],
                          ),
                          verticalSpace(Dimensions.heightSize)
                        ],
                      ),
                    );
                  },
                );
              },
              icon: controller.categoriesData[index].icon,
              text: controller.categoriesData[index].text,
            );
          }
          if (controller.categoriesData[index].text
              .toLowerCase()
              .contains("send")) {
            return CategoriesWidget(
              onTap: () async {
                Get.to(() => const TransferOptionsScreen());
              },
              icon: controller.categoriesData[index].icon,
              text: controller.categoriesData[index].text,
            );
          }
          return CategoriesWidget(
            onTap: controller.categoriesData[index].onTap,
            icon: controller.categoriesData[index].icon,
            text: controller.categoriesData[index].text,
          );
        }),
      ),
    );
  }

  _transactionWidget(BuildContext context, ScrollController scrollController) {
    var data = controller.dashBoardModel.data.transactions;
    return data.isEmpty
        ? NoDataWidget(
            title: Strings.noTransaction.tr,
          )
        : ListView(
            padding:
                EdgeInsets.symmetric(horizontal: Dimensions.paddingSize * 0.8),
            physics: const NeverScrollableScrollPhysics(),
            children: [
              CustomTitleHeadingWidget(
                text: Strings.recentTransactions,
                style: Get.isDarkMode
                    ? CustomStyle.darkHeading3TextStyle.copyWith(
                        fontSize: Dimensions.headingTextSize2,
                        fontWeight: FontWeight.w600,
                      )
                    : CustomStyle.lightHeading3TextStyle.copyWith(
                        fontSize: Dimensions.headingTextSize2,
                        fontWeight: FontWeight.w600,
                      ),
              ),
              verticalSpace(Dimensions.widthSize),
              SizedBox(
                height: MediaQuery.of(context).size.height,
                child: ListView.builder(
                  controller: scrollController,
                  physics: const BouncingScrollPhysics(),
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return TransactionWidget(
                      status: data[index].status ?? '',
                      amount: data[index].requestAmount ?? '',
                      payableAmount: data[index].payable ?? '',
                      title: data[index].transactionType ?? '',
                      dateText: DateFormat.d()
                          .format(data[index].dateTime ?? DateTime.timestamp()),
                      transaction: data[index].trx ?? '',
                      monthText: DateFormat.MMM()
                          .format(data[index].dateTime ?? DateTime.timestamp()),
                    );
                  },
                ),
              )
            ],
          ).customGlassWidget();
  }

  _walletsWidget(BuildContext context) {
    var wallets = controller.walletController.walletsInfoModel.data?.userWallets
        .where(
          (e) =>
              e.currency.type ==
              (controller.switchCurrency.value == 0 ? 'FIAT' : 'CRYPTO'),
        )
        .toList();
    return Column(
      crossAxisAlignment: crossStart,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Dimensions.marginSizeHorizontal * 0.9,
          ),
          child: Column(
            children: [
              _currencySwitchWidget(context),
            ],
          ),
        ),
        verticalSpace(Dimensions.heightSize * 0.8),
        SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.12,
          child: ListView(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            children: List.generate(
              wallets?.length ?? 0,
              (index) => Container(
                margin: EdgeInsets.only(
                  left: index == 0 ? Dimensions.marginSizeHorizontal * 0.8 : 0,
                  right: Dimensions.marginSizeHorizontal * 0.5,
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: Dimensions.marginSizeHorizontal * 0.5,
                ),
                decoration: BoxDecoration(
                  color: Get.isDarkMode
                      ? CustomColor.whiteColor.withOpacity(0.06)
                      : CustomColor.whiteColor,
                  borderRadius: BorderRadius.circular(Dimensions.radius * 1.4),
                ),
                child: Row(
                  mainAxisSize: mainMin,
                  mainAxisAlignment: mainSpaceBet,
                  crossAxisAlignment: crossCenter,
                  children: [
                    CircleAvatar(
                      radius: Dimensions.radius * 1.5,
                      backgroundImage: NetworkImage(
                        wallets![index].currency.currencyImage,
                      ),
                    ),
                    horizontalSpace(Dimensions.widthSize),
                    Column(
                      crossAxisAlignment: crossStart,
                      mainAxisAlignment: mainCenter,
                      children: [
                        TitleHeading4Widget(
                          text: wallets[index].currency.country,
                          fontSize: Dimensions.headingTextSize4,
                          color: Get.isDarkMode ? Colors.white : Colors.black,
                        ),
                        Row(
                          children: [
                            TitleHeading3Widget(
                              text: wallets[index].balance.toStringAsFixed(
                                  wallets[index].currency.type == 'FIAT'
                                      ? 2
                                      : 8),
                              color:
                                  Get.isDarkMode ? Colors.white : Colors.black,
                            ),
                            horizontalSpace(Dimensions.widthSize * 0.5),
                            TitleHeading3Widget(
                              text: wallets[index].currency.code,
                              color:
                                  Get.isDarkMode ? Colors.white : Colors.black,
                              opacity: 0.6,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        verticalSpace(Dimensions.heightSize * 0.5),
      ],
    );
  }

  _currencySwitchWidget(BuildContext context) {
    return Row(
      children: [
        // GestureDetector(
        //   onTap: () {
        //     controller.switchCurrency.value = 0;
        //   },
        //   child: Chip(
        //     backgroundColor: controller.switchCurrency.value == 0
        //         ? Get.isDarkMode
        //             ? CustomColor.primaryBGDarkColor
        //             : CustomColor.whiteColor
        //         : Theme.of(context).scaffoldBackgroundColor,
        //     side: BorderSide(
        //         color: controller.switchCurrency.value == 0
        //             ? Colors.transparent
        //             : Colors.grey.withOpacity(0.2)),
        //     label: const TitleHeading4Widget(
        //       text: Strings.fiatCurrency,
        //       fontWeight: FontWeight.w500,
        //     ),
        //     shape: RoundedRectangleBorder(
        //       borderRadius: BorderRadius.circular(Dimensions.radius),
        //     ),
        //   ),
        // ),
        horizontalSpace(Dimensions.widthSize),
        // GestureDetector(
        //   onTap: () {
        //     controller.switchCurrency.value = 1;
        //   },
        //   child: Chip(
        //     backgroundColor: controller.switchCurrency.value == 1
        //         ? Get.isDarkMode
        //             ? CustomColor.primaryBGDarkColor
        //             : CustomColor.whiteColor
        //         : Theme.of(context).scaffoldBackgroundColor,
        //     side: BorderSide(
        //         color: controller.switchCurrency.value == 1
        //             ? Colors.transparent
        //             : Colors.grey.withOpacity(0.2)),
        //     label: const TitleHeading4Widget(
        //       text: Strings.cryptoCurrency,
        //       fontWeight: FontWeight.w500,
        //     ),
        //     shape: RoundedRectangleBorder(
        //       borderRadius: BorderRadius.circular(Dimensions.radius),
        //     ),
        //   ),
        // ),
      ],
    );
  }

  Widget _buildTutorialOverlay(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.8),
      child: Stack(
        children: [
          // Crypto Custody highlight
          Positioned(
            top: MediaQuery.of(context).size.height * 0.35,
            left: 20,
            right: 20,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.currency_bitcoin,
                        size: 40,
                        color: Color(0xFF00D4B4),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Crypto Custody',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Tap the withdraw icon to access your crypto wallet and manage digital currencies.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 16),
                      const Divider(),
                      const SizedBox(height: 16),
                      const Icon(
                        Icons.account_balance_wallet,
                        size: 40,
                        color: Color(0xFF00D4B4),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'FCMB & Safe Haven Wallets',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Tap the virtual card icon to access FCMB wallet or create Safe Haven accounts.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          controller.completeTutorial();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00D4B4),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 12,
                          ),
                        ),
                        child: const Text('Got it!'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
