import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qrpay/agentlib/custom_assets/assets.gen.dart';
import 'package:qrpay/agentlib/utils/custom_color.dart';
import 'package:qrpay/agentlib/utils/responsive_layout.dart';
import 'package:qrpay/agentlib/utils/size.dart';
import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/widgets/buttons/primary_button.dart';

sealed class BankAccount {}

final class NairaBankAccount extends BankAccount {}

final class DollarBankAccount extends BankAccount {}

class BankAccountScreen extends StatefulWidget {
  const BankAccountScreen({super.key, this.bankAccount});

  final BankAccount? bankAccount;

  @override
  State<BankAccountScreen> createState() => _BankAccountScreenState();
}

class _BankAccountScreenState extends State<BankAccountScreen> {
  BankAccount? selectedBankAccount;
  @override
  void initState() {
    super.initState();
    selectedBankAccount = widget.bankAccount;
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
          child: ListView(
            padding: const EdgeInsets.only(left: 3, right: 3),
            children: [
              verticalSpace(5),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          selectedBankAccount = NairaBankAccount();
                        });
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
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          selectedBankAccount = DollarBankAccount();
                        });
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
                ],
              ),
              verticalSpace(10),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text("Available Balance"),
              ),
              verticalSpace(10),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  "N7.90",
                  textScaler: TextScaler.linear(2),
                ),
              ),
              verticalSpace(10),
              const Padding(
                padding: EdgeInsets.all(4.0),
                child: Text(
                  "Pending Balance:\t N0.00",
                  textScaler: TextScaler.linear(2),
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
              Card(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ListTile(
                      title: const Text("Account Holder"),
                      subtitle: const Text(
                        "OMEIZA JAMES IDOWU",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      trailing: SvgPicture.asset(Assets.icon.details),
                    ),
                    ListTile(
                      title: const Text("Account number"),
                      subtitle: const Text(
                        "7650319318",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      trailing: SvgPicture.asset(Assets.icon.details),
                    ),
                    ListTile(
                      title: const Text("Bank name"),
                      subtitle: const Text(
                        "Wema Bank",
                        style: TextStyle(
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
              )
            ],
          ),
        ),
      ),
    );
  }
}
