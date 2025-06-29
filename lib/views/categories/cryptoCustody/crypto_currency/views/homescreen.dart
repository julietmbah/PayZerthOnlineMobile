import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/Routes/app_route.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/colors.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/data.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/images.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/views/assetscreen.dart';

class HomescreenCrypt extends StatefulWidget {
  const HomescreenCrypt({super.key});

  @override
  State<HomescreenCrypt> createState() => _HomescreenCryptState();
}

class _HomescreenCryptState extends State<HomescreenCrypt> {
  bool _isvisible = false;
  bool _iscopied = true;

  @override
  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height.round();
    var w = MediaQuery.of(context).size.width.round();
    return Scaffold(
      backgroundColor: Appcolor.mainappcolor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: h * 0.05),
            Padding(
              padding: EdgeInsets.all(h * 0.02),
              child: Column(
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.all(0),
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Camillus ugwu',
                          style: TextStyle(
                            color: Appcolor.textcolor,
                            fontSize: h * 0.02,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              'ID: 12345678',
                              style: TextStyle(
                                color: Appcolor.textcolor,
                                fontSize: h * 0.015,
                              ),
                            ),
                            SizedBox(width: w * 0.02),
                            InkWell(
                              onTap: () {
                                Clipboard.setData(
                                  const ClipboardData(text: '12345678'),
                                );
                                setState(() {
                                  _iscopied = !_iscopied;
                                });
                                Future.delayed(Duration(seconds: 2), () {
                                  if (mounted) {
                                    setState(() {
                                      _iscopied = true;
                                    });
                                  }
                                });

                                Get.snackbar('ID: 12345678', 'copied');
                              },
                              child: _iscopied
                                  ? Icon(Icons.copy, size: h * 0.02)
                                  : Icon(Icons.check),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: Icon(
                      Icons.search_sharp,
                      color: Appcolor.textcolor,
                      size: h * 0.03,
                    ),
                    leading: CircleAvatar(
                      radius: w * 0.05,
                      backgroundImage: AssetImage(Appimages.open),
                    ),
                  ),
                  SizedBox(height: h * 0.02),
                  Container(
                    height: h * 0.3,
                    width: w.toDouble(),
                    decoration: BoxDecoration(
                      color: Color.fromARGB(24, 28, 59, 83),
                      borderRadius: BorderRadius.circular(h * 0.01),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Wallet',
                                style: TextStyle(color: Appcolor.textcolor),
                              ),
                              SizedBox(width: w * 0.02),
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    _isvisible = !_isvisible;
                                  });
                                },
                                child: _isvisible
                                    ? Icon(
                                        Icons.visibility,
                                        color: Appcolor.textcolor,
                                        size: h * 0.025,
                                      )
                                    : Icon(
                                        Icons.visibility_off,
                                        color: Appcolor.textcolor,
                                        size: h * 0.025,
                                      ),
                              ),
                            ],
                          ),
                          SizedBox(height: h * 0.05),
                          _isvisible
                              ? Text(
                                  '360000 USD',
                                  style: TextStyle(
                                    fontSize: h * 0.04,
                                    color: Appcolor.textcolor,
                                  ),
                                )
                              : Text(
                                  '*****',
                                  style: TextStyle(
                                    fontSize: h * 0.04,
                                    color: Appcolor.textcolor,
                                  ),
                                ),
                          Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Get.toNamed(Routes.recievercrypto);
                                    },
                                    child: CircleAvatar(
                                      backgroundColor: const Color.fromARGB(
                                        157,
                                        76,
                                        175,
                                        79,
                                      ),
                                      radius: w * 0.05,
                                      child: Icon(
                                        Icons.download,
                                        size: h * 0.025,
                                        color: Appcolor.textcolor,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'Receive',
                                    style: TextStyle(
                                      color: Appcolor.textcolor,
                                      fontSize: h * 0.02,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Get.toNamed(Routes.sendcrypto);
                                    },
                                    child: CircleAvatar(
                                      backgroundColor: const Color.fromARGB(
                                        157,
                                        76,
                                        175,
                                        79,
                                      ),
                                      radius: w * 0.05,
                                      child: Icon(
                                        Icons.arrow_outward_outlined,
                                        size: h * 0.025,
                                        color: Appcolor.textcolor,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'send',
                                    style: TextStyle(
                                      color: Appcolor.textcolor,
                                      fontSize: h * 0.02,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  InkWell(
                                    onTap: () => Get.toNamed(Routes.deposit),
                                    child: CircleAvatar(
                                      backgroundColor: const Color.fromARGB(
                                        157,
                                        76,
                                        175,
                                        79,
                                      ),
                                      radius: w * 0.05,
                                      child: Icon(
                                        Icons.add,
                                        size: h * 0.025,
                                        color: Appcolor.textcolor,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'Deposit',
                                    style: TextStyle(
                                      color: Appcolor.textcolor,
                                      fontSize: h * 0.02,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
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
                    Center(
                      child: TextField(
                        autocorrect: true,
                        decoration: InputDecoration(
                          hintText: 'Search',
                          prefixIcon: Icon(Icons.search),
                          isDense: true,
                          fillColor: const Color.fromARGB(90, 184, 182, 182),
                          filled: true,
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(h * 0.02),
                          ),
                        ),
                      ),
                    ),
                    Column(
                      children: List.generate(appdatalist.length, (index) {
                        return Column(
                          children: [
                            ListTile(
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

      bottomNavigationBar: BottomNavigationBar(
        iconSize: h * 0.03,
        elevation: 10,
        selectedLabelStyle: TextStyle(fontSize: h * 0.02),
        onTap: (value) {
          if (value == 1) {
            Get.toNamed(Routes.assetscreen);
          }
        },
        unselectedLabelStyle: TextStyle(fontSize: h * 0.02),
        currentIndex: 0,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.wallet), label: 'Assets'),
        ],
      ),
    );
  }
}
