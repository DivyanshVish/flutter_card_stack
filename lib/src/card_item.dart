import 'package:flutter/material.dart';

/// A data model representing a single card in the [CardScrollWidget].
///
/// Each card displays an image with an optional title overlay and action button.
///
/// Example:
/// ```dart
/// CardItem(
///   imageUrl: 'assets/images/cover.jpg',
///   title: 'Adventure Awaits',
///   buttonText: 'Read More',
///   onCardTap: () => print('Card tapped'),
///   onButtonTap: () => print('Button tapped'),
/// )
/// ```
@immutable
class CardItem {
  /// The image URL or asset path for the card background.
  ///
  /// Supports both local assets (e.g., 'assets/images/photo.jpg')
  /// and network URLs (e.g., 'https://example.com/image.jpg').
  final String imageUrl;

  /// The title text displayed on the card overlay.
  final String title;

  /// Optional text for the action button.
  ///
  /// If null, no button is displayed on the card.
  final String? buttonText;

  /// Callback triggered when the action button is tapped.
  ///
  /// Only invoked if [buttonText] is not null.
  final VoidCallback? onButtonTap;

  /// Callback triggered when the card itself is tapped.
  final VoidCallback? onCardTap;

  /// Creates a [CardItem] with the specified properties.
  ///
  /// [imageUrl] and [title] are required.
  const CardItem({
    required this.imageUrl,
    required this.title,
    this.buttonText,
    this.onButtonTap,
    this.onCardTap,
  });

  /// Returns true if the image is a network URL.
  bool get isNetworkImage =>
      imageUrl.startsWith('http://') || imageUrl.startsWith('https://');

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CardItem &&
          runtimeType == other.runtimeType &&
          imageUrl == other.imageUrl &&
          title == other.title &&
          buttonText == other.buttonText;

  @override
  int get hashCode => imageUrl.hashCode ^ title.hashCode ^ buttonText.hashCode;
}
