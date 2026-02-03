import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:peace_radio/feature/course/features/support/viewmodel/faculty_provider.dart';
import 'package:peace_radio/feature/course/features/course/model/faculty.dart';

class FacultiesScreen extends ConsumerStatefulWidget {
  const FacultiesScreen({super.key});

  static const String route = '/faculties-screen';

  @override
  ConsumerState<FacultiesScreen> createState() => _FacultiesScreenState();
}

class _FacultiesScreenState extends ConsumerState<FacultiesScreen> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Initial fetch
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(facultyListProvider.notifier).fetchFaculties();
    });

    // Setup infinite scroll
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      ref.read(facultyListProvider.notifier).fetchFaculties();
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final facultiesState = ref.watch(facultyListProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF00A881),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Our Faculties',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          // Header section
          Container(
            width: double.maxFinite,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(25),
              ),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFF00A881),
                  const Color(0xFF00A881).withValues(alpha: 0.8),
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
              child: Column(
                children: [
                  const Text(
                    'Meet our experienced instructors and scholars',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${facultiesState.faculties.length} Instructors',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Content
          Expanded(
            child: RefreshIndicator(
              onRefresh:
                  () => ref
                      .read(facultyListProvider.notifier)
                      .fetchFaculties(isRefresh: true),
              color: const Color(0xFF00A881),
              child: _buildContent(facultiesState),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(FacultyListState state) {
    if (state.faculties.isEmpty && state.isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF00A881)),
        ),
      );
    }

    if (state.faculties.isEmpty && state.error) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'Failed to load faculty',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Please try again',
              style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed:
                  () => ref
                      .read(facultyListProvider.notifier)
                      .fetchFaculties(isRefresh: true),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00A881),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: state.faculties.length + (state.isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == state.faculties.length) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF00A881)),
              ),
            ),
          );
        }

        final faculty = state.faculties[index];
        return _buildFacultyCard(faculty);
      },
    );
  }

  Widget _buildFacultyCard(FacultyModel faculty) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(16),
        shadowColor: Colors.black.withValues(alpha: 0.1),
        child: InkWell(
          onTap: () => _showFacultyDetails(faculty),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
            ),
            child: Row(
              children: [
                // Avatar
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        const Color(0xFF00A881),
                        const Color(0xFF00A881).withValues(alpha: 0.7),
                      ],
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child:
                        faculty.photoUrl != null && faculty.photoUrl != false
                            ? Image.network(
                              faculty.photoUrl,
                              fit: BoxFit.cover,
                              errorBuilder:
                                  (context, error, stackTrace) =>
                                      _buildInitialAvatar(faculty.name ?? ''),
                            )
                            : _buildInitialAvatar(faculty.name ?? ""),
                  ),
                ),

                const SizedBox(width: 16),

                // Faculty Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        faculty.name ?? '',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2D3748),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF00A881).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'View Profile',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF00A881),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Arrow Icon
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.grey[400],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInitialAvatar(String name) {
    String initial = name.isNotEmpty ? name[0].toUpperCase() : '?';

    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF00A881),
            const Color(0xFF00A881).withValues(alpha: 0.7),
          ],
        ),
      ),
      child: Center(
        child: Text(
          initial,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  void _showFacultyDetails(FacultyModel faculty) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6,
          maxChildSize: 0.85,
          builder: (context, scrollController) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: FacultyDetails(
                faculty: faculty,
                controller: scrollController,
              ),
            );
          },
        );
      },
    );
  }
}

class FacultyDetails extends StatelessWidget {
  final FacultyModel faculty;
  final ScrollController? controller;
  final bool isFromTab;

  const FacultyDetails({
    super.key,
    required this.faculty,
    required this.controller,
    this.isFromTab = false,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: isFromTab ? const EdgeInsets.all(15):EdgeInsets.zero,
      controller: controller,
      child: Stack(
        children: [
          Column(
            children: [
              if(!isFromTab)Container(
                margin: const EdgeInsets.symmetric(vertical: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              Container(
                width: isFromTab ? 80 : 120,
                height: isFromTab? 80 : 120,
                alignment: Alignment.center,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color(0xFF00A881),
                      const Color(0xFF00A881).withValues(alpha: 0.7),
                    ],
                  ),
                ),
                child:
                    faculty.photoUrl != null && faculty.photoUrl != false
                        ? CachedNetworkImage(
                          height: 120,
                          width: 120,
                          fit: BoxFit.cover,
                          imageUrl: faculty.photoUrl,
                          errorWidget:
                              (context, url, error) =>
                                  buildInitialAvatar(faculty.name ?? ''),
                        )
                        : buildInitialAvatar(faculty.name ?? ''),
              ),
              const SizedBox(height: 12),
              Text(
                faculty.name ?? '',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3748),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Html(
                  data: faculty.description,
                  style: {
                    "body": Style(
                      margin: Margins.zero,
                      padding: HtmlPaddings.zero,
                      fontSize: FontSize(isFromTab ? 15: 16),
                      color: const Color(0xFF4A5568),
                    ),
                  },
                ),
              ),
            ],
          ),
          if(!isFromTab) Positioned(
            top: 20,
            right: 20,
            child: IconButton.outlined(
              style: IconButton.styleFrom(
                backgroundColor: Colors.grey.shade100,
                side: BorderSide.none
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.close),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildInitialAvatar(String name) {
    String initial = name.isNotEmpty ? name[0].toUpperCase() : '?';

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF00A881),
            const Color(0xFF00A881).withValues(alpha: 0.7),
          ],
        ),
      ),
      child: Center(
        child: Text(
          initial,
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
