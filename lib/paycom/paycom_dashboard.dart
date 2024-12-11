import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:qrpay/agentlib/widgets/text_labels/custom_title_heading_widget.dart';
import 'package:qrpay/backend/utils/no_data_widget.dart';
import 'package:qrpay/holypay/controller/dashboard_controller.dart';
import 'package:qrpay/merchantlib/utils/custom_style.dart';
import 'package:qrpay/merchantlib/utils/dimensions.dart';
import 'package:qrpay/merchantlib/utils/size.dart';
import 'package:qrpay/merchantlib/widgets/bottom_navbar/transaction_history_widget.dart';
import 'package:qrpay/paycom/controller/paycomdashboard_controller.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/widgets/others/custom_glass/custom_glass_widget.dart';

import '../merchantlib/utils/strings.dart';

class PaycomDashboard extends StatelessWidget {
  PaycomDashboard({super.key});

  final controller = Get.find<PayComDashboardController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PayComDashboardController>(builder: (controller) {
      return ResponsiveLayout(
          mobileScaffold: Scaffold(
      backgroundColor:  Color(0xff3629B7),
        body: Stack(
            children: [
              _appBarWidget(context),
          _bodyWidget(controller, context),


        ]),
      ));
    });
  }

  _bodyWidget(PayComDashboardController controller, BuildContext context) {
    return Container(
          height: 900,
          decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.97),
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30))),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          margin: EdgeInsets.only(top: 130),
          child: ListView(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () => Get.toNamed(Routes.myWalletScreen),
                    child: Container(
                      height: 40,
                      width: 121,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: Color(0xff030319).withOpacity(0.1)),
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white54,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'My Accounts',
                            style: TextStyle(
                                fontFamily: 'DM Sans',
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Colors.black),
                          ),
                          Image.asset(
                            'assets/hpcon/Vector.png',
                            width: 11,
                            height: 7,
                          )
                        ],
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            controller.obscure ? "*****" : '₦ 15,901.50 ',
                            style: TextStyle(
                                fontFamily: 'DM Sans',
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Color(0xff030319)),
                          ),
                          InkWell(
                              onTap: () {
                                controller.setObscure();
                              },
                              child: Icon(Icons.remove_red_eye_outlined)),
                        ],
                      ),
                      Text(
                        'Your available balance',
                        style: TextStyle(
                            fontFamily: 'DM Sans',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff8f92a1)),
                      ),
                    ],
                  ),
                ],
              ),
              _categoryGridWidget(context),
              Container(
                height: 60,
                child: Text(
                  'Google Ads', //TODO: replace wth actual ad
                  style: TextStyle(
                      fontFamily: 'DM Sans',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff030319)),
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent Transactions',
                    style: TextStyle(
                        fontFamily: 'DM Sans',
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xff030319)),
                  ),
                  Text(
                    'See More',
                    style: TextStyle(
                        fontFamily: 'DM Sans',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff3629B7)),
                  ),
                ],
              ),
              _transactionWidget(context),
            ],
          ),
        );
  }

  _appBarWidget(BuildContext context) {
    return Container(
      height: 170,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
     // color: Color(0xff3629B7),
      child: Row(
        //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Image.asset(
            'assets/pcicon/Girl.png',
            width: 39.08,
            height: 39.08,
          ),
          SizedBox(width: 16,),
          Text(
            'Hi, Esther Bukola',
            style: TextStyle(
              fontFamily: 'DM Sans',
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          Spacer(),
          Image.asset(
           "assets/pcicon/Group.png",
            width: 26,
            height: 28,
          )
        ],
      ),
    );
  }

  _categoryGridWidget(BuildContext context) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 24,
          ),
          SizedBox(
            height: 370,
            child: GridView.count(
              crossAxisCount: 3,
              mainAxisSpacing: 16,
              crossAxisSpacing: 36,
              padding: EdgeInsets.zero,
              physics: NeverScrollableScrollPhysics(),
              children: [
                categoryItem('Transfer', 'assets/pcicon/sync-devices 1.png',
                    () => Get.toNamed(Routes.billPayScreen)),
                categoryItem('Withdraw', 'assets/pcicon/credit-card-in 1.png',
                    () => Get.toNamed(Routes.billPayScreen)),
                categoryItem('Accounts', 'assets/pcicon/credit-card 2.png',
                    () => Get.toNamed(Routes.billPayScreen)),
                categoryItem('Mobile TopUp', 'assets/pcicon/mobile-banking 2.png',
                    () => Get.toNamed(Routes.billPayScreen)),
                categoryItem('Data', 'assets/pcicon/Vector.png',
                    () => Get.toNamed(Routes.billPayScreen)),
                categoryItem('Electricity', 'assets/pcicon/Vector1.png',
                    () => Get.toNamed(Routes.mobileToUpScreen)),
                categoryItem('Betting', 'assets/pcicon/Vector (1).png',
                    () => Get.toNamed(Routes.billPayScreen)),
                categoryItem('Bill Payment', 'assets/pcicon/receipt-list-43 1.png',
                    () => Get.toNamed(Routes.billPayScreen)),
                categoryItem('More', 'assets/hpcon/Icon (7).png',
                    () => Get.toNamed(Routes.billPayScreen))
              ],
            ),
          )
        ],
      ),
    );
  }

  InkWell categoryItem(String category, String image, Function onTap) {
    return InkWell(
      onTap: () => onTap(),
      child: Container(
      height: 80,
      width: 80,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16), color: Colors.white),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
           Image.asset(
              image,
              width: 22.4,
              height: 22.4,
            ),
          Text(
            category,
            style: TextStyle(
                fontFamily: 'DM Sans',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xff979797)),
            textAlign: TextAlign.center,
          ),
        ],
      ),
      ),
    );
  }

  _transactionWidget(BuildContext context) {
    var data = controller.data; //.dashBoardModel.data.transactions;
    return SizedBox(
      height: 200,
      child: data.isEmpty
          ? NoDataWidget(
              title: Strings.noTransaction.tr,
            )
          : SizedBox(
              height: 400,
              child: ListView(
                padding: EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSize * 0.8),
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
                      //controller: scrollController,
                      physics: const BouncingScrollPhysics(),
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        return TransactionWidget(
                          status: data[index].status!,
                          amount: data[index].requestAmount!,
                          payableAmount: data[index].payable!,
                          title: data[index].transactionType!,
                          dateText:
                              DateFormat.d().format(data[index].dateTime!),
                          transaction: data[index].trx!,
                          monthText:
                              DateFormat.MMM().format(data[index].dateTime!),
                        );
                      },
                    ),
                  )
                ],
              ).customGlassWidget(),
            ),
    );
  }
}
