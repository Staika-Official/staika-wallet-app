import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/data/repositories/shared_pref.dart';
import 'package:staika_app/presentation/manager/user/join/onboarding_controller.dart';


class OnBoarding extends StatelessWidget{
  OnBoarding({Key? key}) : super(key: key);

  final CarouselController _ccontroller = CarouselController();
  final OnBoardingController _controller = Get.put(OnBoardingController());

  List<Widget> _getImageSliders(){
    return _controller.imgList.map((item) => Image.network(item)).toList();
  }

  List<Widget> _getTextList(BuildContext c) {
    return List.generate(_getImageSliders().length, (index){
      return Opacity(
        opacity: _controller.ops[index],
        child: Center(
          child: Text(_controller.getText(index),
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500
            ),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                 key: const Key(TestNameKey.skipButton),
                onPressed: () {
                  _ccontroller.animateToPage(_controller.pageSize - 1);
                },
                style: ButtonStyle(
                  alignment: Alignment.centerRight,
                  foregroundColor: MaterialStateProperty.all(const Color.fromARGB(255, 165, 165, 165)),
                  padding: MaterialStateProperty.all(const EdgeInsets.symmetric(horizontal: 20)),
                ),
                child: const Text('건너뛰기'),
              ),
            ),
            Expanded(
              child: CarouselSlider(
                key: const Key(TestNameKey.sliderName),
                items: _getImageSliders(),
                carouselController: _ccontroller,
                options: CarouselOptions(
                  viewportFraction: 3,
                  autoPlay: false,
                  enlargeCenterPage: false,
                  enableInfiniteScroll: false,
                  height: MediaQuery.of(context).size.height,
                  onPageChanged: (index, reason) {
                    _controller.setCurrent(index);
                  },
                  onScrolled: (op){
                    _controller.setValue(op!);
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Obx(() {
                return Stack(
                  children: <Widget>[
                    ..._getTextList(context),
                  ],
                );
              }),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _controller.imgList
                  .asMap()
                  .entries
                  .map((entry) {
                return GestureDetector(
                  onTap: () => _ccontroller.animateToPage(entry.key),
                  child: Obx(() {
                    return Container(
                      width: 8.0,
                      height: 8.0,
                      margin: const EdgeInsets.only(top: 8.0, left: 4.0, right: 4.0, bottom: 16.0),
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _controller.current.value == entry.key ? const Color.fromARGB(255, 64, 64, 64) : const Color.fromARGB(255, 235, 235, 235)
                      ),
                    );
                  }),
                );
              }).toList(),
            ),
            Container(
              height: 60,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
              child: Obx(() {
                return Visibility(
                  // visible: _controller.current.value == _controller.pageSize - 1,
                  visible: _controller.ops[_controller.pageSize - 1] > 0.9,
                  child: ElevatedButton(
                      key: const Key(TestNameKey.nextButton),
                      style: ElevatedButton.styleFrom(
                        onPrimary: Colors.white,
                        primary: const Color.fromARGB(255, 249, 115, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('스타이카 시작하기'),
                      onPressed: () {
                        _controller.nextStep();
                      }),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

