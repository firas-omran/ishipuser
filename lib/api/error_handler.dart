import 'dart:async';

import 'package:flutter/cupertino.dart';

import '../controllers/app_controller.dart';
import 'errors.dart';

class ErrorHandler<T> {
  final T? originalRequest;

  // Eexception or  "  Error  <handle in else block for now> " !
  final dynamic exception;
  final StackTrace? stackTrace;

  ErrorHandler(
      {required this.exception, this.stackTrace, this.originalRequest}) {
    print('exception ' + this.exception.toString());
    print(
      'stack trace  ' + this.stackTrace.toString(),
    );
  }

  Exception rethrowError() {
    final e = this.exception;
    if (e is TimeoutException) {
      return NoInternetConnectionException<T>(
          message: "No Internet Connection", originalRequest: originalRequest);
    } else if (e is NoInternetConnectionException<T>) {
      return e;
    } else if (e is ServerException) {
      return ServerException<T>(
          message: e.message, originalRequest: originalRequest);
    } else if (e is MissingDataException) {
      return e;
    } else if (e is WorngDataException) {
      return e;
    } else if (e is ParsingException) {
      return UnknownException<T>(
          message: "An Error Occured", originalRequest: originalRequest);
    }
    return UnknownException<T>(
        message: "An Error Occured", originalRequest: originalRequest);
  }

  Widget buildErrorWidget(
      {required BuildContext context, required VoidCallback retyCallback}) {
    return Text("Error Widget Need To be Implemented");
  }

  String getErrorMessage() {
    if (exception is NoInternetConnectionException) {
      return (exception as NoInternetConnectionException).message;
    }
    if (exception is ServerException) {
      return (exception as ServerException).message;
    }
    return "An Error Occured";
  }

  void handlelError() {
    final e = this.exception;
    if (e is NoInternetConnectionException ||
        e is ServerException ||
        e is UnknownException) {
      appController.showMessage(e.message);
      return;
    } else if (e is WorngDataException) {
      appController.showMessage(e.message);
      return;
    } else if (e is MissingDataException) {
      appController.showMessage(e.message);
      return;
    }
    appController.showMessage(e.message);
  }
}
