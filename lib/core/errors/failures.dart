import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  const Failure([this.properties = const <dynamic>[]]);

  final List<dynamic> properties;

  @override
  List<Object?> get props => properties;
}

class ServerFailure extends Failure {
  final String message;

  ServerFailure({required this.message}) : super([message]);
}

class CacheFailure extends Failure {
  final String message;

  CacheFailure({required this.message}) : super([message]);
}

class NetworkFailure extends Failure {
  final String message;

  NetworkFailure({required this.message}) : super([message]);
}
