part of 'check_in_cubit.dart';

abstract class CheckInState {}

class CheckInInitial extends CheckInState {}

class CheckInLoading extends CheckInState {}

class CheckInSuccess extends CheckInState {}

class CheckInError extends CheckInState {}

class CheckInOutOfRange extends CheckInState {} // 🔥 جديد
