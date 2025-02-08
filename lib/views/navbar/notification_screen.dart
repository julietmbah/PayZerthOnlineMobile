import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:qrpay/widgets/bottom_navbar/notification_widget.dart';

import '../../backend/utils/custom_loading_api.dart';
import '../../backend/utils/no_data_widget.dart';
import '../../controller/navbar/notification_controller.dart';
import '../../merchantlib/utils/strings.dart';
import '../../utils/custom_color.dart';
import '../../utils/dimensions.dart';
import '../../utils/responsive_layout.dart';
import '../../widgets/text_labels/title_heading4_widget.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});

  final controller = Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        body: Obx(() => controller.isLoading
            ? const CustomLoadingAPI()
            : _bodyWidget(context)),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return controller.notificationModelData.data.notifications.isNotEmpty
        ? Padding(
            padding: const EdgeInsets.only(top: 34.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding:
                      EdgeInsets.only(left: Dimensions.marginSizeHorizontal),
                  child: TitleHeading4Widget(
                    text: Strings.notification,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.w500,
                    fontSize: Dimensions.headingTextSize1 * 0.8,
                    color: Get.isDarkMode
                        ? CustomColor.whiteColor
                        : CustomColor.primaryLightColor,
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: controller
                        .notificationModelData.data.notifications.length,
                    itemBuilder: (context, index) {
                      var data = controller
                          .notificationModelData.data.notifications[index];

                      return NotificationWidget(
                        subtitle: data.message,
                        title: data.title,
                        dateText: DateFormat.d().format(data.createdAt),
                        monthText: DateFormat.MMM().format(data.createdAt),
                      );
                    },
                  ),
                ),
              ],
            ),
          )
        : const NoDataWidget();
  }
}
