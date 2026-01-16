import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../services/network_info_service.dart';

class InternetCubit extends Cubit<bool> {
  InternetCubit({required NetworkInfoService networkInfoService})
    : _networkInfoService = networkInfoService,
      super(false) {
    _internetSubscription = _networkInfoService.onInternetStatusChange.listen(
      emit,
    );
  }

  final NetworkInfoService _networkInfoService;

  late final StreamSubscription _internetSubscription;

  @override
  Future<void> close() {
    _internetSubscription.cancel();
    return super.close();
  }
}
