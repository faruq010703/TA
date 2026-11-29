import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/theme/text_styles.dart';
import '../../domain/models/reading_document.dart';
import '../controllers/home_controller.dart';
import '../widgets/reading_history_card.dart';
import 'reader_screen.dart';

/// Layar Koleksi Dokumen & Riwayat Membaca
/// Menampilkan daftar seluruh dokumen yang pernah diunggah/dipindai/dibaca,
/// lengkap dengan filter status baca dan akses instan ke ReaderScreen.
class CollectionScreen extends ConsumerStatefulWidget {
  final void Function(ReadingDocument)? onOpenDocument;

  const CollectionScreen({super.key, this.onOpenDocument});

  @override
  ConsumerState<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends ConsumerState<CollectionScreen> {
  int _selectedFilter = 0; // 0: Semua, 1: Sedang Dibaca, 2: Selesai
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openDocument(BuildContext context, ReadingDocument document) {
    if (widget.onOpenDocument != null) {
      widget.onOpenDocument!(document);
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ReaderScreen(document: document),
        ),
      );
    }
  }

  List<ReadingDocument> _filterDocuments(List<ReadingDocument> docs) {
    var result = docs;
    if (_selectedFilter == 1) {
      result = result.where((doc) => !doc.isCompleted).toList();
    } else if (_selectedFilter == 2) {
      result = result.where((doc) => doc.isCompleted).toList();
    }

    if (_searchQuery.trim().isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      result = result.where((doc) {
        return doc.title.toLowerCase().contains(query) ||
            doc.content.toLowerCase().contains(query);
      }).toList();
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeControllerProvider);
    final controller = ref.read(homeControllerProvider.notifier);
    final filteredHistory = _filterDocuments(state.history);
    final isStandalone = Navigator.canPop(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // HEADER ATAS KOLEKSI
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: AppDimens.space20,
                  right: AppDimens.space20,
                  top: AppDimens.space14,
                  bottom: AppDimens.space8,
                ),
                child: Row(
                  children: [
                    if (isStandalone) ...[
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_rounded,
                          color: Color(0xFF1E242B),
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 4),
                    ],
                    Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(AppDimens.radiusS),
                      ),
                      child: const Icon(
                        Icons.auto_stories_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: AppDimens.space10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Koleksi Bacaan',
                            style: AppTextStyles.titleMedium.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 18,
                              color: const Color(0xFF1E242B),
                              letterSpacing: 0.3,
                            ),
                          ),
                          Text(
                            '${state.history.length} dokumen tersimpan',
                            style: AppTextStyles.bodySmall.copyWith(
                              fontSize: 11.5,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // KOLOM PENCARIAN
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimens.space20,
                  vertical: AppDimens.space8,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE8E2D5), width: 1.0),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x0A1F2937),
                        blurRadius: 10,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) {
                      setState(() {
                        _searchQuery = val;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Cari judul atau isi dokumen...',
                      hintStyle: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textMuted,
                        fontSize: 13,
                      ),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear_rounded, size: 18),
                              onPressed: () {
                                _searchController.clear();
                                setState(() {
                                  _searchQuery = '';
                                });
                              },
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // FILTER TABS: SEMUA, SEDANG DIBACA, SELESAI
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimens.space20,
                  vertical: AppDimens.space6,
                ),
                child: Row(
                  children: [
                    _buildFilterChip('Semua (${state.history.length})', 0),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                      'Sedang Dibaca (${state.history.where((d) => !d.isCompleted).length})',
                      1,
                    ),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                      'Selesai (${state.history.where((d) => d.isCompleted).length})',
                      2,
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 6),
            ),

            // DAFTAR HISTORIS DOKUMEN KOLEKSI
            if (filteredHistory.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimens.space20,
                    vertical: AppDimens.space24,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(AppDimens.space24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFE8E2D5), width: 1.0),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0D1F2937),
                          blurRadius: 16,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFF4FA),
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xFFE8E2D5)),
                          ),
                          child: const Icon(
                            Icons.auto_stories_outlined,
                            size: 32,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: AppDimens.space14),
                        Text(
                          _searchQuery.isNotEmpty
                              ? 'Dokumen Tidak Ditemukan'
                              : 'Koleksi Masih Kosong',
                          style: AppTextStyles.titleMedium.copyWith(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF1E242B),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _searchQuery.isNotEmpty
                              ? 'Tidak ada dokumen yang cocok dengan kata kunci "$_searchQuery".'
                              : 'Seluruh berkas PDF, hasil foto kamera OCR, dan teks yang Anda baca akan otomatis tersimpan di sini.',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.45,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimens.space20,
                  vertical: AppDimens.space8,
                ),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final doc = filteredHistory[index];
                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: AppDimens.space12,
                        ),
                        child: ReadingHistoryCard(
                          document: doc,
                          onTap: () => _openDocument(context, doc),
                          onDelete: () => controller.deleteDocument(doc.id),
                        ),
                      );
                    },
                    childCount: filteredHistory.length,
                  ),
                ),
              ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 100.0),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, int index) {
    final isSelected = _selectedFilter == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilter = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : const Color(0xFFE8E2D5),
            width: 1.0,
          ),
          boxShadow: isSelected
              ? const [
                  BoxShadow(
                    color: Color(0x202B4C7E),
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: isSelected ? Colors.white : const Color(0xFF4A5568),
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            fontSize: 11.5,
          ),
        ),
      ),
    );
  }
}
