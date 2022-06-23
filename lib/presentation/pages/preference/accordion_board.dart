import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/default_container.dart';
import 'package:staika_app/presentation/pages/preference/board_controller.dart';

class AccordionBoard extends StatelessWidget {
  BoardController controller = Get.put(BoardController());

  AccordionBoard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultContainer(
      titleChild: Obx(() {
        return Text(
          controller.boardName.value,
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            height: 18 / 16,
          ),
        );
      }),
      child: Obx(() {
        return ListView.builder(
            itemCount: controller.boardList.length,
            physics: const ClampingScrollPhysics(),
            itemBuilder: (context, index) {
              return Theme(
                data: ThemeData().copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  tilePadding: EdgeInsets.only(
                    left: 20,
                    // top: 14,
                    right: 15,
                    // bottom: 14,
                  ),
                  iconColor: Color(0xff292929),
                  collapsedIconColor: Color(0xff292929),
                  textColor: Color(0xff292929),
                  collapsedTextColor: Color(0xff292929),
                  initiallyExpanded: index == controller.selectedItem.value,
                  onExpansionChanged: (newState) => controller.toggleItems(newState, index),
                  title: Text(
                    controller.boardList.value[index].title,
                    style: TextStyle(
                      color: Color(0xff292929),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  subtitle: Text(
                    controller.boardList.value[index].date,
                    style: TextStyle(
                      color: Color(0xffb7b7b7),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  children: [
                    Container(
                      padding: EdgeInsets.only(
                        left: 20,
                        top: 15,
                        right: 20,
                        bottom: 40,
                      ),
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                            color: Color(0xfff2f3f5),
                            width: 2,
                            style: BorderStyle.solid,
                          ),
                        ),
                      ),
                      child: Text(
                        controller.boardList.value[index].content,
                        style: TextStyle(
                          color: Color(0xffb7b7b7),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            });
      }),
    );
  }
}
