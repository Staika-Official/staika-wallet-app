import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/back_callback.dart';

class DefaultContainer extends StatelessWidget {
  final Widget child;
  final Widget titleChild;
  final bool isLeadingShow;
  final Widget? trailingChild;
  final bool disableSafeArea;
  final Color? backgroundColor;
  final BackCallBack? backButtonCallback;

  const DefaultContainer({
    Key? key,
    required this.child,
    this.titleChild = const SizedBox(),
    this.isLeadingShow = true,
    this.trailingChild,
    this.backgroundColor = Colors.white,
    this.disableSafeArea = false,
    this.backButtonCallback,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: backgroundColor,
        elevation: 0,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SizedBox(
            width: double.infinity,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  left: 0,
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: Visibility(
                      visible: isLeadingShow,
                      child: InkWell(
                        key: const Key(TestNameKey.backButton),
                        borderRadius: BorderRadius.circular(24),
                        onTap: () async {
                          await backButtonCallback?.backCallBack();
                          Get.back();
                        },
                        child: SvgPicture.asset(
                          fit: BoxFit.fitWidth,
                          'assets/images/icons/icon_chevron_left_black.svg',
                        ),
                      ),
                    ),
                  ),
                ),
                titleChild,
                Positioned(
                  right: 0,
                  child: trailingChild ?? Container(),
                )
              ],
            ),
          ),
        ),
      ),
      body: disableSafeArea
          ? Container(
              child: child,
            )
          : SafeArea(
              child: child,
            ),
    );
  }
}
