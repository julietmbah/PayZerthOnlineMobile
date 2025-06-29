import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/constants/colors.dart';


class Depositcryptoscreendetails extends StatelessWidget {
  const Depositcryptoscreendetails({super.key});

  @override
  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height.round();
    var w = MediaQuery.of(context).size.width.round();
    return Scaffold(
      backgroundColor: Appcolor.mainappcolor,
      appBar: AppBar(
        backgroundColor: Appcolor.mainappcolor,
        leading: InkWell(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_drop_down, color: Colors.white),
        ),
        centerTitle: true,
        title: Text('Deposit Solana', style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: EdgeInsets.all(h * 0.02),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: h * 0.02),

            Text('Crypto', style: TextStyle(color: Colors.white)),
            SizedBox(height: h * 0.02),
            Center(
              child: TextField(
                autocorrect: true,
                decoration: InputDecoration(
                  hintText: 'Solana',
                  isDense: true,
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(borderSide: BorderSide.none),
                ),
              ),
            ),
            SizedBox(height: h * 0.02),

            Text('Amount', style: TextStyle(color: Colors.white)),
            SizedBox(height: h * 0.02),
            Center(
              child: TextField(
                autocorrect: true,
                decoration: InputDecoration(
                  hintText: '0.000',
                  isDense: true,
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(borderSide: BorderSide.none),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('sol bal: 2000', style: TextStyle(color: Colors.white)),
              ],
            ),
            SizedBox(height: h * 0.02),

            Text('Reciepient Id', style: TextStyle(color: Colors.white)),
            SizedBox(height: h * 0.02),
            Center(
              child: TextField(
                autocorrect: true,
                decoration: InputDecoration(
                  hintText: '12345568',
                  isDense: true,
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(borderSide: BorderSide.none),
                ),
              ),
            ),
            SizedBox(height: h * 0.03),
            Container(
              alignment: Alignment.center,
              height: h * 0.08,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 0, 33, 59),
                borderRadius: BorderRadius.circular(h * 0.03),
              ),
              width: w.toDouble(),
              child: Text(
                'Send',
                style: TextStyle(color: Colors.white, fontSize: h * 0.024),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
