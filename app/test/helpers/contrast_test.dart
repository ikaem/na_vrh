import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';

import 'contrast.dart';

void main() {
  const black = Color(0xFF000000);
  const white = Color(0xFFFFFFFF);

  test('black on white is 21', () {
    // given
    // the two extremes of luminance

    // when
    final ratio = contrastRatio(black, white);

    // then
    expect(ratio, closeTo(21, 0.001));
  });

  test('a color on itself is 1', () {
    // given
    const color = Color(0xFF4A6B58);

    // when
    final ratio = contrastRatio(color, color);

    // then
    expect(ratio, closeTo(1, 0.001));
  });

  test('the order of the arguments does not matter', () {
    // given
    const color = Color(0xFFA35A2E);

    // when
    final forward = contrastRatio(color, white);
    final backward = contrastRatio(white, color);

    // then
    expect(forward, backward);
  });
}
