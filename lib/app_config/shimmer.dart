import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class MatchCardSkeleton extends StatelessWidget {
  const MatchCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        margin: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: Colors.white,
        ),
        child: Column(
          children: [
            // Header row skeleton
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  _box(width: 80, height: 10),
                  const Spacer(),
                  _box(width: 100, height: 10),
                  const Spacer(),
                  _box(width: 80, height: 10),
                ],
              ),
            ),

            // Middle row skeleton — logo + name + time + name + logo
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Row(
                children: [
                  _circle(size: 48),
                  const SizedBox(width: 8),
                  _box(width: 36, height: 14),
                  const Spacer(),
                  _box(width: 50, height: 14),
                  const Spacer(),
                  _box(width: 36, height: 14),
                  const SizedBox(width: 8),
                  _circle(size: 48),
                ],
              ),
            ),

            // Footer bar skeleton
            Container(
              height: 28,
              margin: const EdgeInsets.only(top: 10),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(18),
                  bottomRight: Radius.circular(18),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  _box(width: 80, height: 10),
                  const Spacer(),
                  _box(width: 100, height: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _box({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }

  Widget _circle({required double size}) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
    );
  }
}

// Shows a list of skeleton cards
class MatchListSkeleton extends StatelessWidget {
  final int count;
  const MatchListSkeleton({super.key, this.count = 5});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: count,
      itemBuilder: (_, __) => const MatchCardSkeleton(),
    );
  }
}