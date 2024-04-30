import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pdf;
import 'package:gestion_patients_flutter/models/appointment.dart';
import 'package:gestion_patients_flutter/models/report.dart';

class PdfGenerator {
  static Future<String> generateReportPdf({
  required Appointment appointment,
  required Report report,
  required String doctorName,
}) async {
  final reportPdf = pdf.Document();

 reportPdf.addPage(
      pdf.Page(
        build: (pdf.Context context) {
          return pdf.Column(
            crossAxisAlignment: pdf.CrossAxisAlignment.start,
            children: [
              pdf.Row(
                mainAxisAlignment: pdf.MainAxisAlignment.spaceBetween,
                children: [
                  pdf.Text(
                    'Clinique akdital',
                    style: pdf.TextStyle(fontSize: 22, fontWeight: pdf.FontWeight.bold),
                  ),
                 
                ],
              ),
              pdf.SizedBox(height: 20),
              pdf.Text(
                'Rapport Médical',
                style: pdf.TextStyle(fontSize: 20, fontWeight: pdf.FontWeight.bold, color: PdfColors.blue),
              ),
              pdf.SizedBox(height: 20),
              pdf.Column(
                crossAxisAlignment: pdf.CrossAxisAlignment.start,
                children: [
                  pdf.Row(
                    children: [
                      pdf.Text('Nom du médecin:', style: pdf.TextStyle(fontSize: 14, fontWeight: pdf.FontWeight.bold)),
                      pdf.SizedBox(width: 10),
                      pdf.Text(' $doctorName', style: pdf.TextStyle(fontSize: 14, fontWeight: pdf.FontWeight.normal)),
                    ],
                  ),
                  pdf.Row(
                    crossAxisAlignment: pdf.CrossAxisAlignment.start,

                    children: [
                      pdf.Text('Date du rendez-vous:', style: pdf.TextStyle(fontSize: 14, fontWeight: pdf.FontWeight.bold)),
                      pdf.SizedBox(width: 10),
                      pdf.Text(' ${appointment.date.toDate()}', style: pdf.TextStyle(fontSize: 14, fontWeight: pdf.FontWeight.normal)),
                    ],
                  ),
                  pdf.SizedBox(width: 20),
                  pdf.Column(
                    crossAxisAlignment: pdf.CrossAxisAlignment.start,

                    children: [
                      pdf.Text('Motif du rendez-vous:', style: pdf.TextStyle(fontSize: 14, fontWeight: pdf.FontWeight.bold)),
                      pdf.SizedBox(width: 10),
                      pdf.Text(' ${report.reason}', style: pdf.TextStyle(fontSize: 14, fontWeight: pdf.FontWeight.normal)),
                    ],
                  ),
                  pdf.Column(
                    crossAxisAlignment: pdf.CrossAxisAlignment.start,

                    children: [
                      pdf.Text('Diagnostic:', style: pdf.TextStyle(fontSize: 14, fontWeight: pdf.FontWeight.bold)),
                      pdf.SizedBox(width: 10),
                      pdf.Text(' ${report.diagnisis}', style: pdf.TextStyle(fontSize: 14, fontWeight: pdf.FontWeight.normal)),
                    ],
                  ),
                  pdf.Column(
                    crossAxisAlignment: pdf.CrossAxisAlignment.start,

                    children: [
                      pdf.Text('Examens:', style: pdf.TextStyle(fontSize: 14, fontWeight: pdf.FontWeight.bold)),
                      pdf.SizedBox(width: 10),
                      pdf.Text(' ${report.exams}', style: pdf.TextStyle(fontSize: 14, fontWeight: pdf.FontWeight.normal)),
                    ],
                  ),
                  pdf.Column(
                    crossAxisAlignment: pdf.CrossAxisAlignment.start,
                    children: [
                      pdf.Text('Traitement recommandé:', style: pdf.TextStyle(fontSize: 14, fontWeight: pdf.FontWeight.bold)),
                      pdf.SizedBox(width: 10),
                      pdf.Text(' ${report.treatement}', style: pdf.TextStyle(fontSize: 14, fontWeight: pdf.FontWeight.normal)),
                    ],
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
 if (!kIsWeb) {
    final directory = await getExternalStorageDirectory();
    final path = '${directory?.path}/rapport_medicale${DateTime.now().millisecondsSinceEpoch}.pdf';
    final file = File(path);
    await file.writeAsBytes(await reportPdf.save());
    return path;
  }
  final directory = await getTemporaryDirectory(); 
  final path = '${directory.path}/rapport_medicale_${DateTime.now().millisecondsSinceEpoch}.pdf';
  final file = File(path);
  await file.writeAsBytes(await reportPdf.save());
  return file.path.split('/').last; 
}

}
