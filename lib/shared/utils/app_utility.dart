import 'package:dio/dio.dart';
import 'package:intl/intl.dart';

import 'strings.dart';

class App {
  static const leaveTypes = ["Paid", "Unpaid"];
  static const genders = ["Male", "Female", "Other"];
}

extension StringCasingExtension on String {
  String capitalizeFirstCharacter() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}

extension DateTimeFormat on DateTime {
  String toStringFormat({String? format}) {
    var formatter = DateFormat(format);
    return formatter.format(this);
  }
}

// extension dateToddMMMyyyy on DateTime {
//   String toStringFormat({required String strDate}) {
//     final DateTime dateTime = DateTime.parse(strDate);
//     final DateFormat formatter = DateFormat('dd MMM, yyyy');
//     return formatter.format(dateTime);
//   }
// }

extension DateFormatting on DateTime {
  String toDdMMMyyyy() {
    final DateFormat formatter = DateFormat('dd MMM, yyyy');
    return formatter.format(this);
  }
}

extension DateFormattingYYmmdd on DateTime {
  String toYyyyMmDd() {
    final DateFormat formatter = DateFormat('yyyy-MM-dd');
    return formatter.format(this);
  }
}

extension StringToDateTime on String {
  DateTime? toDateTimeFormat({String? format = strDateFormatServerDate}) {
    var formatter = DateFormat(format);
    return formatter.parse(this);
  }
}

// Future<T> safeApiCall<T>(Future<T> Function() apiCall) async {
//   try {
//     return await apiCall();
//   } on DioException catch (e) {
//     if (e.response != null) {
//       final data = e.response?.data;
//       final message =
//           data is Map<String, dynamic> && data.containsKey('message')
//               ? data['message']
//               : 'Something went wrong';
//       throw message;
//     } else {
//       throw 'Network error. Please check your connection.';
//     }
//   } catch (e) {
//     throw 'Something went wrong. Please try again.';
//   }
// }
// Future<T> safeApiCall<T>(Future<T> Function() apiCall) async {
//   try {
//     return await apiCall();
//   } on DioException catch (e) {
//     if (e.response != null) {
//       final data = e.response?.data;
//       final statusCode = e.response?.statusCode;
//
//       final message =
//           data is Map<String, dynamic> && data.containsKey('message')
//               ? data['message']
//               : 'Something went wrong';
//
//       throw NetworkException(message, statusCode: statusCode);
//     } else {
//       throw NetworkException('Network error. Please check your connection.');
//     }
//   } catch (e) {
//     throw NetworkException('Something went wrong. Please try again.');
//   }
// }
// Future<T> safeApiCall<T>(Future<T> Function() apiCall) async {
//   try {
//     return await apiCall();
//   } on DioException catch (e) {
//     if (e.response != null) {
//       final statusCode = e.response?.statusCode;
//       final data = e.response?.data;
//
//       final message = (data is Map<String, dynamic> && data.containsKey('message'))
//           ? data['message']
//           : 'Something went wrong (${statusCode ?? ''})';
//
//       throw NetworkException(message, statusCode: statusCode);
//     } else {
//       throw NetworkException('Network error. Please check your connection.');
//     }
//   } catch (e) {
//     throw NetworkException('Unexpected error occurred.');
//   }
// }

Future<T> safeApiCall<T>(Future<T> Function() apiCall) async {
  try {
    return await apiCall();
  } on DioException catch (e) {
    if (e.response != null) {
      final data = e.response?.data;
      final message =
          data is Map<String, dynamic> && data.containsKey('message')
              ? data['message']
              : 'Something went wrong';

      throw message;
    } else {
      throw 'Network error. Please check your connection.';
    }
  } catch (e) {
    throw 'Something went wrong : $e';
  }
}
// Future<T> safeApiCall<T>(Future<T> Function() apiCall) async {
//   try {
//     return await apiCall();
//   } on DioException catch (e) {
//     final statusCode = e.response?.statusCode;
//     final data = e.response?.data;
//
//     String message = 'Something went wrong';
//
//     if (data is Map) {
//       // Case 1: New format (422 with nested error.details)
//       if (data.containsKey('error')) {
//         final error = data['error'];
//         if (error is Map) {
//           final details = error['details'];
//           if (details is Map && details.isNotEmpty) {
//             final firstEntry = details.entries.first;
//             final firstErrorList = firstEntry.value;
//             if (firstErrorList is List && firstErrorList.isNotEmpty) {
//               message = firstErrorList.first;
//             }
//           } else if (error['message'] != null) {
//             message = error['message'];
//           }
//         }
//       }
//
//       // Case 2: message directly available (e.g. 401)
//       else if (data.containsKey('message')) {
//         message = data['message'];
//       }
//
//       // Case 3: fallback to first string value if present
//       else {
//         final firstStringValue = data.values
//             .whereType<String>()
//             .cast<String?>()
//             .firstWhere((e) => e != null, orElse: () => null);
//         if (firstStringValue != null) message = firstStringValue;
//       }
//     }
//
//     throw NetworkException(message, statusCode: statusCode);
//   } catch (e) {
//     throw NetworkException('Unexpected error occurred.');
//   }
// }
