import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:qrpay/views/categories/pdf/pdf_receipt_service.dart';

import '../../../backend/model/transaction_log/transaction_log_model.dart';
import '../../../backend/utils/no_data_widget.dart';
import '../../../controller/drawer/transaction_controller.dart';
import '../../../language/english.dart';
import '../../../utils/custom_color.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/size.dart';
import '../../../widgets/bottom_navbar/transaction_history_widget.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/expended_item_widget.dart';

class WithdrawLogScreen extends StatelessWidget {
  WithdrawLogScreen({super.key, required this.controller});
  final TransactionController controller;

  final PdfReceiptService receiptService = PdfReceiptService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          final data = controller.filteredWithdraw;
          return data.isNotEmpty
              ? ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSize * .3,
                    vertical: Dimensions.heightSize * 1.5,
                  ),
                  separatorBuilder: (_, index) => verticalSpace(4),
                  itemCount: data.length,
                  itemBuilder: (_, i) {
                    final transaction = data[i];
                    return _mainListWidget(transaction, context);
                  },
                )
              : Center(
                  child: Padding(
                    padding: EdgeInsets.all(Dimensions.paddingSize),
                    child: NoDataWidget(
                      title: Strings.noTransaction.tr,
                    ),
                  ),
                );
        }),
      ),
    );
  }

  _mainListWidget(MoneyOut transaction, BuildContext context) {
    RxBool isExpansion = false.obs;
    return GestureDetector(
      onTap: () {
        isExpansion.value = !isExpansion.value;
      },
      child: Column(
        children: [
          TransactionWidget(
            status: transaction.status,
            amount: transaction.requestAmount ?? '',
            payableAmount: transaction.payable ?? '',
            title: transaction.transactionType ?? '',
            dateText: DateFormat.d().format(transaction.dateTime),
            transaction: transaction.trx,
            monthText: DateFormat.MMM().format(transaction.dateTime),
          ),
          Obx(() => Visibility(
                visible: isExpansion.value,
                child: Container(
                  margin: EdgeInsets.only(bottom: Dimensions.heightSize),
                  padding: EdgeInsets.all(Dimensions.paddingSize * .6),
                  decoration: BoxDecoration(
                    color: CustomColor.primaryLightColor.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(Dimensions.radius),
                  ),
                  child: Column(
                    children: [
                      ExpendedItemWidget(
                        title: Strings.transactionId.tr,
                        value: transaction.trx,
                      ),
                      ExpendedItemWidget(
                        title: Strings.exchangeRate.tr,
                        value: transaction.exchangeRate ?? '',
                      ),
                      ExpendedItemWidget(
                        title: Strings.feeAndCharge.tr,
                        value: transaction.totalCharge ?? '',
                      ),
                      ExpendedItemWidget(
                        title: Strings.currentBalance.tr,
                        value: transaction.currentBalance ?? '',
                      ),
                      ExpendedItemWidget(
                        title: Strings.timeAndDate.tr,
                        value:
                            DateFormat('yyyy-MM-dd').format(transaction.dateTime),
                      ),
                      PrimaryButton(
                        title: "Receipt",
                        onPressed: () async {
                          final receipt =
                              await receiptService.downloadTransReceipt(
                                  status: transaction.status ?? '',
                                  amount: transaction.requestAmount?? '',
                                  title: transaction.transactionType ?? '',
                                  transac: transaction.trx ?? '',
                                  number:'', toen: '',
                                  remar: '', charges:  transaction.totalCharge ?? '', recever: '',
                                  date: transaction.dateTime,
                                  tme: transaction.dateTime,
                                  sender: '');
                          receiptService.saveReceipt(
                              'ZerthPay_${transaction.trx}', receipt);
                        },
                      )
                    ],
                  ),
                ),
              ))
        ],
      ),
    );
  }
}
