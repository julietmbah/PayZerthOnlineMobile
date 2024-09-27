import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/agentlib/routes/routes.dart';
import 'package:qrpay/agentlib/utils/custom_color.dart';
import 'package:qrpay/agentlib/utils/dimensions.dart';
import 'package:qrpay/agentlib/utils/responsive_layout.dart';
import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/agentlib/widgets/drawer/save_recipients_widget.dart';

import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/backend/utils/status_data_widget.dart';
import 'package:qrpay/agentlib/controller/drawer/recipient/my_recipient/my_recipient_controller.dart';
import 'package:qrpay/agentlib/language/english.dart';

class SaveRecipientScreen extends StatelessWidget {
  SaveRecipientScreen({super.key});

  final controller = Get.put(MyRecipientController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        floatingActionButton: FloatingActionButton(
            backgroundColor: Theme.of(context).primaryColor,
            child: const Icon(
              Icons.add,
              color: CustomColor.whiteColor,
              size: 30,
            ),
            onPressed: () {
              Get.toNamed(Routes.addRecipientScreen);
            }),
        appBar: const AppBarWidget(
          text: Strings.recipients,
        ),
        body: Obx(
          () => controller.isLoading
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return controller.allRecepientData.data.receiverRecipients.isEmpty
        ? InkWell(
            onTap: () {
              Get.toNamed(Routes.addRecipientScreen);
            },
            child: const StatusDataWidget(
              text: Strings.noRecipientFound,
              icon: Icons.person_add_alt,
            ),
          )
        : ListView.builder(
            physics: const BouncingScrollPhysics(),
            padding:
                EdgeInsets.symmetric(horizontal: Dimensions.paddingSize * 0.76),
            itemCount:
                controller.allRecepientData.data.receiverRecipients.length,
            itemBuilder: (context, index) {
              var data = controller
                  .allRecepientData.data.receiverRecipients[index].obs;
              return SaveRecipientWidget(
                title: "${data.value.firstname} ${data.value.lastname}",
                subTitle: data.value.mobile,
                type: data.value.trxTypeName,
                onTap: (value) {
                  if (value == "Remove Recipient") {
                    Navigator.pop(context);
                    controller
                        .recipientDeleteApiProcess(id: data.value.id.toString())
                        .then(
                          (value) => controller.getMyRecipientData(),
                        );
                  } else if (value == "Edit Recipient") {
                    Navigator.pop(context);
                    controller.recipientEditApiProcess(
                        id: data.value.id.toString());
                  } else if (value == "Send") {
                  } else {}
                },
              );
            });
  }
}
