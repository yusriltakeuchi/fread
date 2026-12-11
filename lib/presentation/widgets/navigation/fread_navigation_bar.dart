import 'package:flutter/material.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

class FreadNavItem {
  const FreadNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.badgeCount = 0,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
  final int badgeCount;
}

/// Docked bottom navigation bar with a sculpted concave center notch cradling
/// the primary `+` action button (`[ Feed | Search ]  (+)  [ Library | Settings ]`).
class FreadNavigationBar extends StatelessWidget {
  const FreadNavigationBar({
    super.key,
    required this.items,
    required this.activeIndex,
    required this.onTap,
    this.onCenterTap,
    this.centerTooltip,
  });

  final List<FreadNavItem> items;
  final int activeIndex;
  final ValueChanged<int> onTap;
  final VoidCallback? onCenterTap;
  final String? centerTooltip;

  static const double barHeight = 62;
  static const double fabSize = 54;
  static const double fabProtrusion = 16;

  static double get resolvedBarHeight =>
      AppSetting.setHeight(barHeight).clamp(56.0, 68.0);

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final hasCenter = onCenterTap != null && items.length == 4;
    final scaledBarHeight = resolvedBarHeight;
    final scaledFabSize = AppSetting.setWidth(fabSize).clamp(48.0, 60.0);
    final scaledProtrusion = AppSetting.setHeight(fabProtrusion).clamp(12.0, 20.0);
    final notchWidth = AppSetting.setWidth(82).clamp(72.0, 96.0);
    final notchDepth = AppSetting.setHeight(28).clamp(24.0, 34.0);
    final notchShoulder = AppSetting.setWidth(14).clamp(10.0, 18.0);
    final totalBarHeight = scaledBarHeight + bottomInset;

    if (!hasCenter) {
      return Container(
        height: totalBarHeight,
        padding: EdgeInsets.only(bottom: bottomInset),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.borderStrong)),
        ),
        child: Row(
          children: [
            for (var i = 0; i < items.length; i++)
              Expanded(
                child: _NavButton(
                  item: items[i],
                  active: i == activeIndex,
                  barHeight: scaledBarHeight,
                  onTap: () => onTap(i),
                ),
              ),
          ],
        ),
      );
    }

    return SizedBox(
      height: totalBarHeight + scaledProtrusion,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: totalBarHeight,
            child: CustomPaint(
              painter: _ConcaveNotchBarPainter(
                fillColor: AppColors.surface,
                borderColor: AppColors.borderStrong,
                notchWidth: notchWidth,
                notchDepth: notchDepth,
                notchShoulder: notchShoulder,
              ),
              child: Padding(
                padding: EdgeInsets.only(bottom: bottomInset),
                child: Row(
                  children: [
                    Expanded(
                      child: _NavButton(
                        item: items[0],
                        active: activeIndex == 0,
                        barHeight: scaledBarHeight,
                        onTap: () => onTap(0),
                      ),
                    ),
                    Expanded(
                      child: _NavButton(
                        item: items[1],
                        active: activeIndex == 1,
                        barHeight: scaledBarHeight,
                        onTap: () => onTap(1),
                      ),
                    ),
                    SizedBox(width: notchWidth),
                    Expanded(
                      child: _NavButton(
                        item: items[2],
                        active: activeIndex == 2,
                        barHeight: scaledBarHeight,
                        onTap: () => onTap(2),
                      ),
                    ),
                    Expanded(
                      child: _NavButton(
                        item: items[3],
                        active: activeIndex == 3,
                        barHeight: scaledBarHeight,
                        onTap: () => onTap(3),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            child: _CenterActionButton(
              size: scaledFabSize,
              tooltip: centerTooltip ?? 'Unlock link',
              onTap: onCenterTap!,
            ),
          ),
        ],
      ),
    );
  }
}

class _CenterActionButton extends StatelessWidget {
  const _CenterActionButton({
    required this.size,
    required this.tooltip,
    required this.onTap,
  });

  final double size;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: AppColors.primaryContainer,
          shape: const CircleBorder(),
          elevation: 0,
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            splashColor: AppColors.primaryPressed.withValues(alpha: 0.35),
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.45),
                  width: 1,
                ),
                boxShadow: AppShadows.elevated,
              ),
              alignment: Alignment.center,
              child: Icon(
                TablerIcons.plus,
                size: (size * 0.48).clamp(22.0, 28.0),
                color: AppColors.textOnPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ConcaveNotchBarPainter extends CustomPainter {
  const _ConcaveNotchBarPainter({
    required this.fillColor,
    required this.borderColor,
    required this.notchWidth,
    required this.notchDepth,
    required this.notchShoulder,
  });

  final Color fillColor;
  final Color borderColor;
  final double notchWidth;
  final double notchDepth;
  final double notchShoulder;

  Path _buildTopEdge(Size size) {
    final cx = size.width / 2;
    final half = notchWidth / 2;
    final leftStart = cx - half - notchShoulder;
    final rightEnd = cx + half + notchShoulder;
    final ctrlOuter = notchWidth * 0.025;
    final ctrlInner = notchWidth * 0.098;

    return Path()
      ..moveTo(0, 0)
      ..lineTo(leftStart, 0)
      ..cubicTo(
        cx - half + ctrlOuter,
        0,
        cx - half + ctrlInner,
        notchDepth,
        cx,
        notchDepth,
      )
      ..cubicTo(
        cx + half - ctrlInner,
        notchDepth,
        cx + half - ctrlOuter,
        0,
        rightEnd,
        0,
      )
      ..lineTo(size.width, 0);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final topEdge = _buildTopEdge(size);
    final fillPath = Path.from(topEdge)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      fillPath,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill,
    );

    canvas.drawPath(
      topEdge,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );
  }

  @override
  bool shouldRepaint(covariant _ConcaveNotchBarPainter oldDelegate) =>
      fillColor != oldDelegate.fillColor ||
      borderColor != oldDelegate.borderColor ||
      notchWidth != oldDelegate.notchWidth ||
      notchDepth != oldDelegate.notchDepth ||
      notchShoulder != oldDelegate.notchShoulder;
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.item,
    required this.active,
    required this.barHeight,
    required this.onTap,
  });

  final FreadNavItem item;
  final bool active;
  final double barHeight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final iconColor = active ? AppColors.primary : AppColors.textTertiary;
    final labelColor = active ? AppColors.textPrimary : AppColors.textTertiary;
    return Semantics(
      button: true,
      selected: active,
      label: item.label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: barHeight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(
                      active ? item.activeIcon : item.icon,
                      size: AppSetting.setWidth(21).clamp(18.0, 24.0),
                      color: iconColor,
                    ),
                    if (item.badgeCount > 0)
                      Positioned(
                        top: -AppSetting.setHeight(5),
                        right: -AppSetting.setWidth(9),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSetting.setWidth(4),
                            vertical: AppSetting.setHeight(1),
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryContainer,
                            borderRadius: AppRadius.pillRadius,
                          ),
                          child: Text(
                            item.badgeCount > 9 ? '9+' : '${item.badgeCount}',
                            style: AppTypography.monoSmall.copyWith(
                              fontSize: AppSetting.setFontSize(8),
                              color: AppColors.textOnPrimary,
                              height: 1.1,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                Space.h(4),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSetting.setWidth(2),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      item.label,
                      maxLines: 1,
                      style: AppTypography.monoSmall.copyWith(
                        fontSize: AppSetting.setFontSize(10),
                        color: labelColor,
                        height: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
