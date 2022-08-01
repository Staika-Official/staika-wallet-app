/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/29
/// Time: 3:12 오후
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class SendMainController extends BaseGetXController  with GetSingleTickerProviderStateMixin{
  late TabController tabController ;

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list;
  }

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 4, vsync: this);
    tabController.addListener(() {

      if(!tabController.indexIsChanging){
        final SendMainViewIndexEvent indexEvent = SendMainViewIndexEvent(index: tabController.index);
        RxEventBus.getInstance().postEvent(indexEvent);
      }
    });

  }
  @override
  void onClose() {
    super.onClose();
    tabController.dispose();
  }

} 