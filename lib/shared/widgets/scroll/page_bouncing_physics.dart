import 'dart:math' as math;
import 'package:flutter/material.dart';

class PageBouncingScrollPhysics extends ScrollPhysics {
  const PageBouncingScrollPhysics({super.parent});

  @override
  PageBouncingScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return PageBouncingScrollPhysics(parent: buildScrollPhysics(ancestor));
  }

  ScrollPhysics buildScrollPhysics(ScrollPhysics? ancestor) {
    return ancestor ?? const BouncingScrollPhysics();
  }

  @override
  double applyBoundaryConditions(ScrollMetrics position, double value) {
    return 0.0;
  }

  @override
  Simulation? createBallisticSimulation(
    ScrollMetrics position, double velocity,
  ) {
    final bool outOfBounds = position.pixels < position.minScrollExtent ||
        position.pixels > position.maxScrollExtent;
    if (outOfBounds) {
      return BouncingScrollPhysics(parent: parent)
          .createBallisticSimulation(position, velocity);
    }
    final Tolerance tolerance = toleranceFor(position);
    final double target =
        (position.pixels / position.viewportDimension).roundToDouble() *
            position.viewportDimension;
    if (velocity.abs() < tolerance.velocity) {
      if ((target - position.pixels).abs() < tolerance.distance) {
        return null;
      }
      return ScrollSpringSimulation(
        spring,
        position.pixels,
        target,
        0.0,
        tolerance: tolerance,
      );
    }
    final double direction = velocity.sign;
    final double from = position.pixels;
    final double page = direction == 0
        ? (from / position.viewportDimension).roundToDouble()
        : direction > 0
            ? (from / position.viewportDimension).ceilToDouble()
            : (from / position.viewportDimension).floorToDouble();
    final double targetPage = math.max(0.0, page * position.viewportDimension);
    if (velocity.abs() >= tolerance.velocity) {
      return ScrollSpringSimulation(
        spring,
        from,
        targetPage,
        velocity,
        tolerance: tolerance,
      );
    }
    return ScrollSpringSimulation(
      spring,
      from,
      targetPage,
      velocity,
      tolerance: tolerance,
    );
  }
}
