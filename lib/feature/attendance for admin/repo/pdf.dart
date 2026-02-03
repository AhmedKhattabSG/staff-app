import 'dart:io';

import 'package:flutter/services.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:staff_attendance/core/utils/easy_loading.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/model/report_details.dart';
import 'package:staff_attendance/feature/attendance%20for%20admin/model/staff_attendance.dart';

class StaffAttendancePdfService {
  static Future<void> generateAndShareAttendance({
    required List<StaffAttendanceModel> data,
  }) async {
    showLoading();

    final pdf = pw.Document();

    final fontData = await rootBundle.load(
      "assets/fonts/NotoKufiArabic-VariableFont_wght.ttf",
    );
    final ttf = pw.Font.ttf(fontData.buffer.asByteData());

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        theme: pw.ThemeData.withFont(base: ttf),
        textDirection: pw.TextDirection.rtl,
        build: (context) {
          return [
            /// 🟢 العنوان
            pw.Center(
              child: pw.Text(
                "تقرير الحضور",
                style: pw.TextStyle(
                  font: ttf,
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),

            pw.SizedBox(height: 20),

            /// 🟢 Header Table
            pw.Container(
              decoration: const pw.BoxDecoration(
                color: PdfColors.grey200,
                border: pw.Border(
                  top: pw.BorderSide(color: PdfColors.grey),
                  bottom: pw.BorderSide(color: PdfColors.grey),
                  left: pw.BorderSide(color: PdfColors.grey),
                  right: pw.BorderSide(color: PdfColors.grey),
                ),
              ),
              child: pw.Row(
                children: [
                  headerCell("الاسم", 3, ttf),
                  headerCell("التاريخ", 2, ttf),
                  headerCell("الوقت", 2, ttf),
                ],
              ),
            ),

            /// 🟢 Rows
            pw.ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final item = data[index];
                return pw.Container(
                  decoration: const pw.BoxDecoration(
                    border: pw.Border(
                      bottom: pw.BorderSide(color: PdfColors.grey),
                      left: pw.BorderSide(color: PdfColors.grey),
                      right: pw.BorderSide(color: PdfColors.grey),
                    ),
                  ),
                  child: pw.Row(
                    children: [
                      _studentCell(item.fullName ?? "-", 3, ttf),
                      _studentCell(item.date ?? "-", 2, ttf),
                      _studentCell(item.time ?? "-", 2, ttf),
                    ],
                  ),
                );
              },
            ),
          ];
        },
      ),
    );

    final dir = await getApplicationDocumentsDirectory();
    final file = File("${dir.path}/staff_attendance.pdf");
    await file.writeAsBytes(await pdf.save());
    await OpenFilex.open(file.path);
    hideLoading();

    //await Share.shareXFiles([XFile(file.path)], text: "تقرير حضور الموظفين");
  }

  static pw.Widget headerCell(String text, int flex, pw.Font ttf) {
    return pw.Expanded(
      flex: flex,
      child: pw.Container(
        padding: const pw.EdgeInsets.all(8),
        decoration: const pw.BoxDecoration(
          border: pw.Border(
            right: pw.BorderSide(color: PdfColors.grey),
            left: pw.BorderSide(color: PdfColors.grey),
          ),
        ),
        child: pw.Text(
          text,
          style: pw.TextStyle(
            font: ttf,
            fontSize: 10,
            fontWeight: pw.FontWeight.bold,
          ),
          textAlign: pw.TextAlign.center,
        ),
      ),
    );
  }

  static pw.Widget _studentCell(String text, int flex, pw.Font ttf) {
    return pw.Expanded(
      flex: flex,
      child: pw.Container(
        padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: const pw.BoxDecoration(
          border: pw.Border(
            right: pw.BorderSide(color: PdfColors.grey),
            left: pw.BorderSide(color: PdfColors.grey),
          ),
        ),
        child: pw.Text(
          text,
          style: pw.TextStyle(font: ttf, fontSize: 9),
          textAlign: pw.TextAlign.center,
        ),
      ),
    );
  }

















   static Future<void> generateAndOpenPdf({
    required String employeeName,
    required List<DataDetails> data,
  }) async {
    showLoading();

    final pdf = pw.Document();

    /// تحميل خط يدعم العربية
    final fontData = await rootBundle.load(
      "assets/fonts/NotoKufiArabic-VariableFont_wght.ttf",
    );
    final ttf = pw.Font.ttf(fontData.buffer.asByteData());

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        theme: pw.ThemeData.withFont(base: ttf),
        textDirection: pw.TextDirection.rtl,
        build: (context) {
          return [
            /// 🟢 العنوان
            pw.Center(
              child: pw.Text(
                "تقرير الحضور: $employeeName",
                style: pw.TextStyle(
                  font: ttf,
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.SizedBox(height: 20),

            /// 🟢 Header Table
            pw.Container(
              decoration: const pw.BoxDecoration(
                color: PdfColors.grey200,
                border: pw.Border(
                  top: pw.BorderSide(color: PdfColors.grey),
                  bottom: pw.BorderSide(color: PdfColors.grey),
                  left: pw.BorderSide(color: PdfColors.grey),
                  right: pw.BorderSide(color: PdfColors.grey),
                ),
              ),
              child: pw.Row(
                children: [
                  headerCell1("الاسم", 3, ttf),
                  headerCell1("التاريخ", 2, ttf),
                  headerCell1("وقت الدخول", 2, ttf),
                  headerCell1("وقت الخروج", 2, ttf),
                ],
              ),
            ),

            /// 🟢 Rows
            pw.ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final item = data[index];
                return pw.Container(
                  decoration: const pw.BoxDecoration(
                    border: pw.Border(
                      bottom: pw.BorderSide(color: PdfColors.grey),
                      left: pw.BorderSide(color: PdfColors.grey),
                      right: pw.BorderSide(color: PdfColors.grey),
                    ),
                  ),
                  child: pw.Row(
                    children: [
                      _cell(employeeName, 3, ttf),
                      _cell(item.date ?? "-", 2, ttf),
                      _cell(item.checkInTime ?? "-", 2, ttf),
                      _cell(item.checkOutTime ?? "-", 2, ttf),
                    ],
                  ),
                );
              },
            ),
          ];
        },
      ),
    );

    /// حفظ وفتح PDF
    final dir = await getApplicationDocumentsDirectory();
    final file = File("${dir.path}/staff_attendance.pdf");
    await file.writeAsBytes(await pdf.save());
    await OpenFilex.open(file.path);

    hideLoading();
  }

  /// Header cell
  static pw.Widget headerCell1(String text, int flex, pw.Font ttf) {
    return pw.Expanded(
      flex: flex,
      child: pw.Container(
        padding: const pw.EdgeInsets.all(8),
        decoration: const pw.BoxDecoration(
          border: pw.Border(
            right: pw.BorderSide(color: PdfColors.grey),
            left: pw.BorderSide(color: PdfColors.grey),
          ),
        ),
        child: pw.Text(
          text,
          style: pw.TextStyle(
            font: ttf,
            fontSize: 10,
            fontWeight: pw.FontWeight.bold,
          ),
          textAlign: pw.TextAlign.center,
        ),
      ),
    );
  }

  /// Row cell
  static pw.Widget _cell(String text, int flex, pw.Font ttf) {
    return pw.Expanded(
      flex: flex,
      child: pw.Container(
        padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: const pw.BoxDecoration(
          border: pw.Border(
            right: pw.BorderSide(color: PdfColors.grey),
            left: pw.BorderSide(color: PdfColors.grey),
          ),
        ),
        child: pw.Text(
          text,
          style: pw.TextStyle(font: ttf, fontSize: 9),
          textAlign: pw.TextAlign.center,
        ),
      ),
    );
  }
}
