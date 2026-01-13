


part of 'check_app_update_cubit.dart';


 class CheckAppUpdateState    {
  const CheckAppUpdateState();
 
}

final class CheckAppUpdateInitial extends CheckAppUpdateState {}

class UpdateAvailable extends CheckAppUpdateState {}

class Updating extends CheckAppUpdateState {}

class UpdatedSuccess extends CheckAppUpdateState {}

class UpdateFailed extends CheckAppUpdateState {
  final String error;
  const UpdateFailed(this.error);
}

class UpdatedLoading extends CheckAppUpdateState {}

class UpdatedSuccess1 extends CheckAppUpdateState {}

class UpdatedError extends CheckAppUpdateState {}
