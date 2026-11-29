import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/accessible_card.dart';

/// Kartu aksi utama berukuran besar, berjarak renggang, dan mudah disentuh
/// oleh pengguna disleksia dewasa.
class ActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String badgeText;
  final IconData icon;
  final Color backgroundColor;
  final Color borderColor;
  final Color iconColor;
  final Color iconBgColor;
  final VoidCallback onTap;

  const ActionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.icon,
    required this.backgroundColor,
    required this.borderColor,
    required this.iconColor,
    required this.iconBgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AccessibleCard(
      onTap: onTap,
      backgroundColor: backgroundColor,
      borderColor: borderColor,
      borderWidth: 1.0,
      borderRadius: AppDimens.radiusXL,
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.space18,
        vertical: AppDimens.space16,
      ),
      semanticLabel: '$title. $subtitle. Tombol aksi.',
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: 88,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Kontainer Ikon Berbentuk Kotak Membulat (BorderRadius: 14) Bento Card
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: iconColor.withValues(alpha: 0.18),
                  width: 1.0,
                ),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 26,
              ),
            ),
            const SizedBox(width: AppDimens.space16),

            // Teks Judul & Deskripsi
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Badge Kategori Kecil
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimens.space8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: iconBgColor,
                      borderRadius: BorderRadius.circular(AppDimens.radiusS),
                    ),
                    child: Text(
                      badgeText.toUpperCase(),
                      style: AppTextStyles.badge.copyWith(
                        color: iconColor,
                        fontSize: 10.0,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimens.space4),

                  // Judul Aksi Besar
                  Text(
                    title,
                    style: AppTextStyles.titleMedium.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 16.0,
                    ),
                  ),
                  const SizedBox(height: 3),

                  // Deskripsi Ramah
                  Text(
                    subtitle,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 12.5,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppDimens.space10),

            // Tombol Panah Bantuan Navigasi (arrow_forward_ios)
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: const Color(0xFFFAF8F5),
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFE8E2D5),
                  width: 1.0,
                ),
              ),
              child: const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Color(0xFF94A3B8),
                size: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

