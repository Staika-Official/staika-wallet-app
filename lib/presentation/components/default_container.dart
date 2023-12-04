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
  final bool resizeToAvoidBottomInset;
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
    this.resizeToAvoidBottomInset = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      backgroundColor: backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: backgroundColor,
        elevation: 0,
        titleSpacing: 0,
        title: SizedBox(
          width: double.infinity,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                left: 0,
                child: SizedBox(
                  width: 44,
                  height: 44,
                  child: Visibility(
                    visible: isLeadingShow,
                    child: InkWell(
                      key: const Key(TestNameKey.backButton),
                      borderRadius: const BorderRadius.all(Radius.circular(44)),
                      onTap: () async {
                        await backButtonCallback?.backCallBack();
                        Get.back();
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SvgPicture.asset(
                          fit: BoxFit.contain,
                          'assets/images/icons/icon_chevron_left_black.svg',
                          width: 22,
                          height: 22,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width * 0.8,
                ),
                child: titleChild,
              ),
              Positioned(
                right: 15,
                child: trailingChild ?? Container(),
              )
            ],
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
