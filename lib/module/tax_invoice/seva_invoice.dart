import 'dart:io';

import 'package:daiv/module/profile/data/model/puja_order_detail.dart';
import 'package:daiv/module/profile/data/model/pujari_booked_model.dart';
import 'package:daiv/module/profile/data/model/seva_details_model.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:permission_handler/permission_handler.dart';

Future<pw.Document> generateSevaPdf(SevaInvoice data) async {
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
                      pw.SizedBox(height: 10),
                      pw.RichText(
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: data.cashfreeOrderData?.customerDetails
                                      ?.customerName ??
                                  '',
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.TextSpan(
                              text:
                                  ' ${data.cashfreeOrderData?.customerDetails?.customerPhone}',
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.blueGrey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      pw.SizedBox(height: 10),
                      pw.SizedBox(height: 25),
                      pw.RichText(
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: "Order ID \n",
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.blueGrey,
                              ),
                            ),
                            pw.TextSpan(
                              text: data.orderId,
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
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
                      pw.Text(data.templeDetailsResponse?.templeName ?? "",
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 10),
                      pw.Text(
                          "${data.templeDetailsResponse?.address} ${data.templeDetailsResponse?.pinCode}",
                          textAlign: pw.TextAlign.right,
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.Text(
                          "${data.templeDetailsResponse?.templePhoneNumber} | ${data.templeDetailsResponse?.templeWebsite}",
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.Text("PAN: ${data.templeDetailsResponse?.panNumber}",
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.Text("GSTIN: ${data.templeDetailsResponse?.gstNumber}",
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.RichText(
                        textAlign: pw.TextAlign.right,
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: "Invoice Number \n ",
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
                                  " ${data.cashfreeOrderData?.createdAt?.year}-${data.cashfreeOrderData?.createdAt?.month}-${data.cashfreeOrderData?.createdAt?.day}",
                              style: pw.TextStyle(
                                fontWeight: pw.FontWeight.bold,
                                fontSize: 12,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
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
                  ...List.generate(data.productInvoiceDetails?.length ?? 0,
                      (index) {
                    return [
                      (index + 1).toString(),
                      data.productInvoiceDetails?[index].sewaName,
                      data.productInvoiceDetails?[index].sku,
                      data.productInvoiceDetails?[index].hsn,
                      data.productInvoiceDetails?[index].quantity,
                      data.productInvoiceDetails?[index].price,
                      '${data.productInvoiceDetails?[index].discount}%',
                      data.productInvoiceDetails?[index].sellingPrice,
                      data.productInvoiceDetails?[index].sellingPrice,
                      data.productInvoiceDetails?[index].tax,
                      data.productInvoiceDetails?[index].totalAmount,
                    ];
                  }),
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
                  6: const pw.FixedColumnWidth(60), // DISCOUNT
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
                            text: data.subTotal.toString(),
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
                            text: data.convenienceFee.toString(),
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
                            text: data.shippingPrice.toString(),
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
                            text: data.coupon.toString(),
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
                    pw.Text("Total Payable Amount: ${data.grandTotalAmount}",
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

  return pdf;
}

Future<pw.Document> generatePujariPdf(PujariInvoiceData data) async {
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
                      pw.SizedBox(height: 10),
                      pw.RichText(
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: data.cashfreeOrderData?.customerDetails
                                      ?.customerName ??
                                  '',
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.TextSpan(
                              text:
                                  ' ${data.cashfreeOrderData?.customerDetails?.customerPhone}',
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.blueGrey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      pw.SizedBox(height: 10),
                      pw.SizedBox(height: 25),
                      pw.RichText(
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: "Order ID \n",
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.blueGrey,
                              ),
                            ),
                            pw.TextSpan(
                              text: data.orderId,
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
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
                      pw.Text(data.purohitData?.purohitName ?? "",
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 10),
                      pw.Text("${data.purohitData?.address} ",
                          textAlign: pw.TextAlign.right,
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.Text(
                          "${data.purohitData?.phoneNumber} | ${data.purohitData?.email}",
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.Text("PAN: ${data.purohitData?.panNo}",
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.Text("GSTIN: ${data.purohitData?.gstNo}",
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.RichText(
                        textAlign: pw.TextAlign.right,
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: "Invoice Number \n ",
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.blueGrey,
                              ),
                            ),
                            pw.TextSpan(
                              text: data.invoiceNo,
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
                                  " ${data.invoiceDate?.year}-${data.invoiceDate?.month}-${data.invoiceDate?.day}",
                              style: pw.TextStyle(
                                fontWeight: pw.FontWeight.bold,
                                fontSize: 12,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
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
                  ...List.generate(data.pujaItems?.length ?? 0, (index) {
                    return [
                      (index + 1).toString(),
                      data.pujaItems?[index].pujaName,
                      00000000,
                      data.pujaItems?[index].hsn,
                      data.pujaItems?[index].quantity,
                      data.pujaItems?[index].sellingPrice,
                      '${data.pujaItems?[index].discountPercentage}%',
                      data.pujaItems?[index].sellingPrice,
                      data.pujaItems?[index].sellingPrice,
                      data.pujaItems?[index].tax,
                      data.pujaItems?[index].totalAmount,
                    ];
                  }),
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
                  6: const pw.FixedColumnWidth(60), // DISCOUNT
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
                            text: data.totalSp.toString(),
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
                            text: data.convenienceFee.toString(),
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
                            text: data.shippingFee.toString(),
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
                            text: data.coupon.toString(),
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
                    pw.Text("Total Payable Amount: ${data.totalPayableAmount}",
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

  return pdf;
}

Future<pw.Document> generatePujaPdf(InvoiceData data) async {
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
                      pw.SizedBox(height: 10),
                      pw.RichText(
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: data.cashfreeOrderData?.customerDetails
                                      ?.customerName ??
                                  '',
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.TextSpan(
                              text:
                                  ' ${data.cashfreeOrderData?.customerDetails?.customerPhone}',
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.blueGrey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      pw.SizedBox(height: 10),
                      pw.SizedBox(height: 25),
                      pw.RichText(
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: "Order ID \n",
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.blueGrey,
                              ),
                            ),
                            pw.TextSpan(
                              text: data.orderId,
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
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
                      pw.Text("DAIVBHARATHI TECHNOLOGIES LLP",
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 10),
                      pw.Text(
                          "63, 1st main, 7th block, Koramangala, Bengaluru - 560095",
                          textAlign: pw.TextAlign.right,
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.Text("+91 6364926703 | support@daiv.co.in",
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.Text("PAN: AAXFD5902D",
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.Text("GSTIN: 29AAXFD5902D1Z7",
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey,
                          )),
                      pw.SizedBox(height: 8),
                      pw.RichText(
                        textAlign: pw.TextAlign.right,
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: "Invoice Number \n ",
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.blueGrey,
                              ),
                            ),
                            pw.TextSpan(
                              text: data.invoiceNo,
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
                                  " ${data.cashfreeOrderData?.createdAt?.year}-${data.cashfreeOrderData?.createdAt?.month}-${data.cashfreeOrderData?.createdAt?.day}",
                              style: pw.TextStyle(
                                fontWeight: pw.FontWeight.bold,
                                fontSize: 12,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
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
                  ...List.generate(data.pujaItems?.length ?? 0, (index) {
                    return [
                      (index + 1).toString(),
                      data.pujaItems?[index].pujaTitle,
                      '',
                      '',
                      '',
                      data.pujaItems?[index].totalAmount,
                      '${data.pujaItems?[index].discountPercentage}%',
                      data.pujaItems?[index].sellingPrice,
                      data.pujaItems?[index].sellingPrice,
                      data.pujaItems?[index].tax,
                      data.pujaItems?[index].totalAmount,
                    ];
                  }),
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
                  6: const pw.FixedColumnWidth(60), // DISCOUNT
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
                            text: data.totalAmount.toString(),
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
                            text: data.convenienceFee.toString(),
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
                            text: data.shippingFee.toString(),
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
                            text: data.coupon.toString(),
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
                    pw.Text("Total Payable Amount: ${data.totalPayableAmount}",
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

  return pdf;
}

Future<bool> saveSevaPdfToDownloads(pw.Document pdf) async {
  try {
    // Request storage permission
    if (!await Permission.storage.isGranted) {
      await Permission.storage.request();
    }

    // if (await Permission.storage.isGranted) {
    Directory dir;

    if (Platform.isAndroid) {
      if (!await Permission.storage.isGranted) {
        await Permission.storage.request();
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
