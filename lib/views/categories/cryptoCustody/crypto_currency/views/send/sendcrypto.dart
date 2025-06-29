import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/Routes/app_route.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/colors.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/data.dart';

class Sendscreen extends StatefulWidget {
  const Sendscreen({super.key});

  @override
  State<Sendscreen> createState() => _SendscreenState();
}

class _SendscreenState extends State<Sendscreen> {
  @override
  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height.round();
    var w = MediaQuery.of(context).size.width.round();
    return Scaffold(
      backgroundColor: Appcolor.mainappcolor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(h * 0.02),
              child: Column(
                children: [
                  SizedBox(height: h * 0.04),
                  ListTile(
                    leading: InkWell(
                      onTap: () => Get.back(),
                      child: Icon(
                        Icons.arrow_drop_down,
                        color: Appcolor.textcolor,
                      ),
                    ),
                    title: Text(
                      'Send Crypto',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Appcolor.textcolor,
                      ),
                    ),
                  ),
                  Center(
                    child: TextField(
                      autocorrect: true,
                      decoration: InputDecoration(
                        hintText: 'Search',
                        prefixIcon: Icon(Icons.search),
                        isDense: true,
                        fillColor: const Color.fromARGB(213, 184, 182, 182),
                        filled: true,
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(h * 0.02),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Container(
              width: w.toDouble(),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(h * 0.01),
                  topRight: Radius.circular(h * 0.01),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(h * 0.02),
                child: Column(
                  children: [
                    Column(
                      children: List.generate(appdatalist.length, (index) {
                        return Column(
                          children: [
                            ListTile(
                              onTap: () =>
                                  Get.toNamed(Routes.sendcryptodetailscreen),
                              contentPadding: EdgeInsets.all(0),
                              minVerticalPadding: 0,
                              trailing: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [],
                              ),
                              title: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    appdatalist[index]['crypto'],
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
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
          ],
        ),
      ),
    );
  }
}
