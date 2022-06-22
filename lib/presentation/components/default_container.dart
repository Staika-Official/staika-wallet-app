import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class DefaultContainer extends StatelessWidget {
  final Widget child;
  final Widget titleChild;
  final Widget? trailingChild;
  const DefaultContainer({Key? key, required this.child, this.titleChild = const SizedBox(), this.trailingChild}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: InkWell(
                  borderRadius: BorderRadius.circular(24),
                  onTap: () => Get.back(),
                  child: SvgPicture.asset(
                    fit: BoxFit.fitWidth,
                    'assets/images/icons/icon_chevron_left_black.svg',
                  ),
                ),
              ),
              titleChild,
              SizedBox(width: 24, height: 24, child: trailingChild ?? Container()),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: child,
      ),
    );
  }
}
