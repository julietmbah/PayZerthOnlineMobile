import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/Routes/app_route.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/data.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/views/deposit/addcryptoscreen.dart';

class Depositcryptoscreen extends StatelessWidget {
  const Depositcryptoscreen({super.key});

  @override
  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height.round();
    var w = MediaQuery.of(context).size.width.round();
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(h * 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: h * 0.03),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () => Get.back(),
                    child: Icon(Icons.arrow_drop_down_outlined),
                  ),
                  Icon(Icons.search),
                ],
              ),
              Text(
                'Exchange Rate',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: h * 0.02),
              Column(
                children: List.generate(appdatalist.length, (index) {
                  return Column(
                    children: [
                      ListTile(
                        onTap: () => Get.to(Depositcryptoscreendetails()),
                        contentPadding: EdgeInsets.all(0),
                        minVerticalPadding: 0,
                        trailing: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              appdatalist[index]['naira'],
                              style: TextStyle(
                                fontSize: h * 0.02,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Container(
                              width: w * 0.4,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Icon(
                                    Icons.arrow_upward,
                                    color: Colors.green,
                                    size: h * 0.025,
                                  ),
                                  Text(
                                    appdatalist[index]['money'],
                                    style: TextStyle(fontSize: h * 0.02),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              appdatalist[index]['crypto'],
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            Text(
                              appdatalist[index]['price'],
                              style: TextStyle(fontSize: h * 0.02),
                            ),
                          ],
                        ),
                        leading: CircleAvatar(
                          radius: w * 0.06,
                          backgroundImage: AssetImage(
                            appdatalist[index]['image'],
                          ),
                        ),
                      ),
                      SizedBox(height: h * 0.02),
                    ],
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
