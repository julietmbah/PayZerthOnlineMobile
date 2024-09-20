import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/controller/navbar/dashboard_controller.dart';
import 'package:qrpay/agentlib/utils/custom_color.dart';
import 'package:qrpay/agentlib/utils/custom_style.dart';
import 'package:qrpay/agentlib/utils/dimensions.dart';
import 'package:qrpay/agentlib/utils/responsive_layout.dart';
import 'package:qrpay/agentlib/utils/size.dart';
import 'package:qrpay/agentlib/widgets/bottom_navbar/categorie_widget.dart';
import 'package:qrpay/agentlib/widgets/others/glass_widget.dart';
import 'package:qrpay/agentlib/widgets/text_labels/custom_title_heading_widget.dart';

import '../../language/english.dart';
import '../../widgets/animation/lottie.dart';
import '../../widgets/bottom_navbar/transaction_history_widget.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  final controller = Get.put(DashBoardController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        body: Obx(
          () => controller.isLoading
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return RefreshIndicator(
      color: CustomColor.primaryLightColor,
      triggerMode: RefreshIndicatorTriggerMode.anywhere,
      strokeWidth: 2.5,
      onRefresh: () async {
        controller.getDashboardData();
        return Future<void>.delayed(const Duration(seconds: 3));
      },
      child: Stack(
        children: [
          Container(
            height: MediaQuery.sizeOf(context).height * 0.3,
            padding: EdgeInsets.all(Dimensions.paddingSize),
            color: CustomColor.primaryLightColor,
          ),
          ListView(
            children: [
              _appBarContainer(context),
              _categoriesWidget(context),
            ],
          ),
          _draggableSheet(context)
        ],
      ),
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
      initialChildSize: isTablet() ? 0.48 : 0.47,
      minChildSize: isTablet() ? 0.48 : 0.47,
      maxChildSize: 0.80,
    );
  }

  _appBarContainer(BuildContext context) {
    var data = controller.dashBoardModel.data.agentWallet;
    return Container(
      alignment: Alignment.center,
      decoration: const BoxDecoration(),
      child: Column(
        mainAxisAlignment: mainCenter,
        children: [
          verticalSpace(Dimensions.heightSize * 0.8),
          CustomTitleHeadingWidget(
            text: "${data.balance.toString()} ${data.currency}",
            style: CustomStyle.darkHeading1TextStyle.copyWith(
              fontSize: Dimensions.headingTextSize4 * 1.88,
              fontWeight: FontWeight.w800,
              color: CustomColor.whiteColor,
            ),
          ),
          CustomTitleHeadingWidget(
            text: Strings.currentBalance,
            style: CustomStyle.lightHeading4TextStyle.copyWith(
              fontSize: Dimensions.headingTextSize3 * 0.88,
              color: CustomColor.whiteColor.withOpacity(0.6),
            ),
          ),
          Container(
            margin: EdgeInsets.only(
              left: Dimensions.marginSizeHorizontal,
              right: Dimensions.marginSizeHorizontal,
              top: Dimensions.marginSizeVertical * 0.8,
              bottom: Dimensions.marginSizeVertical * 0.8,
            ),
            child: Row(
              children: [
                _balanceWidget(
                  title: controller.totalReceive.value,
                  subTitle: Strings.totalReceive,
                ),
                _balanceWidget(
                  title: controller.profitBalance.value,
                  subTitle: Strings.profitBalance,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  _categoriesWidget(BuildContext context) {
    return Container(
        margin: EdgeInsets.only(
          right: Dimensions.marginSizeHorizontal * 0.8,
          left: Dimensions.marginSizeHorizontal * 0.8,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.marginSizeHorizontal * 0.4,
          vertical: Dimensions.marginSizeVertical * 0.7,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.radius * 2),
          color: Get.isDarkMode
              ? const Color.fromARGB(255, 22, 25, 49)
              : Theme.of(context).colorScheme.surface,
        ),
        child: GridView.count(
          padding: const EdgeInsets.only(),
          physics: const NeverScrollableScrollPhysics(),
          scrollDirection: Axis.vertical,
          crossAxisCount: 4,
          crossAxisSpacing: 2.0,
          mainAxisSpacing: 10.0,
          childAspectRatio: 1,
          shrinkWrap: true,
          children: List.generate(
            controller.categoriesData.length,
            (index) => CategoriesWidget(
              onTap: controller.categoriesData[index].onTap,
              icon: controller.categoriesData[index].icon,
              text: controller.categoriesData[index].text,
            ),
          ),
        ));
  }

  _transactionWidget(BuildContext context, ScrollController scrollController) {
    var data = controller.dashBoardModel.data.transactions;
    return data.isEmpty
        ? const LottieAnimation().paddingOnly(
            bottom: Dimensions.marginSizeVertical * 2.5,
          )
        : ListView(
            padding:
                EdgeInsets.symmetric(horizontal: Dimensions.paddingSize * 0.8),
            physics: const NeverScrollableScrollPhysics(),
            children: [
              CustomTitleHeadingWidget(
                text: Strings.recentTransactions,
                padding: EdgeInsets.only(top: Dimensions.marginSizeVertical),
                style: Get.isDarkMode
                    ? CustomStyle.darkHeading3TextStyle.copyWith(
                        fontSize: Dimensions.headingTextSize2 * 0.9,
                        fontWeight: FontWeight.w500,
                      )
                    : CustomStyle.lightHeading3TextStyle.copyWith(
                        fontSize: Dimensions.headingTextSize2 * 0.9,
                        fontWeight: FontWeight.w500,
                      ),
              ),
              verticalSpace(Dimensions.heightSize * 0.8),
              SizedBox(
                height: MediaQuery.of(context).size.height,
                child: ListView.builder(
                    controller: scrollController,
                    physics: const BouncingScrollPhysics(),
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      return TransactionWidget(
                        amount: data[index].requestAmount,
                        title: data[index].transactionType,
                        dateText: DateFormat.d().format(data[index].dateTime),
                        transaction: data[index].trx,
                        monthText:
                            DateFormat.MMMM().format(data[index].dateTime),
                      );
                    }),
              )
            ],
          ).customGlassWidget();
  }

  _balanceWidget({
    required String title,
    required String subTitle,
  }) {
    return Expanded(
      child: Opacity(
        opacity: 0.60,
        child: Column(
          children: [
            CustomTitleHeadingWidget(
              text: title,
              style: CustomStyle.darkHeading3TextStyle.copyWith(
                fontWeight: FontWeight.w800,
                color: CustomColor.whiteColor,
              ),
            ),
            CustomTitleHeadingWidget(
              text: subTitle,
              style: CustomStyle.lightHeading4TextStyle.copyWith(
                color: CustomColor.whiteColor.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
