import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/features/search/viewmodel/search_provider.dart';
import 'package:peace_radio/feature/course/features/search/viewmodel/search_state.dart';
import 'package:peace_radio/feature/course/features/search/widget/search_card.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  static const String route = '/search-screen';

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  final FocusNode searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 200) {
      final state = ref.read(searchNotifierProvider);
      if (!state.isLoading && state.hasMore) {
        ref.read(searchNotifierProvider.notifier).loadMore();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchNotifierProvider);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        bottom: PreferredSize(
          preferredSize: const Size(double.maxFinite, 55),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 10),
            child: Consumer(
              builder: (_, ref, __) {
                return TextField(
                  autofocus: true,
                  focusNode: searchFocusNode,
                  onTapOutside: (event) {
                    searchFocusNode.unfocus();
                  },
                  controller: searchController,
                  onChanged: (value) {
                    if (value.isEmpty) return;
                    ref.read(searchNotifierProvider.notifier).search(searchController.text.trim());
                  },
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    suffixIcon: searchController.text.isEmpty
                        ? const Icon(Icons.search)
                        : IconButton(onPressed: clearText, icon: const Icon(Icons.close)),
                    hintText: 'Search Courses...',
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
      body: SafeArea(child: _buildBody(state)),
    );
  }

  Widget _buildBody(SearchState state) {
    if (searchController.text.isEmpty) {
      return const Center(child: Text('Search Courses'));
    } else if (state.isLoading && state.results.isEmpty) {
      return const Loader();
    } else if (state.results.isEmpty) {
      return const Center(child: Text('No Course Found'));
    } else {
      return ListView.separated(
        shrinkWrap: true,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemCount: state.results.length,
        itemBuilder: (context, index) {
          return SearchCard(course: state.results[index]);
        },
      );
    }
  }

  void clearText(){
    setState(()=>searchController.clear());
    ref.read(searchNotifierProvider.notifier).search(searchController.text.trim());
  }

  @override
  void dispose() {
    searchController.dispose();
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    searchFocusNode.dispose();
    super.dispose();
  }
}
