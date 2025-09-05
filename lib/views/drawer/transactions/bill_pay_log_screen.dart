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

class BillPayLogScreen extends StatelessWidget {
  BillPayLogScreen({super.key, required this.controller});
  final TransactionController controller;

  final PdfReceiptService receiptService = PdfReceiptService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Obx(() {
          final data = controller.filteredBillPay;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: Dimensions.heightSize * 1.5,
              ),
              Expanded(
                child: data.isNotEmpty
                    ? ListView.separated(
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.symmetric(
                          horizontal: Dimensions.paddingSize * .3,
                        ),
                        separatorBuilder: (_, index) => verticalSpace(4),
                        itemCount: data.length,
                        itemBuilder: (_, i) {
                          return _mainListWidget(data[i], context);
                        },
                      )
                    : NoDataWidget(
                        title: Strings.noTransaction.tr,
                      ),
              ),
            ],
          );
        }),
      ),
    );
  }

  _mainListWidget(BillPay transaction, BuildContext context) {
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
            dateText:
                DateFormat.d().format(DateTime.parse(transaction.dateTime ?? '')),
            transaction: transaction.trx ?? '',
            monthText:
                DateFormat.MMM().format(DateTime.parse(transaction.dateTime ?? '')),
          ),
          Obx(() => Visibility(
                visible: isExpansion.value,
                child: Container(
                  padding: EdgeInsets.all(Dimensions.paddingSize * .6),
                  decoration: BoxDecoration(
                    color: CustomColor.primaryLightColor.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(Dimensions.radius),
                  ),
                  child: Column(
                    children: [
                      ExpendedItemWidget(
                        title: Strings.transactionId.tr,
                        value: transaction.trx ?? '',
                        // value: data[i].trx ?? '',
                      ),
                      ExpendedItemWidget(
                        title: 'Amount'.tr,
                        value: transaction.billAmount ?? '',
                      ),
                      ExpendedItemWidget(
                        title: 'Provider'.tr,
                        value: transaction.billProvider ?? '',
                      ),
                      ExpendedItemWidget(
                        title: 'Electricity Token'.tr,
                        value: transaction.electricityToken ?? '',
                      ),
                      ExpendedItemWidget(
                        title: Strings.feesAndCharges.tr,
                        value: transaction.totalCharge ?? '',
                      ),
                      ExpendedItemWidget(
                        title: Strings.currentBalance.tr,
                        value: transaction.currentBalance ?? '',
                      ),
                      ExpendedItemWidget(
                        title: Strings.timeAndDate.tr,
                        value:
                            DateFormat('yyyy-MM-dd').format(DateTime.parse(transaction.dateTime ?? '')),
                      ),
                      PrimaryButton(
                        title: "Receipt",
                        onPressed: () async {
                          final receipt =
                              await receiptService.downloadTransReceipt(
                                  status: transaction.status ?? '',
                                  amount: transaction.requestAmount ?? '',
                                  title: transaction.transactionType ?? '',
                                  transac: transaction.trx ?? '',
                                  number: transaction.meterNumber ?? '',
                                  toen: transaction.electricityToken ?? '',
                                  remar: '',
                                  charges: transaction.totalCharge ?? '',
                                  recever: transaction.meterNumber ?? '',
                                  date: DateTime.parse(transaction.dateTime ?? ''),
                                  tme: DateTime.parse(transaction.dateTime ?? ''),
                                  sender: transaction.billProvider ?? '');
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
