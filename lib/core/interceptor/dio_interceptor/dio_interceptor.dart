import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';

class AppLogInterceptor extends Interceptor {
  void _divider([String title = ""]) {
    final line =
        "════════════════════════════════════════════════════════════════";
    print("\n$line");
    if (title.isNotEmpty) {
      print("📌 $title");
      print(line);
    }
  }

  /// Shortens very long strings in JSON logs
  dynamic _sanitize(dynamic value) {
    if (value is Map) {
      return value.map((k, v) => MapEntry(k, _sanitize(v)));
    } else if (value is List) {
      return value.map(_sanitize).toList();
    } else if (value is String && value.length > 100) {
      final start = value.substring(0, 20);
      final end = value.substring(value.length - 20);
      return "<<$start...$end>> (${value.length} chars)";
    } else {
      return value;
    }
  }

  String _prettyJson(dynamic data) {
    try {
      if (data is String) {
        data = json.decode(data);
      }
      final sanitized = _sanitize(data);
      const encoder = JsonEncoder.withIndent("  ");
      return encoder.convert(sanitized);
    } catch (_) {
      return data.toString();
    }
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _divider("REQUEST");
    print("➡️ [${options.method}] ${options.uri}");
    if (options.headers.isNotEmpty) {
      print("📝 Headers:\n${_prettyJson(options.headers)}");
    }
    if (options.data != null) {
      print("📦 Body:\n${_prettyJson(options.data)}");
    }
    _divider();
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _divider("RESPONSE");
    print("✅ [${response.statusCode}] ${response.requestOptions.uri}");
    if (response.data != null) {
      print("📥 Data:\n${_prettyJson(response.data)}");
    }
    _divider();
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _divider("ERROR");
    print("❌ [${err.requestOptions.method}] ${err.requestOptions.uri}");
    print("Message: ${err.message}");

    if (err.error is SocketException) {
      print("⚠️ No Internet connection.");
    }

    if (err.response != null) {
      print("Status: ${err.response?.statusCode}");
      print("Headers:\n${_prettyJson(err.response?.headers.map)}");
      print("Data:\n${_prettyJson(err.response?.data)}");
    }

    print("🧵 StackTrace:\n${err.stackTrace}");
    _divider();
    super.onError(err, handler);
  }
}

// import 'dart:convert';
// import 'dart:io';
// import 'package:dio/dio.dart';
//
// class AppLogInterceptor extends Interceptor {
//   void _divider([String title = ""]) {
//     final line = "════════════════════════════════════════════════════════════════";
//     print("\n$line");
//     if (title.isNotEmpty) {
//       print("📌 $title");
//       print(line);
//     }
//   }
//
//   String _prettyJson(dynamic data) {
//     try {
//       if (data is String) {
//         data = json.decode(data);
//       }
//       const encoder = JsonEncoder.withIndent("  ");
//       return encoder.convert(data);
//     } catch (_) {
//       return data.toString();
//     }
//   }
//
//   @override
//   void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
//     _divider("REQUEST");
//     print("➡️ [${options.method}] ${options.uri}");
//     if (options.headers.isNotEmpty) {
//       print("📝 Headers:\n${_prettyJson(options.headers)}");
//     }
//     if (options.data != null) {
//       print("📦 Body:\n${_prettyJson(options.data)}");
//     }
//     _divider();
//     super.onRequest(options, handler);
//   }
//
//   @override
//   void onResponse(Response response, ResponseInterceptorHandler handler) {
//     _divider("RESPONSE");
//     print("✅ [${response.statusCode}] ${response.requestOptions.uri}");
//     if (response.data != null) {
//       print("📥 Data:\n${_prettyJson(response.data)}");
//     }
//     _divider();
//     super.onResponse(response, handler);
//   }
//
//   @override
//   void onError(DioException err, ErrorInterceptorHandler handler) {
//     _divider("ERROR");
//     print("❌ [${err.requestOptions.method}] ${err.requestOptions.uri}");
//     print("Message: ${err.message}");
//
//     if (err.error is SocketException) {
//       print("⚠️ No Internet connection.");
//     }
//
//     if (err.response != null) {
//       print("Status: ${err.response?.statusCode}");
//       print("Headers:\n${_prettyJson(err.response?.headers.map)}");
//       print("Data:\n${_prettyJson(err.response?.data)}");
//     }
//
//     print("🧵 StackTrace:\n${err.stackTrace}");
//     _divider();
//     super.onError(err, handler);
//   }
// }
