import 'package:hydrated_bloc/hydrated_bloc.dart';

class AuthCubit extends HydratedCubit<String?> {
  AuthCubit() : super(null);

  void setUid(String uid) => emit(uid);

  void clearUid() => emit(null);

  @override
  String? fromJson(Map<String, dynamic> json) => json['uid'] as String?;

  @override
  Map<String, dynamic>? toJson(String? state) {
    if (state == null) return null;
    return {'uid': state};
  }
}
