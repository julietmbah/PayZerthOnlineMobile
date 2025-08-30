import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:qrpay/userProviders/fcmbProvider.dart';
import 'package:share_plus/share_plus.dart';

class TransactionDetailsScreen extends StatelessWidget {
  final Transaction transaction;

  const TransactionDetailsScreen({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isCredit = transaction.transactionType == 'DEPOSIT';

    return Scaffold(
      backgroundColor: _getBackgroundColor(context),
      appBar: AppBar(
        backgroundColor: _getBackgroundColor(context),
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _getCardColor(context),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.arrow_back, color: _getTextColor(context)),
          ),
        ),
        title: Text(
          'Transaction Details',
          style: TextStyle(
            color: _getTextColor(context),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // App Icon
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _getCardColor(context),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Image.asset(
                    'assets/logo/ZerthLo.png',
                    width: 80,
                    height: 80,
                  ),
                  // const SizedBox(height: 16),
                 
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Transaction Details Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _getCardColor(context),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDetailRow(
                      'Transaction Type', transaction.transactionType),
                  _buildDetailRow('Reference Number', transaction.refNo),
                  _buildDetailRow('Amount',
                      '${transaction.currency} ${_formatAmount(transaction.amount)}'),
                  _buildDetailRow(
                      'Date',
                      DateFormat('MMM dd, yyyy HH:mm')
                          .format(DateTime.parse(transaction.date))),
                  _buildDetailRow('Running Balance',
                      '${transaction.currency} ${_formatAmount(transaction.runningBalance)}'),
                  _buildDetailRow('Status', isCredit ? 'Credit' : 'Debit'),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _printReceipt(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Print Receipt',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _shareReceipt(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: Colors.green, width: 2),
                      ),
                    ),
                    child: const Text(
                      'Share Receipt',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _printReceipt(BuildContext context) async {
    try {
      await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async {
          final pdfBytes = await _generateReceiptPdf();
          return Uint8List.fromList(pdfBytes);
        },
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error printing receipt: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _shareReceipt(BuildContext context) async {
    try {
      final pdfBytes = await _generateReceiptPdf();
      final directory = await getTemporaryDirectory();
      final file = File('${directory.path}/receipt_${transaction.refNo}.pdf');
      await file.writeAsBytes(pdfBytes);

      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'Transaction Receipt - ${transaction.refNo}',
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error sharing receipt: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<List<int>> _generateReceiptPdf() async {
    final pdf = pw.Document();
    final isCredit = transaction.transactionType == 'DEPOSIT';

    // Load the image
    final imageBytes = await rootBundle.load('assets/logo/ZerthLo.png');
    final image = pw.MemoryImage(imageBytes.buffer.asUint8List());

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              // Logo

              
              pw.Container(
                width: 60,
                height: 60,
                child: pw.Image(image),
              ),
              pw.SizedBox(height: 12),

              // Company Name
              // pw.Text(
              //   'ZERTHPAY',
              //   style: pw.TextStyle(
              //     fontSize: 20,
              //     fontWeight: pw.FontWeight.bold,
              //   ),
              // ),
              // pw.SizedBox(height: 8),
              pw.Text(
                'TRANSACTION RECEIPT',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              // Divider
              pw.Container(
                margin: const pw.EdgeInsets.symmetric(vertical: 16),
                height: 2,
                color: PdfColors.black,
              ),

              // Transaction Details
              _buildPosRow('TYPE:', transaction.transactionType),
              _buildPosRow('REF NO:', transaction.refNo),
              _buildPosRow('AMOUNT:',
                  '${transaction.currency} ${_formatAmount(transaction.amount)}'),
              _buildPosRow(
                  'DATE:',
                  DateFormat('dd/MM/yyyy HH:mm')
                      .format(DateTime.parse(transaction.date))),
              _buildPosRow('BALANCE:',
                  '${transaction.currency} ${_formatAmount(transaction.runningBalance)}'),
              _buildPosRow('STATUS:', isCredit ? 'CREDIT' : 'DEBIT'),

              // Divider
              pw.Container(
                margin: const pw.EdgeInsets.symmetric(vertical: 16),
                height: 2,
                color: PdfColors.black,
              ),

              // Footer
              pw.Text(
                'Thank you for using ZerthPay',
                style: const pw.TextStyle(fontSize: 12),
                textAlign: pw.TextAlign.center,
              ),
              pw.SizedBox(height: 8),
              pw.Text(
                DateFormat('dd/MM/yyyy HH:mm:ss').format(DateTime.now()),
                style: const pw.TextStyle(fontSize: 10),
                textAlign: pw.TextAlign.center,
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  pw.Widget _buildPosRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 8),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(
              fontSize: 12,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.Flexible(
            child: pw.Text(
              value,
              style: const pw.TextStyle(fontSize: 12),
              textAlign: pw.TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  String _formatAmount(String amount) {
    final formatter = NumberFormat('#,##0.00');
    return formatter.format(double.parse(amount));
  }

  Color _getBackgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF1A1B23)
        : const Color(0xFFF5F7FA);
  }

  Color _getCardColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF2A2D3A)
        : Colors.white;
  }

  Color _getTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : const Color(0xFF1A1B23);
  }
}
