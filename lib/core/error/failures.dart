import 'package:equatable/equatable.dart';

abstract class Failures  extends Equatable{
  final String message;

 const Failures(this.message);

  @override
  List<Object>get props=>[message];
}

class LocalDatabaseFailure extends Failures{
  const LocalDatabaseFailure({
    String message="Local database operation failure",
  }):super(message);
}

class ApiFailure extends Failures{
  final int? statusCode;

  const ApiFailure({this.statusCode,required String message}) :super(message);
}