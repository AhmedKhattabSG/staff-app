part of 'auth_cubit.dart';

abstract class AuthState {}

final class AuthInitial extends AuthState {}

final class SelectStudentTypeState extends AuthState {}

final class LoginLoading extends AuthState {}

final class LoginSuccess extends AuthState {}

final class LoginError extends AuthState {}

final class ShowPasswordsuccess extends AuthState {}

final class SelectTypeSuccessState extends AuthState {}

final class AdminLoginLoading extends AuthState {}

final class AdminLoginSuccess extends AuthState {}

final class AdminLoginError extends AuthState {}

final class GetStageLoadingState extends AuthState {}

final class GetStageSuccessState extends AuthState {}

final class GetStageErrorState extends AuthState {}

final class GetStageEmptyState extends AuthState {}

final class SelectStageSucessState extends AuthState {}

final class GetSectionLoading extends AuthState {}

final class GetSectionSuccess extends AuthState {}

final class GetSectionError extends AuthState {}

final class SelectSectionSuccess extends AuthState {}
