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

class CheckOutLogScreen extends StatelessWidget {
  CheckOutLogScreen({super.key, required this.controller});
  final TransactionController controller;

  PdfReceiptService receiptService = PdfReceiptService();

  @override
  Widget build(BuildContext context) {
    var data = controller.transactioData.data?.transactions?.checkout;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Dimensions.paddingSize * .3,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: Dimensions.heightSize * 1.5,
                ),
                data != null && data.isNotEmpty
                    ? ListView.separated(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        separatorBuilder: (_, index) => verticalSpace(4),
                        itemCount: data.length,
                        itemBuilder: (_, i) {
                          return _mainListWidget(i, data, context);
                        },
                      )
                    : Center(
                        child: NoDataWidget(
                          title: Strings.noTransaction.tr,
                        ),
                      ),
                SizedBox(
                  height: Dimensions.heightSize * 2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _mainListWidget(int i, List<Checkout> data, BuildContext context) {
    RxBool isExpansion = false.obs;

    return GestureDetector(
      onTap: () {
        isExpansion.value = !isExpansion.value;
      },
      child: Column(
        children: [
          TransactionWidget(
            status: data[i].status,
            amount: data[i].requestAmount ?? '',
            payableAmount: data[i].payable ?? '',
            title: data[i].transactionType ?? '',
            dateText: DateFormat.d().format(DateTime.parse(data[i].dateTime ?? '')),
            transaction: data[i].trx ?? '',
            monthText: DateFormat.MMM().format(DateTime.parse(data[i].dateTime ?? '')),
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
                    value: data[i].trx ?? '',
                  ),
                  ExpendedItemWidget(
                    title: 'sender'.tr,
                    value: data[i].sendingAccount ?? '',
                    textWrap: true,
                  ),
                  ExpendedItemWidget(
                    title: 'receiver'.tr,
                    value: data[i].receivingAccount ?? '',
                    textWrap: true,
                  ),
                  ExpendedItemWidget(
                    title: 'Remark'.tr,
                    value: data[i].transactionRemark ?? '',
                    textWrap: true,
                  ),
                  ExpendedItemWidget(
                    title: Strings.timeAndDate.tr,
                    value:
                    DateFormat('yyyy-MM-dd').format(DateTime.parse(data[i].dateTime ?? '')),
                  ),
                  PrimaryButton(
                    title: "Receipt",
                    onPressed: () async {
                      final receipt =
                      await receiptService.downloadTransReceipt(
                          status: data[i].status ?? '',
                          amount: data[i].requestAmount?? '',
                          title: data[i].transactionType ?? '',
                          transac: data[i].trx ?? '',
                          number:'', toen: '',
                          remar: data[i].transactionRemark ?? '', charges: '', recever: data[i].receivingAccount ?? '',
                          date: DateTime.parse(data[i].dateTime ?? ''),
                          tme: DateTime.parse(data[i].dateTime ?? ''),
                          sender: data[i].sendingAccount ?? ''
                      );
                      receiptService.saveReceipt(
                          'ZerthPay_${data[i].trx}', receipt);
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
