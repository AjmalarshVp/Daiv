// import '../../common_import.dart';
// import '../../utils/constants/assets_path.dart';
//
// class TaxScreen extends StatefulWidget {
//   const TaxScreen({super.key});
//
//   @override
//   State<TaxScreen> createState() => _TaxScreenState();
// }
//
// class _TaxScreenState extends State<TaxScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Container(
//             margin: const EdgeInsets.all(16),
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(16),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // 🔹 Header: Shipping + Invoice
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Shipping Address
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               CircleAvatar(
//                                 radius: 30,
//                                 backgroundColor: Colors.orange,
//                                 child: Image.asset(
//                                   AssetsPath.daivLogo,
//                                   width: 30,
//                                   height: 30,
//                                 ),
//                               ),
//                               const SizedBox(height: 12),
//                               const Text("Shipping Address",
//                                   style: TextStyle(
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.bold)),
//                               const SizedBox(height: 4),
//                               const Text("Ravi Kumar | 9123456789"),
//                               const Text(
//                                 "5678, Industrial Complex,\nSector 15, Noida, Uttar Pradesh, 201301, IN",
//                               ),
//                               const Text("GSTIN: 09AABC1234C1Z5"),
//                               const SizedBox(height: 8),
//                               const Text("Order ID: ORD-20250318-1234",
//                                   style: TextStyle(fontWeight: FontWeight.bold)),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(width: 16),
//                         // Invoice Details
//                         const Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.end,
//                             children: [
//                               Text("TAX INVOICE",
//                                   style: TextStyle(
//                                       fontSize: 18, fontWeight: FontWeight.bold)),
//                               SizedBox(height: 8),
//                               Text("Sold By"),
//                               Text("Temple Name",
//                                   style: TextStyle(fontWeight: FontWeight.bold)),
//                               Text(
//                                 "1234, Business Park,\n MG Road,Bangalore,\n Karnataka, 560001, IN",
//                                 textAlign: TextAlign.end,
//                               ),
//                               Text("9876543210 | contact@temple.com",textAlign: TextAlign.end,),
//                               Text("PAN: AALCT1234E"),
//                               Text("GSTIN: 29AALCT1234E1Z9"),
//                               SizedBox(height: 12),
//                               Text("Invoice Number: INV-20250319-001",textAlign: TextAlign.end,),
//                               Text("Invoice Date: 2025-03-19"),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 24),
//                   ],
//                 ),
//
//                 // 🔹 Product Table (horizontal scroll for mobile)
//                 SingleChildScrollView(
//                   scrollDirection: Axis.horizontal,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Table Header
//                       Container(
//                         color: Colors.grey[200],
//                         padding: const EdgeInsets.all(8),
//                         child: const Row(
//                           children: [
//                             _TableCell("SL. NO.", width: 50),
//                             _TableCell("DES", width: 120),
//                             _TableCell("SKU", width: 80),
//                             _TableCell("HSN/SAC", width: 80),
//                             _TableCell("QTY", width: 40),
//                             _TableCell("MRP", width: 60),
//                             _TableCell("DISCOUNT", width: 60),
//                             _TableCell("SELLING PRICE", width: 100),
//                             _TableCell("TAX", width: 60),
//                             _TableCell("TOTAL AMOUNT", width: 100),
//                           ],
//                         ),
//                       ),
//
//                       // Product Rows
//                       ...[
//                         {
//                           "sl": "1",
//                           "des": "Product Name",
//                           "sku": "00000000",
//                           "hsn": "84716040",
//                           "qty": "6",
//                           "mrp": "₹200.00",
//                           "discount": "20%",
//                           "price": "₹200.00",
//                           "tax": "₹10.00",
//                           "total": "₹1200.00"
//                         },
//                         {
//                           "sl": "2",
//                           "des": "Product Name",
//                           "sku": "00000000",
//                           "hsn": "84716090",
//                           "qty": "4",
//                           "mrp": "₹750.00",
//                           "discount": "20%",
//                           "price": "₹750.00",
//                           "tax": "₹37.50",
//                           "total": "₹3000.00"
//                         }
//                       ].map((product) {
//                         return Container(
//                           padding: const EdgeInsets.all(8),
//                           child: Row(
//                             children: [
//                               _TableCell(product["sl"]!, width: 50),
//                               _TableCell(product["des"]!, width: 120),
//                               _TableCell(product["sku"]!, width: 80),
//                               _TableCell(product["hsn"]!, width: 80),
//                               _TableCell(product["qty"]!, width: 40),
//                               _TableCell(product["mrp"]!, width: 60),
//                               _TableCell(product["discount"]!, width: 60),
//                               _TableCell(product["price"]!, width: 100),
//                               _TableCell(product["tax"]!, width: 60),
//                               _TableCell(product["total"]!, width: 100),
//                             ],
//                           ),
//                         );
//                       }).toList(),
//                     ],
//                   ),
//                 ),
//
//                 const Divider(thickness: 1),
//                 const SizedBox(height: 12),
//
//                 // Totals
//                 const Align(
//                   alignment: Alignment.centerRight,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: [
//                       Text("Sub Total: ₹4200.00"),
//                       Text("Convenience Fee: 0.00"),
//                       Text("Shipping Fee: 0.00"),
//                       Text("Coupon: 0.00"),
//                       SizedBox(height: 8),
//                       Text(
//                         "Total Payable Amount: ₹4956.00",
//                         style:
//                         TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(height: 20),
//                 const Text(
//                   "Note: Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus.",
//                   style: TextStyle(fontSize: 12),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class _TableCell extends StatelessWidget {
//   final String text;
//   final double width;
//
//   const _TableCell(this.text, {required this.width});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: width,
//       padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
//       child: Text(
//         text,
//         style: const TextStyle(fontSize: 12),
//       ),
//     );
//   }
// }

import 'dart:io';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class ProductTaxScreen extends StatelessWidget {
  const ProductTaxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tax Invoice PDF")),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            final pdf = await _generatePdf();
            await _savePdfToDownloads(pdf);
          },
          child: const Text("Download PDF"),
        ),
      ),
    );
  }

  Future<pw.Document> _generatePdf() async {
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
                                fontSize: 12, fontWeight: pw.FontWeight.bold,color: PdfColors.blueGrey)),
                        pw.SizedBox(height: 10),
                        pw.RichText(
                          text: pw.TextSpan(
                            children: [
                              pw.TextSpan(
                                text: "Ravi Kumar ",
                                style: pw.TextStyle(
                                  fontSize: 12,
                                  fontWeight: pw.FontWeight.bold,
                                  color: PdfColors.black,
                                ),
                              ),
                               pw.TextSpan(
                                text: "9123456789",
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
                        pw.Text("5678, Industrial Complex,\nSector 15, Noida, utter\n Predhesh, 201301, IN",
                            style: pw.TextStyle(fontWeight: pw.FontWeight.bold,color: PdfColors.blueGrey,)),
                        pw.SizedBox(height: 10),
                        pw.Text("GSTIN: 09AABC1234C1Z5",
                            style: pw.TextStyle(fontWeight: pw.FontWeight.bold,color: PdfColors.blueGrey,)),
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
                                text: " ORD-20250318-1234",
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
                        pw.Text("Sold By",style: pw.TextStyle(
                            fontSize: 12, fontWeight: pw.FontWeight.bold,color: PdfColors.blueGrey,)),
                        pw.SizedBox(height: 10),
                        pw.Text("Temple Name",
                            style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                        pw.SizedBox(height: 8),
                        pw.Text(
                            "1234, Business Park,\nMG Road, Bangalore,\nKarnataka, 560001, IN",
                            textAlign: pw.TextAlign.right,style: pw.TextStyle(fontWeight: pw.FontWeight.bold,color: PdfColors.blueGrey,)),
                        pw.SizedBox(height: 8),
                        pw.Text("9876543210 | contact@temple.com",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,color: PdfColors.blueGrey,)),
                        pw.SizedBox(height: 8),
                        pw.Text("PAN: AALCT1234E",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,color: PdfColors.blueGrey,)),
                        pw.SizedBox(height: 8),
                        pw.Text("GSTIN: 29AALCT1234E1Z9",style: pw.TextStyle(fontWeight: pw.FontWeight.bold,color: PdfColors.blueGrey,)),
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
                                text: " 2025-03-19",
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
                    ['1','Product Name','00000000','84716040','6','200.00','20%','200.00','10.00','1200.00'],
                    ['2','Product Name','00000000','84716090','4','750.00','20%','750.00','37.50','3000.00'],
                    ['', 'Sub Total','','','','','','950.00','47.50','4200.00'],
                  ],
                  headerStyle:  pw.TextStyle(fontSize: 10,fontWeight: pw.FontWeight.bold),
                  headerDecoration: const pw.BoxDecoration(color: PdfColors.grey100),
                  cellStyle:  pw.TextStyle(fontSize: 10,fontWeight: pw.FontWeight.bold),
                  border: pw.TableBorder.symmetric(
                    inside: const pw.BorderSide(color: PdfColors.grey100, width: 0),
                    outside: const pw.BorderSide(color: PdfColors.grey100, width: 0),
                  ),
                  columnWidths: {
                    0: const pw.FixedColumnWidth(40),   // SL. NO.
                    1: const pw.FlexColumnWidth(3),     // DES (flexible, bigger)
                    2: const pw.FixedColumnWidth(60),   // SKU
                    3: const pw.FixedColumnWidth(60),   // HSN/SAC
                    4: const pw.FixedColumnWidth(30),   // QTY
                    5: const pw.FixedColumnWidth(50),   // MRP
                    6: const pw.FixedColumnWidth(60),   // DISCO// UNT
                    7: const pw.FlexColumnWidth(2),     // SELLING PRICE
                    8: const pw.FixedColumnWidth(50),   // TAX
                    9: const pw.FlexColumnWidth(2),     // TOTAL AMOUNT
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

  /// Save PDF to Downloads folder
  Future<void> _savePdfToDownloads(pw.Document pdf) async {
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
}
