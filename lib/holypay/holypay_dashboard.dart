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
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/widgets/others/custom_glass/custom_glass_widget.dart';

import '../merchantlib/utils/strings.dart';

class HolypayDashboard extends StatelessWidget {
  HolypayDashboard({super.key});

  final controller = Get.find<HolyPayDashboardController>();

  @override
  Widget build(BuildContext context) {
        return ResponsiveLayout(
            mobileScaffold: Scaffold(
              body: Container(
                color: Colors.white54,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                child: ListView(
                    children: [
                      _appBarWidget(context),
                      SizedBox(height: 24,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Hello Andrew,',
                        style: TextStyle(
                            fontFamily: 'DM Sans',
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Color(0xff030319)
                        ),),
                      Text('Your available balance', //TODO: replace wth actual ad
                        style: TextStyle(
                            fontFamily: 'DM Sans',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff8f92a1)
                        ),),
                            ],
                          ),
                          Row(
                            children: [
                              InkWell(
                                  onTap: (){
                                    controller.setObscure();
                                  },
                                  child: Icon(Icons.remove_red_eye_outlined)),
                              Text( controller.obscure ? "*****" : '₦ 15,901.50',
                                style: TextStyle(
                                    fontFamily: 'DM Sans',
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xff030319)
                                ),),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 24,),
                      Container(
                        height: 84.h,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Color(0xff4cd080)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            actionItem(
                                'Transfer', "assets/hpcon/Icon.png",
                            () => Get.toNamed(Routes.moneyTransferScreen)
                            ),
                            actionItem(
                                'Top Up', 'assets/hpcon/Icon (1).png',
                                () => Get.toNamed(Routes.addMoneyScreen)
                            ),
                            actionItem(
                                'History', 'assets/hpcon/Icon (9).png',
                                (){}
                            ),
                          ],
                        ),

                      ),
                      _categoryGridWidget(context),
                      Container(
                        color: Colors.white,
                        height: 60,
                        child: Text('Google Ads', //TODO: replace wth actual ad
                          style: TextStyle(
                              fontFamily: 'DM Sans',
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff030319)
                          ),),
                      ),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text('Recent Transactions',
                       style: TextStyle(
                           fontFamily: 'DM Sans',
                           fontSize: 18,
                           fontWeight: FontWeight.w700,
                           color: Color(0xff030319)
                       ),),
                     Text('See More',
                       style: TextStyle(
                           fontFamily: 'DM Sans',
                           fontSize: 14,
                           fontWeight: FontWeight.w500,
                           color: Color(0xff4CD080)
                       ),),
                   ],
                 ),
                  _transactionWidget(context),
                    ]


                ),
              ),

            ));
  }

  InkWell actionItem(String title, String image, Function action) {
    return InkWell(
      onTap: () => action(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, width: 32, height: 32,),
          Text(title,
            style: TextStyle(
                fontFamily: 'DM Sans',
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white
            ),)
        ],
      ),
    );
  }


  _appBarWidget(BuildContext context) {
    return
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset('assets/hpcon/3-trans 1.png', width: 94, height: 24),
          InkWell(
            onTap: () => Get.toNamed(Routes.myWalletScreen),
              child: Container(
                height: 40,
                width: 107,
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xff030319).withOpacity(0.1)),
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('My Wallets',
                      style: TextStyle(
                          fontFamily: 'DM Sans',
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.black
                      ),),
                    Image.asset('assets/hpcon/Vector.png', width: 11, height: 7,)
                  ],
                ),
              ),
            ),
        ],
      );
  }

  _categoryGridWidget(BuildContext context) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 24,),
          Text('Bill Payment',
            style: TextStyle(
                fontFamily: 'DM Sans',
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xff030319)
            ),
            textAlign: TextAlign.start,),
          SizedBox(height: 16),
          SizedBox(
            height: 190,
            child: GridView.count(
              crossAxisCount: 4,
              children: [
                categoryItem('Electricity', 'assets/hpcon/Icon (2).png',() => Get.toNamed(Routes.billPayScreen)),
                categoryItem('Data', 'assets/hpcon/Icon (0).png',() => Get.toNamed(Routes.billPayScreen)),
                categoryItem('Gift Cards', 'assets/hpcon/Icon (3).png',() => Get.toNamed(Routes.billPayScreen)),
                categoryItem('My Bank', 'assets/hpcon/bank.png',() => Get.toNamed(Routes.billPayScreen)),
                categoryItem('Merchant', 'assets/hpcon/Icon (4).png',() => Get.toNamed(Routes.billPayScreen)),
                categoryItem('Airtime', 'assets/hpcon/Icon (5).png',() => Get.toNamed(Routes.mobileToUpScreen)),
                categoryItem('Bill Pay', 'assets/hpcon/Icon (6).png', () => Get.toNamed(Routes.billPayScreen)),
                categoryItem('More', 'assets/hpcon/Icon (7).png',() => Get.toNamed(Routes.billPayScreen)),

              ],),
          )
        ],
      ),
    );
  }

  InkWell categoryItem(String category, String image, Function onTap ) {
    return InkWell(
      onTap: () => onTap(),
      child: Column(
        children: [
          Container(
            height: 54,
            width: 54,
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Color(0xfff6fafd)
            ),
            child: Image.asset(image, width: 24, height: 24,),
          ),
          Text(category,
            style: TextStyle(
                fontFamily: 'DM Sans',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Color(0xff030319)
            ),),
        ],
      ),
    );
  }

  _transactionWidget(BuildContext context) {
    var data = controller.data;//.dashBoardModel.data.transactions;
    return SizedBox(
      height: 200,
      child: data.isEmpty
          ? NoDataWidget(
        title: Strings.noTransaction.tr,
      )
          : SizedBox(
        height: 400,
            child: ListView(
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
              height: MediaQuery
                  .of(context)
                  .size
                  .height,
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
                    dateText: DateFormat.d().format(data[index].dateTime!),
                    transaction: data[index].trx!,
                    monthText: DateFormat.MMM().format(data[index].dateTime!),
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