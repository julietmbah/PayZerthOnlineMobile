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
import 'package:qrpay/widgets/buttons/primary_button.dart';
import 'package:share_plus/share_plus.dart';

import '../../../backend/utils/custom_snackbar.dart';



class BankAccountScreen extends StatefulWidget {
  const BankAccountScreen({super.key,});


  @override
  State<BankAccountScreen> createState() => _BankAccountScreenState();
}

class _BankAccountScreenState extends State<BankAccountScreen> {

  bool isLoading = false;
  bool isDollar = false;
  bool isNaira = false;
  final VirtualAccountController controller = Get.put(VirtualAccountController());

  @override
  void initState() {
    super.initState();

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
            child: Column(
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
                  child: isLoading
                      ? const CustomLoadingAPI()
                      :  GetBuilder<VirtualAccountController>(
                        builder: (controller) => ListView.builder(
                              padding: const EdgeInsets.only(left: 3, right: 3),
                                              itemCount: isNaira == true ? controller.virtualAccountModel?.data?.totalAccounts ?? 1 : 1,
                                              itemBuilder: (BuildContext context, int index) {
                                              return  Container(
                            child: Column(
                            children: [
                              verticalSpace(5),
                              verticalSpace(10),
                              const Padding(
                                padding: EdgeInsets.all(4.0),
                                child: Text("Available Balance"),
                              ),
                              verticalSpace(0),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text.rich(
                                  TextSpan(
                                    children: [
                                      WidgetSpan(child: Builder(
                                        builder: (context) {
                                          if (isNaira == true) {
                                            return Text('N${double.parse(controller.virtualAccountModel?.data?.myVirtualAccounts?[index].availableBalance ?? '0')}');
                                          }
                                          if (isDollar == true) {
                                            return Text('\$${0.0 ?? ''}');
                                            // return SvgPicture.asset(Assets.icon.fund);
                                          }
                                          return const SizedBox.shrink();
                                        },
                                      )),
                                    ],
                                  ),
                                  textScaler: const TextScaler.linear(2),
                                ),
                              ),
                              verticalSpace(0),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text.rich(
                                  TextSpan(
                                    children: [
                                      const TextSpan(text: "Pending Balance:\t"),
                                      WidgetSpan(child: Builder(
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
                                      )),
                                    ],
                                  ),
                                  textScaler: const TextScaler.linear(1),
                                ),
                              ),
                              verticalSpace(10),
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        foregroundColor: CustomColor.whiteColor,
                                        backgroundColor: CustomColor.primaryLightColor,
                                      ),
                                      child: const Text("Account Statements"),
                                    ),
                                  ),
                                  const SizedBox(width: 2),
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        foregroundColor: CustomColor.whiteColor,
                                        backgroundColor: CustomColor.primaryLightColor,
                                      ),
                                      child: const Text("Proof of account"),
                                    ),
                                  ),
                                ],
                              ),
                              verticalSpace(15),
                              Builder(
                                builder: (context) {
                                  if (isNaira == true) {
                                    final account = controller.virtualAccountModel?.data?.myVirtualAccounts?[index];
                                    return BankCardWidget.fromNaira(context, nairaBankAccount: account);
                                  } else if (isDollar == true) {
                                    final account = controller.virtualAccountModel?.data?.myVirtualAccounts?[index];
                                    return BankCardWidget.fromDollar(context, dollarBankAccount: account);
                                  }
                                  return const SizedBox.shrink();
                                },
                              )
                            ],
                          ));
                                              },
                            ),
                      ),
                      ),
              ],
            ),
          ),
        ),
      ),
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
              nairaBankAccount?.bankCode ?? '',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: InkWell(
            onTap: (){
    Clipboard.setData(
    ClipboardData(text: nairaBankAccount?.bankCode ?? ''))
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
             await Share.share("Account Holder: ${nairaBankAccount?.accountName }  Account Number:${nairaBankAccount?.accountNumber} Bank Name:${nairaBankAccount?.bankCode}");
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
