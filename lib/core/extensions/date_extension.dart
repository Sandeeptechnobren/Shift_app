
import 'package:intl/intl.dart';

extension DateExtension on DateTime{

  String format(String newPattern){
    return DateFormat(newPattern).format(this);
  }

  String timeFormat(String newPattern){
    return DateFormat(newPattern).add_jm().format(this);
  }



}