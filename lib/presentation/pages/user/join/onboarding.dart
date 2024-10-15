import 'package:auto_size_text/auto_size_text.dart';
import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/join/onboarding_controller.dart';

class OnBoarding extends StatelessWidget {
  OnBoarding({Key? key}) : super(key: key);

  final CarouselSliderController _ccontroller = CarouselSliderController();
  final OnBoardingController _controller = Get.put(OnBoardingController());

  List<Widget> _getImageSliders() {
    return _controller.imgList
        .map((item) => Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 10, bottom: 100),
              child: Container(
                constraints: BoxConstraints(
                  minHeight: item['height'],
                ),
                child: Center(
                  child: Image.asset(
                    item['path'],
                    fit: BoxFit.fitHeight,
                  ),
                ),
              ),
            ))
        .toList();
  }

  List<Widget> _getTextList(BuildContext c) {
    return List.generate(_getImageSliders().length, (index) {
      return Opacity(
        opacity: _controller.ops[index],
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: index != _getImageSliders().length - 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
              children: [
                AutoSizeText(
                  _controller.getText(index)['title'],
                  maxLines: 2,
                  textAlign: index != _getImageSliders().length - 1 ? TextAlign.left : TextAlign.center,
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w900,
                    height: 1,
                    letterSpacing: -0.5,
                    color: Colors.black,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    _controller.getText(index)['content'],
                    textAlign: index != _getImageSliders().length - 1 ? TextAlign.left : TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      height: 28 / 18,
                      letterSpacing: -0.5,
                      color: Colors.black,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffe5e5e5),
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
                  foregroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 165, 165, 165)),
                  padding: WidgetStateProperty.all(const EdgeInsets.symmetric(horizontal: 20)),
                  splashFactory: NoSplash.splashFactory,
                ),
                child: Obx(() {
                  return Text(_controller.current == 2 ? '' : Lang.current.skip);
                }),
              ),
            ),
            Expanded(
              child: CarouselSlider(
                key: const Key(TestNameKey.sliderName),
                items: _getImageSliders(),
                controller: _ccontroller,
                options: CarouselOptions(
                  viewportFraction: 3,
                  autoPlay: false,
                  enlargeCenterPage: false,
                  enableInfiniteScroll: false,
                  height: MediaQuery.of(context).size.height,
                  onPageChanged: (index, reason) {
                    _controller.setCurrent(index);
                  },
                  onScrolled: (op) {
                    _controller.setValue(op!);
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Obx(() {
                return Stack(
                  fit: StackFit.loose,
                  children: <Widget>[
                    ..._getTextList(context),
                  ],
                );
              }),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _controller.imgList.asMap().entries.map((entry) {
                return GestureDetector(
                  onTap: () => _ccontroller.animateToPage(entry.key),
                  child: Obx(() {
                    return Container(
                      width: 25.0,
                      height: 3.0,
                      margin: const EdgeInsets.only(top: 32, left: 7.0, right: 7.0, bottom: 43),
                      decoration: BoxDecoration(shape: BoxShape.rectangle, color: _controller.current.value == entry.key ? const Color.fromRGBO(0, 0, 0, 1) : const Color.fromRGBO(0, 0, 0, 0.31)),
                    );
                  }),
                );
              }).toList(),
            ),
            Container(
              height: 60,
              width: double.infinity,
              margin: const EdgeInsets.only(left: 15, right: 15, bottom: 20),
              child: Obx(() {
                return Visibility(
                  // visible: _controller.current.value == _controller.pageSize - 1,
                  visible: _controller.ops[_controller.pageSize - 1] > 0.9,
                  child: ElevatedButton(
                      key: const Key(TestNameKey.nextButton),
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 0,
                      ),
                      child: Text(Lang.current.start_staika),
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
