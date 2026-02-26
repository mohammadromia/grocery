
import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

void plog(dynamic value) => kDebugMode ? Logger().d(value) : null;
void eplog(dynamic value) => kDebugMode ? Logger().e(value) : null;
void wplog(dynamic value) => kDebugMode ? Logger().w(value) : null;