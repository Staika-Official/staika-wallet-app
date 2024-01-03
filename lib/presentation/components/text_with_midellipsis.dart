import 'package:flutter/material.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/08/17
/// Time: 10:48 오전

class TextWithMidEllipsis extends StatelessWidget {
  final String data;
  final TextStyle style;
  final TextAlign? textAlign;
  final bool isFirstAndLastBold;
  const TextWithMidEllipsis(
    this.data, {
    Key? key,
    this.textAlign,
    this.style = const TextStyle(),
    this.isFirstAndLastBold = true,
  }) : super(key: key);

  final textDirection = TextDirection.ltr;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraint) {
        final String tempFirstText = data.length < 22 ? data : data.substring(0, 3);
        final String tempCenterText = data.length < 22 ? data : data.substring(3, data.length - 3);
        final String tempLastText = data.length < 22 ? data : data.substring(data.length - 3, data.length);
        final TextStyle tempStyle = TextStyle(fontWeight: FontWeight.bold, fontSize: style.fontSize);
        if (constraint.maxWidth <= _textSize(data, style).width) {
          var singleSize = _textSize('A', style).width;
          var endPart = data.trim().substring(data.length - (constraint.maxWidth / 2) ~/ singleSize.toInt());
          var firstText = data.fixOverflowEllipsis.substring(0, 6);
          var nextText = data.fixOverflowEllipsis.substring(6, data.fixOverflowEllipsis.length);
          var endFirstText = endPart.substring(0, endPart.length - 3);
          var endNextText = endPart.substring(endPart.length - 3, endPart.length);
          return Row(
            children: [
              isFirstAndLastBold
                  ? Text(
                      firstText,
                      style: tempStyle,
                    )
                  : const SizedBox(),
              Flexible(
                child: Text(
                  isFirstAndLastBold ? nextText : data.fixOverflowEllipsis,
                  style: style,
                  textAlign: textAlign,
                  overflow: TextOverflow.ellipsis,
                  textDirection: textDirection,
                ),
              ),
              Container(
                margin: const EdgeInsets.only(right: 10),
                child: Row(
                  children: [
                    Text(
                      isFirstAndLastBold ? endFirstText : endPart,
                      style: style,
                      textDirection: textDirection,
                      textAlign: textAlign,
                    ),
                    isFirstAndLastBold
                        ? Text(
                            endNextText,
                            style: tempStyle,
                            textDirection: textDirection,
                            textAlign: textAlign,
                          )
                        : const SizedBox(),
                  ],
                ),
              ),
            ],
          );
        }
        return isFirstAndLastBold && data.length > 22
            ? Row(
                children: [
                  Text(
                    tempFirstText,
                    style: tempStyle,
                  ),
                  Text(
                    tempCenterText,
                    style: style,
                  ),
                  Text(
                    tempLastText,
                    style: tempStyle,
                  ),
                ],
              )
            : Text(
                data,
                style: style,
                textAlign: textAlign,
                maxLines: 1,
                textDirection: textDirection,
              );
      },
    );
  }

  Size _textSize(String text, TextStyle style) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: style,
      ),
      maxLines: 1,
      textDirection: textDirection,
    )..layout(minWidth: 0, maxWidth: double.infinity);
    return textPainter.size;
  }
}

extension AppStringExtension on String {
  String get fixOverflowEllipsis => Characters(this).replaceAll(Characters(''), Characters('\u{200B}')).toString();
}
