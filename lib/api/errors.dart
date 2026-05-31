class NoInternetConnectionException<T> implements Exception {
  final String message;
  final T? originalRequest;

  NoInternetConnectionException(
      {this.message = 'No Internet Connection', this.originalRequest});
}

//! throw when status : 0
class ServerException<T> implements Exception {
  final String message;
  final T? originalRequest;

  ServerException({this.message = 'Server Error', this.originalRequest});
}

class UnknownException<T> implements Exception {
  final String message;
  final T? originalRequest;

  UnknownException({this.message = 'An Error Occured', this.originalRequest});
}

class MissingDataException implements Exception {
  final String message;

  MissingDataException({this.message = 'Missing data!'});
}

class WorngDataException implements Exception {
  final String message;

  WorngDataException({required this.message});
}

// can not parse response
class ParsingException implements Exception {
  final String? message;
  final String? stack;

  ParsingException({this.message = 'can not parse response', this.stack});
}
