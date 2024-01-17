import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/preference/preference_controller.dart';

class Preferences extends BaseViewWidget<PreferenceController> {
  Preferences({Key? key}) : super(key: key, controller: PreferenceController());

  void showLogoutConfirmation() {
    showBottom(
      height: null,
      contentsWidget: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(36.0),
                child: Text(
                  Lang.current.want_to_logout,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    height: 1,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      flex: 2,
                      child: MaterialButton(
                        height: 60,
                        elevation: 0,
                        color: const Color(0xffe8e8e8),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(13),
                          ),
                        ),
                        onPressed: () {
                          controller!.logout();
                        },
                        child: Text(
                          Lang.current.yes,
                          style: const TextStyle(
                            color: Color(0xff737373),
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    const Divider(
                      indent: 10,
                    ),
                    Expanded(
                      flex: 3,
                      child: MaterialButton(
                        height: 60,
                        elevation: 0,
                        color: Colors.black,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(13),
                          ),
                        ),
                        onPressed: () => Get.back(),
                        child: Text(
                          Lang.current.no,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget setAppbarTitleChildWidget(PreferenceController? controller) {
    return Text(
      Lang.current.settings,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 16,
        height: 18 / 16,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  @override
  Widget buildChildWidget(PreferenceController? controller) {
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: Column(
        children: [
          InkWell(
            onTap: () => Get.toNamed(Routes.myPage),
            child: Container(
              height: 80,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Obx(() {
                    return CircleAvatar(
                      radius: 22.5,
                      backgroundColor: Colors.white,
                      foregroundImage: controller!.user.value.profileImageUrl.isNotEmpty && controller!.user.value.profileImageUrl != ''
                          ? CachedNetworkImageProvider(
                              controller.user.value.profileImageUrl,
                            )
                          : const AssetImage(
                              'assets/images/img_default_friends.png',
                            ) as ImageProvider,
                    );
                  }),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(() {
                            return Text(
                              controller!.user.value.nickname,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                height: 18 / 16,
                                letterSpacing: -0.5,
                              ),
                            );
                          }),
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              Lang.current.account_info,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                height: 12 / 14,
                                letterSpacing: -0.5,
                                color: Color(0xff878787),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SvgPicture.asset('assets/images/icons/icon_chevron_right_black.svg')
                ],
              ),
            ),
          ),
          SectionBox(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                //   child: GestureDetector(
                //     onTap: () => Get.toNamed(Routes.eventDetail),
                //     child: Image.asset(
                //       'assets/images/banner_event.png',
                //       width: double.infinity,
                //     ),
                //   ),
                // ),
                PreferenceItem(
                  title: Lang.current.select_language,
                  onTap: () => Get.toNamed(Routes.preferenceLanguage),
                ),
                PreferenceItem(
                  title: Lang.current.select_display_currency,
                  onTap: () => Get.toNamed(Routes.preferenceCurrency),
                ),
                PreferenceItem(
                  title: Lang.current.favourite,
                  onTap: () => Get.toNamed(Routes.preferenceFavourite),
                ),
                Obx(() {
                  return PreferenceItem(
                    title: Lang.current.identity_verification,
                    type: controller!.isCertified.value ? ItemType.descriptive : ItemType.functional,
                    onTap: () => Get.toNamed(Routes.verificationTerm),
                    description: Lang.current.verification_completed,
                  );
                }),
                // PreferenceItem(
                //   title: '알림',
                //   onTap: () => Get.toNamed(Routes.preferenceNotificationAlert),
                // ),
                PreferenceItem(
                  title: Lang.current.backup_key,
                  onTap: () => Get.toNamed(Routes.preferenceSeedBackup),
                ),
              ],
            ),
          ),
          SectionBox(
            child: Column(
              children: [
                PreferenceItem(
                  title: Lang.current.notice,
                  onTap: () => Get.toNamed(Routes.preferenceBoard, arguments: {'boardType': 'NOTICE'}),
                ),
                PreferenceItem(
                  title: 'FAQ',
                  onTap: () => Get.toNamed(Routes.preferenceBoard, arguments: {'boardType': 'FAQ'}),
                ),
                PreferenceItem(
                  title: Lang.current.terms_of_service,
                  onTap: () => Get.toNamed(Routes.terms, arguments: {'termType': 'TERMS'}),
                ),
                PreferenceItem(
                  title: Lang.current.privacy_policy,
                  onTap: () => Get.toNamed(Routes.terms, arguments: {'termType': 'PRIVACY'}),
                ),
                PreferenceItem(
                  title: Lang.current.marketing_consent,
                  onTap: () => Get.toNamed(Routes.terms, arguments: {'termType': 'MARKETING'}),
                ),
              ],
            ),
          ),
          SectionBox(
            child: Column(
              children: [
                PreferenceItem(
                  title: Lang.current.logout,
                  onTap: () => showLogoutConfirmation(),
                ),
                Obx(() {
                  return PreferenceItem(
                    title: Lang.current.version_info,
                    type: ItemType.descriptive,
                    description: controller!.version.value,
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SectionBox extends StatelessWidget {
  final Widget child;

  const SectionBox({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xfff6f7f7),
      padding: const EdgeInsets.only(top: 12),
      child: ColoredBox(
        color: Colors.white,
        child: child,
      ),
    );
  }
}

enum ItemType { functional, descriptive }

class PreferenceItem extends StatelessWidget {
  final String title;
  final ItemType type;
  final VoidCallback? onTap;
  final String? description;

  const PreferenceItem({Key? key, required this.title, this.type = ItemType.functional, this.onTap, this.description}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: type == ItemType.functional ? onTap : () => {},
        child: Container(
          height: 55,
          padding: const EdgeInsets.only(left: 20, right: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xff3a3a3a),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  height: 14 / 16,
                ),
              ),
              type == ItemType.functional
                  ? SvgPicture.asset('assets/images/icons/icon_chevron_right_grey.svg')
                  : Padding(
                      padding: const EdgeInsets.only(right: 5),
                      child: Text(
                        description!,
                        style: const TextStyle(
                          color: Color(0xff878787),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          height: 10 / 12,
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
