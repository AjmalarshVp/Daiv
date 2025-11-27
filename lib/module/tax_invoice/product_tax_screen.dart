import 'dart:io';

import 'package:daiv/module/profile/data/model/product_order_details.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:permission_handler/permission_handler.dart';

Future<pw.Document> generateProductPdf(List<ProductsInvoice> details) async {
  final ByteData logoBytes = await rootBundle.load(AssetsPath.daivLogo);
  final Uint8List logo = logoBytes.buffer.asUint8List();
  final pdf = pw.Document();
  int i = 0;
  for (ProductsInvoice data in details) {
    pdf.addPage(
      index: i,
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
                                text: "${data.userAddress?.name}",
                                style: pw.TextStyle(
                                  fontSize: 12,
                                  fontWeight: pw.FontWeight.bold,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.TextSpan(
                                text: " ${data.userAddress?.phoneNumber}",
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
                            "${data.userAddress?.addressLine1}\n${data.userAddress?.addressLine2}\n${data.userAddress?.pinCode}",
                            style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blueGrey,
                            )),
                        pw.SizedBox(height: 10),
                        pw.Text("GSTIN: ${data.userGst}",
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
                                text: "${data.orderId}",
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
                        pw.Text(data.sellerName ?? '',
                            style:
                                pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                        pw.SizedBox(height: 8),
                        pw.Text("${data.sellerAddress}",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blueGrey,
                            )),
                        pw.SizedBox(height: 8),
                        pw.Text(
                            "${data.sellerPhoneNumber} | ${data.sellerEmail}",
                            style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blueGrey,
                            )),
                        pw.SizedBox(height: 8),
                        pw.Text("PAN: ${data.sellerPan}",
                            style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blueGrey,
                            )),
                        pw.SizedBox(height: 8),
                        pw.Text("GSTIN: ${data.sellerGst}",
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
                                text: data.invoiceId,
                                style: pw.TextStyle(
                                  fontSize: 12,
                                  fontWeight: pw.FontWeight.bold,
                                  color: PdfColors.black,
                                ),
                              ),
                            ],
                          ),
                        ),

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
                                    " ${data.orderDate?.year}-${data.orderDate?.month}-${data.orderDate?.day}",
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
                    ...List.generate(data.productInvoice?.length ?? 0, (idx) {
                      return [
                        (idx + 1).toString(),
                        data.productInvoice?[idx].productName,
                        data.productInvoice?[idx].sku,
                        data.productInvoice?[idx].hsn,
                        data.productInvoice?[idx].quantity,
                        data.productInvoice?[idx].mrp,
                        '${data.productInvoice?[idx].discountPercentage}%',
                        data.productInvoice?[idx].sellingPrice,
                        data.productInvoice?[idx].taxAmount,
                        data.productInvoice?[idx].totalAmount,
                      ];
                    }),
                  ],
                  headerStyle: pw.TextStyle(
                      fontSize: 10, fontWeight: pw.FontWeight.bold),
                  headerDecoration:
                      const pw.BoxDecoration(color: PdfColors.grey100),
                  cellStyle: pw.TextStyle(
                      fontSize: 10, fontWeight: pw.FontWeight.bold),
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
                              text: "  ${data.subTotalTotalAmount}",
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
                              text: "  ${data.convenienceFee}",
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
                              text: "   ${data.totalShippingFee}",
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
                              text: "  ${data.coupon}",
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
                      pw.Text(
                          "Total Payable Amount: ${data.totalPayableAmount}",
                          style: pw.TextStyle(
                              fontSize: 12, fontWeight: pw.FontWeight.bold)),
                    ],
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
                          text: "Declaration: ",
                          style: pw.TextStyle(
                            fontSize: 12,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          ),
                        ),
                        const pw.TextSpan(
                          text:
                              "This is a computer-generated invoice and does not require a signature.",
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
    i++;
  }

  return pdf;
}

Future<bool> saveProductPdfToDownloads(pw.Document pdf) async {
  try {
    if (!await Permission.manageExternalStorage.isGranted) {
      await Permission.manageExternalStorage.request();
    }

    // if (await Permission.storage.isGranted) {
    Directory dir;

    if (Platform.isAndroid) {
      if (!await Permission.manageExternalStorage.isGranted) {
        await Permission.manageExternalStorage.request();
      }

      dir = Directory("/storage/emulated/0/Download");
      if (!dir.existsSync()) {
        dir.createSync(recursive: true);
      }
    } else {
      dir = await getApplicationDocumentsDirectory();
    }
    final file = File("${dir.path}/invoice.pdf");
    await file.writeAsBytes(await pdf.save());
    return true;
  } catch (e) {
    return false;
  }
}
