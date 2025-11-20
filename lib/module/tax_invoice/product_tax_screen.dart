import 'dart:io';

import 'package:daiv/module/profile/data/model/product_order_details.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:permission_handler/permission_handler.dart';

Future<pw.Document> generateProductPdf(ProductOrderDetails details) async {
  final ByteData logoBytes = await rootBundle.load(AssetsPath.daivLogo);
  final Uint8List logo = logoBytes.buffer.asUint8List();
  final pdf = pw.Document();
  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: pw.EdgeInsets.zero,
      build: (context) {
        return pw.Container(
          width: double.infinity,
          height: double.infinity,
          padding: const pw.EdgeInsets.all(20),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.ClipOval(
                        child: pw.Image(pw.MemoryImage(logo),
                            width: 60, height: 60, fit: pw.BoxFit.cover),
                      ),
                      pw.SizedBox(height: 20),
                      pw.Text("Shipping Address",
                          style: pw.TextStyle(
                              fontSize: 12,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blueGrey)),
                      pw.SizedBox(height: 10),
                      pw.RichText(
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: "${details.address?.name}",
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.TextSpan(
                              text: "${details.address?.phoneNumber}",
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.blueGrey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // pw.Text("Ravi Kumar\n 9123456789",style: const pw.TextStyle(
                      //  fontSize: 12, color: PdfColors.grey900)),
                      pw.SizedBox(height: 10),
                      pw.Text(
                          "${details.address?.addressLine1}\n${details.address?.addressLine2}\n${details.address?.pinCode}",
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 10),
                      pw.Text("GSTIN: 09AABC1234C1Z5",
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 25),
                      pw.RichText(
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: " Order ID \n",
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.blueGrey,
                              ),
                            ),
                            pw.TextSpan(
                              text: "${details.orderId}",
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // pw.Text("Order ID \n ORD-20250318-1234",
                      //     style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text("TAX INVOICE",
                          style: pw.TextStyle(
                              fontSize: 18, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 20),
                      pw.Text("Sold By",
                          style: pw.TextStyle(
                            fontSize: 12,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 10),
                      pw.Text("Temple Name",
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 8),
                      pw.Text(
                          "1234, Business Park,\nMG Road, Bangalore,\nKarnataka, 560001, IN",
                          textAlign: pw.TextAlign.right,
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.Text("9876543210 | contact@temple.com",
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.Text("PAN: AALCT1234E",
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.Text("GSTIN: 29AALCT1234E1Z9",
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.RichText(
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: "  Invoice Number \n ",
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.blueGrey,
                              ),
                            ),
                            pw.TextSpan(
                              text: "INV-20250319-001",
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // pw.Text("Invoice Number \n INV-20250319-001",
                      //     style: pw.TextStyle(
                      //          fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 8),
                      pw.RichText(
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: "Invoice Date \n ",
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.blueGrey,
                              ),
                            ),
                            pw.TextSpan(
                              text:
                                  " ${details.orderDate?.year}-${details.orderDate?.month}-${details.orderDate?.day}",
                              style: pw.TextStyle(
                                fontWeight: pw.FontWeight.bold,
                                fontSize: 12,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // pw.Text("Invoice Date \n 2025-03-19",style: pw.TextStyle(
                      //     fontWeight: pw.FontWeight.bold)),
                    ],
                  ),
                ],
              ),
              pw.SizedBox(height: 20),
              pw.Table.fromTextArray(
                headers: [
                  'SL. NO.',
                  'DES',
                  'SKU',
                  'HSN/SAC',
                  'QTY',
                  'MRP',
                  'DISCOUNT',
                  'SELLING PRICE',
                  'TAX',
                  'TOTAL AMOUNT'
                ],
                data: [
                  [
                    '1',
                    'Product Name',
                    '00000000',
                    '84716040',
                    '6',
                    '200.00',
                    '20%',
                    '200.00',
                    '10.00',
                    '1200.00'
                  ],
                  [
                    '2',
                    'Product Name',
                    '00000000',
                    '84716090',
                    '4',
                    '750.00',
                    '20%',
                    '750.00',
                    '37.50',
                    '3000.00'
                  ],
                  [
                    '',
                    'Sub Total',
                    '',
                    '',
                    '',
                    '',
                    '',
                    '950.00',
                    '47.50',
                    '4200.00'
                  ],
                ],
                headerStyle:
                    pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                headerDecoration:
                    const pw.BoxDecoration(color: PdfColors.grey100),
                cellStyle:
                    pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                border: pw.TableBorder.symmetric(
                  inside:
                      const pw.BorderSide(color: PdfColors.grey100, width: 0),
                  outside:
                      const pw.BorderSide(color: PdfColors.grey100, width: 0),
                ),
                columnWidths: {
                  0: const pw.FixedColumnWidth(40), // SL. NO.
                  1: const pw.FlexColumnWidth(3), // DES (flexible, bigger)
                  2: const pw.FixedColumnWidth(60), // SKU
                  3: const pw.FixedColumnWidth(60), // HSN/SAC
                  4: const pw.FixedColumnWidth(30), // QTY
                  5: const pw.FixedColumnWidth(50), // MRP
                  6: const pw.FixedColumnWidth(60), // DISCO// UNT
                  7: const pw.FlexColumnWidth(2), // SELLING PRICE
                  8: const pw.FixedColumnWidth(50), // TAX
                  9: const pw.FlexColumnWidth(2), // TOTAL AMOUNT
                },
              ),
              pw.SizedBox(height: 20),
              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    pw.SizedBox(height: 10),
                    pw.RichText(
                      text: pw.TextSpan(
                        children: [
                          pw.TextSpan(
                            text: "Total :         ",
                            style: pw.TextStyle(
                              fontSize: 12,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blueGrey,
                            ),
                          ),
                          pw.TextSpan(
                            text: "  4200.00",
                            style: pw.TextStyle(
                              fontSize: 12,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    pw.SizedBox(height: 10),
                    pw.RichText(
                      text: pw.TextSpan(
                        children: [
                          pw.TextSpan(
                            text: "Convenience Fee :         ",
                            style: pw.TextStyle(
                              fontSize: 12,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blueGrey,
                            ),
                          ),
                          pw.TextSpan(
                            text: "  0.00",
                            style: pw.TextStyle(
                              fontSize: 12,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    pw.SizedBox(height: 10),
                    pw.RichText(
                      text: pw.TextSpan(
                        children: [
                          pw.TextSpan(
                            text: "Shipping Fee :         ",
                            style: pw.TextStyle(
                              fontSize: 12,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blueGrey,
                            ),
                          ),
                          pw.TextSpan(
                            text: "   0.00",
                            style: pw.TextStyle(
                              fontSize: 12,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    pw.SizedBox(height: 10),
                    pw.RichText(
                      text: pw.TextSpan(
                        children: [
                          pw.TextSpan(
                            text: "Coupon :           ",
                            style: pw.TextStyle(
                              fontSize: 12,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blueGrey,
                            ),
                          ),
                          pw.TextSpan(
                            text: "  0.00",
                            style: pw.TextStyle(
                              fontSize: 12,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    pw.SizedBox(height: 18),
                    pw.Text("Total Payable Amount: 4956.00",
                        style: pw.TextStyle(
                            fontSize: 12, fontWeight: pw.FontWeight.bold)),
                  ],

                  // children: [
                  //   pw.SizedBox(height: 10),
                  //   pw.Text("Total: 4200.00"),
                  //   pw.SizedBox(height: 10),
                  //   pw.Text("Convenience Fee: 0.00"),
                  //   pw.SizedBox(height: 10),
                  //   pw.Text("Shipping Fee: 0.00"),
                  //   pw.SizedBox(height: 10),
                  //   pw.Text("Coupon: 0.00"),
                  //   pw.SizedBox(height: 18),
                  //   pw.Text("Total Payable Amount: 4956.00",
                  //       style: pw.TextStyle(
                  //           fontSize: 12, fontWeight: pw.FontWeight.bold)),
                  // ],
                ),
              ),
              pw.SizedBox(height: 28),
              pw.Container(
                padding: pw.EdgeInsets.all(8),
                decoration: const pw.BoxDecoration(
                  border: pw.Border(
                    top: pw.BorderSide(
                      color: PdfColors.grey200,
                      width: 1,
                      style: pw.BorderStyle.dashed,
                    ),
                    bottom: pw.BorderSide(
                      color: PdfColors.grey200,
                      width: 1,
                      style: pw.BorderStyle.dashed,
                    ),
                  ),
                ),
                child: pw.RichText(
                  text: pw.TextSpan(
                    children: [
                      pw.TextSpan(
                        text: "Note: ",
                        style: pw.TextStyle(
                          fontSize: 12,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.blueGrey,
                        ),
                      ),
                      const pw.TextSpan(
                        text:
                            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus. Suspendisse lectus tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor.",
                        style: pw.TextStyle(
                          fontSize: 12,
                          color: PdfColors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );

  return pdf;
}

Future<void> saveProductPdfToDownloads(pw.Document pdf) async {
  // Request storage permission
  if (!await Permission.storage.isGranted) {
    await Permission.storage.request();
  }

  // if (await Permission.storage.isGranted) {
  final downloadsDir = Directory("/storage/emulated/0/Download");
  if (!downloadsDir.existsSync()) {
    downloadsDir.createSync(recursive: true);
  }
  final file = File("${downloadsDir.path}/invoice.pdf");
  await file.writeAsBytes(await pdf.save());
  print("PDF saved at: ${file.path}");
  // } else {
  //   print("Storage permission denied");
  // }
}
