import 'dart:math';
import 'package:flutter/material.dart';
var cardAspectRatio = 12.0 / 16.0;
var widgetAspectRatio = cardAspectRatio * 1.2;

class FlutterCardStack extends StatelessWidget {
  final double currentPage;
  /// REQUIRED
  final List<String> images;
  final List<String> title;

  /// OPTIONAL (SAFE)
  final List<String?>? buttonText;
  final List<VoidCallback?>? onCardTap;
  final List<VoidCallback?>? onButtonTap;

  ///  NEW (OPTIONAL HEIGHT CONTROLS)
  /// - cardHeight: forces card height
  /// - widgetHeight: forces overall widget height
  final double? cardHeight;
  final double? widgetHeight;

  final double padding;
  final double verticalInset;

  const FlutterCardStack(
    this.currentPage, {
    super.key,
    required this.images,
    required this.title,
    this.buttonText,
    this.onCardTap,
    this.onButtonTap,
    this.cardHeight,
    this.widgetHeight,
    this.padding = 20.0,
    this.verticalInset = 20.0,
  });

  // ---------------- SAFE HELPERS ----------------
  bool _hasButton(int i) {
    if (buttonText == null) return false;
    if (i >= buttonText!.length) return false;
    if (buttonText![i] == null) return false;
    if (buttonText![i]!.trim().isEmpty) return false;
    return true;
  }

  VoidCallback? _cardTap(int i) {
    if (onCardTap == null) return null;
    if (i >= onCardTap!.length) return null;
    return onCardTap![i];
  }

  VoidCallback? _buttonTap(int i) {
    if (onButtonTap == null) return null;
    if (i >= onButtonTap!.length) return null;
    return onButtonTap![i];
  }

  Widget _buildImage(String url) {
    if (url.startsWith('http')) {
      return Image.network(url, fit: BoxFit.cover);
    }
    return Image.asset(url, fit: BoxFit.cover);
  }

  // ---------------- BUILD ----------------
  @override
  Widget build(BuildContext context) {
    final Widget content = LayoutBuilder(builder: (context, constraints) {
      final width = constraints.maxWidth;
      final height = constraints.maxHeight;

      // Keep existing math, but allow override for card height
      final safeWidth = width - 2 * padding;
      final safeHeight = height - 2 * padding;

      final heightOfPrimaryCard =
          cardHeight ?? safeHeight; //  NEW (override if provided)
      final widthOfPrimaryCard = heightOfPrimaryCard * cardAspectRatio;

      final primaryCardLeft = safeWidth - widthOfPrimaryCard;
      final horizontalInset = primaryCardLeft / 2;

      List<Widget> cardList = [];

      for (var i = 0; i < images.length; i++) {
        final delta = i - currentPage;
        final isOnRight = delta > 0;

        final start = padding +
            max(
              primaryCardLeft - horizontalInset * -delta * (isOnRight ? 15 : 1),
              0.0,
            );

        cardList.add(
          Positioned.directional(
            top: padding + verticalInset * max(-delta, 0.0),
            bottom: padding + verticalInset * max(-delta, 0.0),
            start: start,
            textDirection: TextDirection.rtl,
            child: GestureDetector(
              onTap: _cardTap(i),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        offset: Offset(3.0, 6.0),
                        blurRadius: 10.0,
                      )
                    ],
                  ),
                  child: AspectRatio(
                    aspectRatio: cardAspectRatio,
                    child: Stack(
                      fit: StackFit.expand,
                      children: <Widget>[
                        _buildImage(images[i]),
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0, vertical: 8.0),
                                child: Text(
                                  title[i],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 25.0,
                                    fontFamily: "SF-Pro-Text-Regular",
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10.0),

                              // -------- BUTTON (SAFE + OPTIONAL) --------
                              if (_hasButton(i))
                                Padding(
                                  padding: const EdgeInsets.only(
                                      left: 12.0, bottom: 12.0),
                                  child: GestureDetector(
                                    onTap: _buttonTap(i),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 22.0, vertical: 6.0),
                                      decoration: BoxDecoration(
                                        color: Colors.blueAccent,
                                        borderRadius:
                                            BorderRadius.circular(20.0),
                                      ),
                                      child: Text(
                                        buttonText![i]!,
                                        style: const TextStyle(color: Colors.white),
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
              ),
            ),
          ),
        );
      }

      return Stack(children: cardList);
    });

    //  NEW: allow fixed widget height OR default AspectRatio
    if (widgetHeight != null) {
      return SizedBox(
        height: widgetHeight,
        child: content,
      );
    }

    return AspectRatio(
      aspectRatio: widgetAspectRatio,
      child: content,
    );
  }
}
