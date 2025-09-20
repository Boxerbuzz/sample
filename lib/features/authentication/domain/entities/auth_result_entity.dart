import 'package:equatable/equatable.dart';
import 'package:clean_arc/features/authentication/domain/entities/user_entity.dart';

class AuthResultEntity extends Equatable {
  final UserEntity user;
  final String token;

  const AuthResultEntity({required this.user, required this.token});

  @override
  List<Object?> get props => [user, token];
}
