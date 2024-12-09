import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qrpay/agentlib/custom_assets/assets.gen.dart';
import 'package:qrpay/agentlib/utils/custom_color.dart';
import 'package:qrpay/agentlib/utils/responsive_layout.dart';
import 'package:qrpay/agentlib/utils/size.dart';
import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/widgets/buttons/primary_button.dart';

sealed class BankAccount {
  final double availableBalance;

  final double pendingBalance;

  BankAccount.naira({
    required this.availableBalance,
    required this.pendingBalance,
  });

  BankAccount.dollar({
    required this.availableBalance,
    required this.pendingBalance,
  });

  bool get isDollar {
    return this is DollarBankAccount;
  }

  bool get isNaira {
    return this is NairaBankAccount;
  }
}

final class NairaBankAccount extends BankAccount {
  String accountHolder;
  String accountNumber;
  String bankName;
  NairaBankAccount.naira({
    required super.availableBalance,
    required super.pendingBalance,
    required this.accountHolder,
    required this.accountNumber,
    required this.bankName,
  }) : super.naira();
}

final class DollarBankAccount extends BankAccount {
  String accountHolder;
  String accountNumber;
  String bankName;
  DollarBankAccount.dollar({
    required super.availableBalance,
    required super.pendingBalance,
    required this.accountHolder,
    required this.accountNumber,
    required this.bankName,
  }) : super.dollar();
}

class BankAccountScreen extends StatefulWidget {
  const BankAccountScreen({super.key, this.bankAccount});

  final BankAccount? bankAccount;

  @override
  State<BankAccountScreen> createState() => _BankAccountScreenState();
}

class _BankAccountScreenState extends State<BankAccountScreen> {
  BankAccount? selectedBankAccount;
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    selectedBankAccount = widget.bankAccount;
  }

  FutureOr<void> setToNairaState() async {
    // Get naira data

    setState(() {
      isLoading = true;
    });
    // Simulate api
    await Future.delayed(const Duration(seconds: 2));

    final result = NairaBankAccount.naira(
      availableBalance: 7.90,
      pendingBalance: 0.0,
      accountHolder: "OMEIZA JAMES IDOWU",
      accountNumber: "7650319318",
      bankName: "Wema Bank",
    );
    setState(() {
      selectedBankAccount = result;
      isLoading = false;
    });
  }

  FutureOr<void> setToDollarState() async {
    // Get naira data
    setState(() {
      isLoading = true;
    });

    // Simulate api
    await Future.delayed(const Duration(seconds: 2));

    final result = DollarBankAccount.dollar(
      availableBalance: 30,
      pendingBalance: 23.0,
      accountHolder: "Billy JAMES IDOWU",
      accountNumber: "1234567890",
      bankName: "New York Bank",
    );
    setState(() {
      selectedBankAccount = result;
      isLoading = false;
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
                        opacity: (selectedBankAccount?.isNaira ?? false) ? 1 : 0.4,
                        child: TextButton(
                          onPressed: () async {
                            await setToNairaState();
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
                        opacity: (selectedBankAccount?.isDollar ?? false) ? 1 : 0.4,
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
                      : ListView(
                          padding: const EdgeInsets.only(left: 3, right: 3),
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
                                        if (selectedBankAccount is NairaBankAccount) {
                                          return Text('N${selectedBankAccount?.availableBalance ?? ''}');
                                        }
                                        if (selectedBankAccount is DollarBankAccount) {
                                          return Text('\$${selectedBankAccount?.availableBalance ?? ''}');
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
                                        if (selectedBankAccount is NairaBankAccount) {
                                          return Text('N${selectedBankAccount?.pendingBalance ?? ''}');
                                        }
                                        if (selectedBankAccount is DollarBankAccount) {
                                          return Text('\$${selectedBankAccount?.pendingBalance ?? ''}');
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
                                if (selectedBankAccount is NairaBankAccount) {
                                  final account = selectedBankAccount as NairaBankAccount;
                                  return BankCardWidget.fromNaira(context, nairaBankAccount: account);
                                } else if (selectedBankAccount is DollarBankAccount) {
                                  final account = selectedBankAccount as DollarBankAccount;
                                  return BankCardWidget.fromDollar(context, dollarBankAccount: account);
                                }
                                return const SizedBox.shrink();
                              },
                            )
                          ],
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
  static Widget fromNaira(BuildContext context, {required NairaBankAccount nairaBankAccount}) {
    return Card(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListTile(
            title: const Text("Account Holder"),
            subtitle: Text(
              nairaBankAccount.accountHolder,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: SvgPicture.asset(Assets.icon.details),
          ),
          ListTile(
            title: const Text("Account number"),
            subtitle: Text(
              nairaBankAccount.accountNumber,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: SvgPicture.asset(Assets.icon.details),
          ),
          ListTile(
            title: const Text("Bank name"),
            subtitle: Text(
              nairaBankAccount.bankName,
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

  static Widget fromDollar(BuildContext context, {required DollarBankAccount dollarBankAccount}) {
    return Card(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListTile(
            title: const Text("Account Holder"),
            subtitle: Text(
              dollarBankAccount.accountHolder,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: SvgPicture.asset(Assets.icon.details),
          ),
          ListTile(
            title: const Text("Account number"),
            subtitle: Text(
              dollarBankAccount.accountNumber,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: SvgPicture.asset(Assets.icon.details),
          ),
          ListTile(
            title: const Text("Bank name"),
            subtitle: Text(
              dollarBankAccount.bankName,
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
