import 'package:intl/intl.dart';

class CustomDateFormate{
  static String formatYearsMonthsDays(String theTime) {
           DateTime dateTime = DateTime.parse(theTime);

      final DateFormat formatter = DateFormat('d-M-yyyy');
       return formatter.format(dateTime);
    }
    
    static String formatYearsMonthsDaysHurMinSec(String theTime) {
           DateTime dateTime = DateTime.parse(theTime);

      final DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
       return formatter.format(dateTime);
    }

static  String formatHourMinute(String theTime) {
     DateTime dateTime = DateTime.parse(theTime);
      final DateFormat formatter = DateFormat('hh:mm a');
       return formatter.format(dateTime);
    }

static  String formatOnlyHour(String theTime) {
     DateTime dateTime = DateTime.parse(theTime);
      final DateFormat formatter = DateFormat('hh');
       return formatter.format(dateTime);
    }
    static  String formatOnlyMinute(String theTime) {
     DateTime dateTime = DateTime.parse(theTime);
      final DateFormat formatter = DateFormat('mm');
       return formatter.format(dateTime);
    }
}


 