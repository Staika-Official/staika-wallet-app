import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/09/02
/// Time: 11:25 오전
class FavoriteTabController extends BaseGetXController with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  final Rx<PreferenceSearchMemberSelectEvent> selectEvent = Rx(PreferenceSearchMemberSelectEvent(SendModel()));
  late OnPreferenceSearchMemberSelect onPreferenceSearchMemberSelect;
  // final RxInt searchSelect = RxInt(0);

  @override
  List<BaseUseCase> creationUseCase() {
    return List.empty();
  }

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 2, vsync: this);
    onPreferenceSearchMemberSelect = OnPreferenceSearchMemberSelect(selectEvent);
    addRxItems([selectEvent]);
    tabController.addListener(() {
      if(!tabController.indexIsChanging && tabController.index == 0){
        // final PreferenceSearchMemberTabSelectEvent selectEvent = PreferenceSearchMemberTabSelectEvent();
        // RxEventBus.getInstance().postEvent(selectEvent);
      }
    });

    selectEvent.listen((sendModel) {
      // searchSelect.value = 1;
      tabController.animateTo(1);
    });
  }

  @override
  void onClose() {
    tabController.dispose();
    onPreferenceSearchMemberSelect.unRegisterListener();
    super.onClose();
  }
}
