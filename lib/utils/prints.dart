
import 'package:daiv/common_import.dart';

void printRequest(String value) {
  debugPrint("\x1B[33m$value\x1B[0m");
}

void printResponse(String value) {
  debugPrint(value);
}

void printError(String value) {
  debugPrint("\x1B[31m$value\x1B[0m");
}
