import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:permission_handler/permission_handler.dart';

Future<pw.Document> generateSamagiriPdf(String data) async {
  final pdf = pw.Document();

  final items = data.split(',').map((e) => e.trim()).toList();

  pdf.addPage(
    pw.Page(
      build: (context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              "Samagiri List",
              style: pw.TextStyle(
                fontSize: 24,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 20),
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: List.generate(
                items.length,
                (index) => pw.Text("${index + 1}. ${items[index]}"),
              ),
            )
          ],
        );
      },
    ),
  );

  return pdf;
}

Future<bool> saveSamagiriPdfToDownloads(pw.Document pdf) async {
  try {
    if (!await Permission.storage.isGranted) {
      await Permission.storage.request();
    }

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
    final file = File("${dir.path}/samagiri_list.pdf");
    await file.writeAsBytes(await pdf.save());
    return true;
  } catch (e) {
    return false;
  }
}
