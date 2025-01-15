import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:qrpay/agentlib/custom_assets/assets.gen.dart';
import 'package:qrpay/agentlib/utils/custom_color.dart';
import 'package:qrpay/agentlib/utils/responsive_layout.dart';
import 'package:qrpay/agentlib/utils/size.dart';
import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/backend/model/categories/virtual_card/virtual_account/virtual_account_model.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/controller/categories/virtual_account/virtual_account_controller.dart';
import 'package:qrpay/controller/navbar/dashboard_controller.dart';
import 'package:qrpay/controller/profile/update_profile_controller.dart';
import 'package:qrpay/widgets/buttons/primary_button.dart';
import 'package:share_plus/share_plus.dart';

import '../../../backend/utils/custom_snackbar.dart';
import '../../../routes/routes.dart';
import '../../../utils/dimensions.dart';



class BankAccountScreen extends StatefulWidget {
  const BankAccountScreen({super.key,});


  @override
  State<BankAccountScreen> createState() => _BankAccountScreenState();
}

class _BankAccountScreenState extends State<BankAccountScreen> {

  bool isLoading = false;
  bool isDollar = false;
  bool isNaira = true;
  final VirtualAccountController controller = Get.put(VirtualAccountController());
  final UpdateProfileController profController = Get.put(UpdateProfileController());
  final DashBoardController dbController = Get.put(DashBoardController());


  @override
  void initState() {
    super.initState();
    controller.getVirtualAccountData();
    profController.getProfileData();
  }

  FutureOr<void> setToNairaState(VirtualAccountController controller) async {
    // Get naira data

    setState(() {
      isLoading = true;
    });
    // Simulate api
        controller.getVirtualAccountData();

    setState(() {

      isLoading = false;
      isDollar = false;
      isNaira = true;
  });
  }

  FutureOr<void> setToDollarState() async {
    // Get naira data
    setState(() {
      isLoading = true;
    });

    // Simulate api
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      isLoading = false;
      isNaira = false;
      isDollar = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: AppBarWidget(
          text: "Virtual Account",
          onTapAction: () {},
        ),
        body: RefreshIndicator(
          onRefresh: () async {},
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: GetBuilder<VirtualAccountController>(
              builder: (controller) => Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Opacity(
                          opacity: isNaira == true  ? 1 : 0.4,
                          child: TextButton(
                            onPressed: () async {
                              await setToNairaState(controller);
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(Assets.icon.fund),
                                const Text(
                                  "Naira Bank",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: CustomColor.primaryLightColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Opacity(
                          opacity: isDollar == true ? 1 : 0.4,
                          child: TextButton(
                            onPressed: () async {
                              await setToDollarState();
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(Assets.icon.fund),
                                const Text(
                                  "Dollar Bank",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: CustomColor.primaryLightColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: controller.isLoading.value == true
                        ? const CustomLoadingAPI()
                        :
                          controller.virtualAccountModel!.data!.totalAccounts == 0 ?
                              Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'You have no virtual account',
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        Get.bottomSheet<String?>(_accountTypeSheet(context), isDismissible: true)
                                            .then((v) =>
                                            controller.createVirtualAccount(v!)
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        foregroundColor: CustomColor.whiteColor,
                                        backgroundColor: CustomColor.primaryLightColor,
                                      ),
                                      child: const Text("Create virtual account"),
                                    ),
                                  ],
                                ),
                              ) :
                              ListView.builder(
                                padding: const EdgeInsets.only(left: 3, right: 3),
                                                itemCount: isNaira == true ? controller.virtualAccountModel?.data?.totalAccounts ?? 0 : 1,
                                                itemBuilder: (BuildContext context, int index) {
                                                  return Container(
                                                      child: Column(
                                                        children: [
                                                          verticalSpace(5),
                                                          verticalSpace(10),
                                                          const Padding(
                                                            padding: EdgeInsets
                                                                .all(4.0),
                                                            child: Text(
                                                                "Available Balance"),
                                                          ),
                                                          verticalSpace(0),
                                                          Padding(
                                                            padding: const EdgeInsets
                                                                .all(4.0),
                                                            child: Text.rich(
                                                              TextSpan(
                                                                children: [
                                                                  WidgetSpan(
                                                                      child: Builder(
                                                                        builder: (
                                                                            context) {
                                                                          if (isNaira ==
                                                                              true) {
                                                                            return Text(
                                                                                '₦${double
                                                                                    .parse(
                                                                                    dbController
                                                                                        .walletController
                                                                                        .walletsInfoModel
                                                                                        .data
                                                                                        ?.userWallets
                                                                                        .first
                                                                                        .balance
                                                                                        .toString() ??
                                                                                        '0')}');
                                                                          }
                                                                          if (isDollar ==
                                                                              true) {
                                                                            return Text(
                                                                                '\$${0.0 ??
                                                                                    ''}');
                                                                            // return SvgPicture.asset(Assets.icon.fund);
                                                                          }
                                                                          return const SizedBox
                                                                              .shrink();
                                                                        },
                                                                      )),
                                                                ],
                                                              ),
                                                              textScaler: const TextScaler
                                                                  .linear(2),
                                                            ),
                                                          ),
                                                          verticalSpace(0),
                                                          Padding(
                                                            padding: const EdgeInsets
                                                                .all(4.0),
                                                            child: Text.rich(
                                                              TextSpan(
                                                                children: [
                                                                  const TextSpan(
                                                                      text: "Any money transferred to the account below will reflect in your naira wallet"),
                                                                  /* WidgetSpan(child: Builder(
                                          builder: (context) {
                                           if (isNaira == true) {
                                              return Text('N${double.parse(controller.virtualAccountModel?.data?.myVirtualAccounts?[index].currentBalance ?? '0')}');
                                            }
                                            if (isDollar == true) {
                                              return Text('\$${ 0.0?? ''}');
                                              // return SvgPicture.asset(Assets.icon.fund);
                                            }
                                            return const SizedBox.shrink();
                                          },
                                        )),*/
                                                                ],
                                                              ),
                                                              textScaler: const TextScaler
                                                                  .linear(1),
                                                            ),
                                                          ),
                                                          verticalSpace(10),
                                                          Row(
                                                            children: [
                                                              Expanded(
                                                                child: ElevatedButton(
                                                                  onPressed: () {
                                                                    Get.toNamed(
                                                                        Routes
                                                                            .transactionLogScreen);
                                                                  },
                                                                  style: ElevatedButton
                                                                      .styleFrom(
                                                                    foregroundColor: CustomColor
                                                                        .whiteColor,
                                                                    backgroundColor: CustomColor
                                                                        .primaryLightColor,
                                                                  ),
                                                                  child: const Text(
                                                                      "Account Statements"),
                                                                ),
                                                              ),
                                                              const SizedBox(
                                                                  width: 2),
                                                              Expanded(
                                                                child: ElevatedButton(
                                                                  onPressed: () {

                                                                  },
                                                                  style: ElevatedButton
                                                                      .styleFrom(
                                                                    foregroundColor: CustomColor
                                                                        .whiteColor,
                                                                    backgroundColor: CustomColor
                                                                        .primaryLightColor,
                                                                  ),
                                                                  child: const Text(
                                                                      "Print Statement"),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          verticalSpace(15),
                                                          Expanded(
                                                            child: ListView
                                                                .builder(
                                                                padding: const EdgeInsets
                                                                    .only(
                                                                    left: 3,
                                                                    right: 3),
                                                                itemCount: isNaira ==
                                                                    true
                                                                    ? controller
                                                                    .virtualAccountModel
                                                                    ?.data
                                                                    ?.totalAccounts ??
                                                                    0
                                                                    : 1,
                                                                itemBuilder: (
                                                                    BuildContext context,
                                                                    int index) {
                                                                  return

                                                                    Builder(
                                                                      builder: (
                                                                          context) {
                                                                        if (isNaira ==
                                                                            true) {
                                                                          final account = controller
                                                                              .virtualAccountModel
                                                                              ?.data
                                                                              ?.myVirtualAccounts?[index];
                                                                          return BankCardWidget
                                                                              .fromNaira(
                                                                              context,
                                                                              nairaBankAccount: account);
                                                                        } else
                                                                        if (isDollar ==
                                                                            true) {
                                                                          final account = controller
                                                                              .virtualAccountModel
                                                                              ?.data
                                                                              ?.myVirtualAccounts?[index];
                                                                          return BankCardWidget
                                                                              .fromDollar(
                                                                              context,
                                                                              dollarBankAccount: account);
                                                                        }
                                                                        return const SizedBox
                                                                            .shrink();
                                                                      },
                                                                    );
                                                                }
                                                            ),
                                                          )
                                                        ],
                                                      )

                                                  );
                                                }
                                                  ),
                        ),
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.bottomSheet<String?>(_accountTypeSheet(context), isDismissible: true)
              .then((v) =>
              controller.createVirtualAccount(v!)
          );
            },
          backgroundColor: CustomColor.primaryLightColor,
          // child: Icon(Icons.add, color: Colors.white), ),
          child: Icon(Icons.add, color: Colors.white), ),
      ),
    );
  }

  Widget _accountTypeSheet(BuildContext context) {
      return Material(
          child: Padding(
            padding: EdgeInsets.only(
              left: Dimensions.marginSizeHorizontal,
              right: Dimensions.marginSizeVertical,
            ),
            child: Column(
                mainAxisSize: mainMin,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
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
                  ),

                  SizedBox(height: 12),
                  profController.profileModel.data?.user.kycnfo == null ?  Text('In order to proceed kindly verify your id and also ensure your account is funded as a fee is required for the verification',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500
                    ),) : SizedBox(),
                  profController.profileModel.data?.user.kycnfo == null ?  ElevatedButton(
                    onPressed: () {
                      Get.toNamed(Routes.autoKycScreen);
                    },
                    style: ElevatedButton.styleFrom(
                      foregroundColor: CustomColor.whiteColor,
                      backgroundColor: CustomColor.primaryLightColor,
                    ),
                    child: const Text("Auto verify your id"),
                  ): SizedBox(),
                  SizedBox(height: 16),
                  Text('Choose your account type',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500
                    ),),
                  SizedBox(height: 16),

                  InkWell(
                    onTap: (){
                      setState(() {

                      });


                      controller.createVirtualAccount('current');
                      Get.back();
                    },
                    child:
                        Text('Current',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500
                          ),),

                  ),
                  SizedBox(height: 12),
                  InkWell(
                    onTap: (){
                      setState(() {

                      });

                      controller.createVirtualAccount('savings');
                      Get.back();
                    },
                    child:
                        Text('Savings',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500
                          ),),

                  ),
                  SizedBox(height: 20),
                ]

            ),
          )
      );
  }
}

class BankCardWidget {
  static Widget fromNaira(BuildContext context, {required, MyVirtualAccounts? nairaBankAccount }) {
    return Card(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListTile(
            title: const Text("Account Holder"),
            subtitle: Text(
              nairaBankAccount?.accountName ?? '',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: InkWell(
                onTap: (){
                  Clipboard.setData(
                      ClipboardData(text: nairaBankAccount?.accountName ?? ''))
                      .then(
                        (value) =>  CustomSnackBar.success(
                      'Copied',
                    ),
                  );
                },child: SvgPicture.asset(Assets.icon.details),
            )
          ),
          ListTile(
            title: const Text("Account number"),
            subtitle: Text(
              nairaBankAccount?.accountNumber ?? '',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: InkWell(
              onTap: (){
    Clipboard.setData(
    ClipboardData(text: nairaBankAccount?.accountNumber ?? ''))
        .then(
    (value) =>  CustomSnackBar.success(
    'Copied',
    ),
    );
    },
                child: SvgPicture.asset(Assets.icon.details)),
          ),
          ListTile(
            title: const Text("Bank name"),
            subtitle: Text(
              nairaBankAccount?.provider ?? '',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: InkWell(
            onTap: (){
    Clipboard.setData(
    ClipboardData(text: nairaBankAccount?.provider?? ''))
        .then(
    (value) =>  CustomSnackBar.success(
    'Copied',
    ),
    );
    },child: SvgPicture.asset(Assets.icon.details)),
          ),
          verticalSpace(7),
          TextButton(
            onPressed: () async{
             await Share.share("Account Holder: ${nairaBankAccount?.accountName }  Account Number:${nairaBankAccount?.accountNumber} Bank Name:${nairaBankAccount?.provider}");
            },
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Share Details",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: CustomColor.primaryLightColor,
                  ),
                ),
                SizedBox(width: 4),
                Icon(
                  Icons.ios_share,
                  color: CustomColor.primaryLightColor,
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  static Widget fromDollar(BuildContext context, {required MyVirtualAccounts? dollarBankAccount}) {
    return Card(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListTile(
            title: const Text("Account Holder"),
            subtitle: Text('N/A',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: SvgPicture.asset(Assets.icon.details),
          ),
          ListTile(
            title: const Text("Account number"),
            subtitle: Text('N/A',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: SvgPicture.asset(Assets.icon.details),
          ),
          ListTile(
            title: const Text("Bank name"),
            subtitle: Text(
             "N/A",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: SvgPicture.asset(Assets.icon.details),
          ),
          verticalSpace(7),
          TextButton(
            onPressed: () {},
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Share Details",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: CustomColor.primaryLightColor,
                  ),
                ),
                SizedBox(width: 4),
                Icon(
                  Icons.ios_share,
                  color: CustomColor.primaryLightColor,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
