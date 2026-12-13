import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_theme.dart';

/// Calm shimmer skeleton list matching the Loading State wireframe.
/// Isolated with [RepaintBoundary] and cleanly disposes its animation controller.
class NoticeSkeletonList extends StatefulWidget {
  const NoticeSkeletonList({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  State<NoticeSkeletonList> createState() => _NoticeSkeletonListState();
}

class _NoticeSkeletonListState extends State<NoticeSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final colors = context.appColors;
          final shimmerColor =
              Color.lerp(
                colors.skeletonBase,
                colors.skeletonHighlight,
                _controller.value,
              ) ??
              colors.skeletonBase;

          return ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: spacing.md,
              vertical: spacing.sm,
            ),
            itemCount: widget.itemCount,
            separatorBuilder: (_, _) => SizedBox(height: spacing.sm),
            itemBuilder: (_, _) => _SkeletonNoticeCard(color: shimmerColor),
          );
        },
      ),
    );
  }
}

class _SkeletonNoticeCard extends StatelessWidget {
  const _SkeletonNoticeCard({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return Container(
      padding: EdgeInsets.all(spacing.md),
      decoration: BoxDecoration(
        color: colors.cardUnread,
        borderRadius: BorderRadius.circular(spacing.radiusMd),
        border: Border.all(color: colors.borderRead, width: spacing.borderThin),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: spacing.iconTileSize,
            height: spacing.iconTileSize,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(spacing.radiusSm),
            ),
          ),
          SizedBox(width: spacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(height: spacing.xxs),
                FractionallySizedBox(
                  widthFactor: 0.92,
                  child: _SkeletonBar(color: color, height: 14),
                ),
                SizedBox(height: spacing.xs),
                FractionallySizedBox(
                  widthFactor: 0.58,
                  child: _SkeletonBar(color: color, height: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SkeletonBar extends StatelessWidget {
  const _SkeletonBar({required this.color, required this.height});

  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(spacing.radiusPill),
      ),
    );
  }
}
