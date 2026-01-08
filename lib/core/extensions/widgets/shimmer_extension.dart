import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../constants/colors.dart';

extension ShimmerLoadingEffect on Widget{

  Widget applyShimmer(
      {bool enable = true, Color? baseColor, Color? highlightColor}) {
    if (enable) {
      return Shimmer.fromColors(
        baseColor: baseColor??  kDisabledColor,
        highlightColor: highlightColor??  kDisabledColor.withOpacity(0.1),
        child: this,
      );
    } else {
      return this;
    }
  }

}