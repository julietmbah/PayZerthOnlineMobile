import 'package:flutter/material.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/colors.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/colors.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/data.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/images.dart';

class AssetScreen extends StatelessWidget {
  const AssetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height;
    var w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Appcolor.mainappcolor,
      appBar: AppBar(
        backgroundColor: Appcolor.mainappcolor,
        elevation: 0,
        title: Text('My Assets', style: TextStyle(color: Appcolor.textcolor)),
        iconTheme: IconThemeData(color: Appcolor.textcolor),
      ),
      body: Padding(
        padding: EdgeInsets.all(h * 0.02),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User info
            Container(
              padding: EdgeInsets.all(h * 0.02),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(h * 0.015),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Name: Camillus',
                    style: TextStyle(
                      fontSize: h * 0.022,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: h * 0.01),
                  Text(
                    'Email: ugwucamillusifeanyichukwu@gmail.com',
                    style: TextStyle(fontSize: h * 0.02),
                  ),
                ],
              ),
            ),

            SizedBox(height: h * 0.03),

            Text(
              'Available Assets',
              style: TextStyle(
                color: Appcolor.textcolor,
                fontSize: h * 0.025,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: h * 0.015),

            Expanded(
              child: ListView.builder(
                itemCount: appdatalist2.length,
                itemBuilder: (context, index) {
                  final asset = appdatalist2[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(h * 0.015),
                    ),
                    margin: EdgeInsets.only(bottom: h * 0.015),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: AssetImage(asset['image']),
                      ),
                      title: Text(
                        asset['crypto'],
                        style: TextStyle(
                          fontSize: h * 0.022,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        asset['price'],
                        style: TextStyle(fontSize: h * 0.02),
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            asset['naira'],
                            style: TextStyle(
                              fontSize: h * 0.02,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            asset['money'],
                            style: TextStyle(fontSize: h * 0.017),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
