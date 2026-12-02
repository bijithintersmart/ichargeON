import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/containers.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/primary_button.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/features/search/data/models/place_model.dart';
import 'package:ichargeon/features/search/domain/repositories/repository.dart';
import 'package:ichargeon/features/search/presentation/bloc/search_bloc.dart';
import 'package:ichargeon/features/search/presentation/widgets/search_initial_screen.dart';
import 'package:ichargeon/features/search/presentation/widgets/search_tile_shimmer.dart';

import '../widgets/search_tile_widget.dart';

class SearchScreen extends StatefulWidget {
  final String heroTag;
  const SearchScreen({super.key, required this.heroTag});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void onSuggestionTap(BuildContext buildContext, Place place) {
    buildContext.read<SearchBloc>().add(SearchEvent.selectSuggestion(place));
    GoRouter.of(buildContext).pop(place.location);
  }

  @override
  Widget build(BuildContext buildContext) {
    return BlocProvider(
      create: (context) => SearchBloc(
        searchRepostiory: locator(),
      )..add(const SearchEvent.loadSearchHistory()),
      child: BlocBuilder<SearchBloc, SearchState>(
        builder: (context, state) {
          return Scaffold(resizeToAvoidBottomInset: false,
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(80),
              child: AppBar(
                backgroundColor: AppColors.black,
                elevation: 0,
                centerTitle: true,
                automaticallyImplyLeading: false,
                title: Hero(
                  tag: widget.heroTag,
                  child: SearchBar(
                    autoFocus: true,
                    onChanged: (query) => context
                        .read<SearchBloc>()
                        .add(SearchEvent.queryChanged(query)),
                    backgroundColor:
                        WidgetStatePropertyAll(AppColors.blackVariant),
                    leading: SvgPicture.asset(AppSvgs.searchIcon, width: 20),
                    // trailing: [
                    //   if (state.isGoogleEnabled && state.isOpenMapEnabled)
                    //     _SourceToggle(
                    //       currentSource: state is SearchLoaded
                    //           ? state.source
                    //           : SearchSource.google,
                    //       onChanged: (source) => context
                    //           .read<SearchBloc>()
                    //           .add(SearchEvent.changeSource(source)),
                    //       isGoogleEnabled: state.isGoogleEnabled,
                    //       isOpenMapEnabled: state.isOpenMapEnabled,
                    //     )
                    // ],
                    hintText: "Search",
                    controller: searchController,
                  ),
                ),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              child: BlocBuilder<SearchBloc, SearchState>(
                builder: (context, state) {
                  if (state is SearchLoading) {
                    return const ShimmerListTile();
                  } else if (state is SearchLoaded) {
                    if (state.searchHistory.isEmpty &&
                        state.suggestions.isEmpty) {
                      return PowerBankSearchWidget();
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        if (state.searchHistory.isNotEmpty &&
                            state.suggestions.isEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              PrimaryButton.color(
                                onPressed: () => context.read<SearchBloc>().add(
                                    const SearchEvent.clearSearchHistory()),
                                backgroundColor: AppColors.white,
                                borderRadius: BorderRadius.circular(15),
                                child: const NormalText(
                                  text: "Clear History",
                                  style: TextStyle(
                                    color: Colors.black,
                                    letterSpacing: .7,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 17),
                              const NormalText(
                                text: "Recent Searches",
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 18,
                                ),
                              ),
                              const SizedBox(height: 16),
                              ...state.searchHistory.map((item) {
                                var data = item;
                                return SearchTileItem(
                                    title: data.displayName.text,
                                    subtitle: data.formattedAddress,
                                    onTap: () =>
                                        onSuggestionTap(context, data));
                              })
                            ],
                          ),
                        if (state.suggestions.isNotEmpty)
                          Expanded(
                            child: ListView.builder(
                              itemCount: state.suggestions.length,
                              itemBuilder: (context, index) {
                                final suggestion = state.suggestions[index];
                                return SearchTileItem(
                                  title: suggestion.displayName.text,
                                  subtitle: suggestion.formattedAddress,
                                  onTap: () =>
                                      onSuggestionTap(context, suggestion),
                                );
                              },
                            ),
                          ),
                      ],
                    );
                  }
                  return const PowerBankSearchWidget();
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

// ignore: unused_element
class _SourceToggle extends StatelessWidget {
  final SearchSource currentSource;
  final Function(SearchSource) onChanged;
  final bool isGoogleEnabled;
  final bool isOpenMapEnabled;

  const _SourceToggle({
    required this.currentSource,
    required this.onChanged,
    required this.isGoogleEnabled,
    required this.isOpenMapEnabled,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 76,
      height: 32,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: AppColors.black,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.1)),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            alignment: currentSource == SearchSource.google
                ? Alignment.centerLeft
                : Alignment.centerRight,
            child: Container(
              width: 36,
              height: 28,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
          Row(
            children: [
              if (isGoogleEnabled)
                _ToggleItem(
                  icon: Icons.travel_explore_rounded,
                  isSelected: currentSource == SearchSource.google,
                  onTap: () => onChanged(SearchSource.google),
                ),
              if (isOpenMapEnabled)
                _ToggleItem(
                  icon: Icons.map_rounded,
                  isSelected: currentSource == SearchSource.osm,
                  onTap: () => onChanged(SearchSource.osm),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ToggleItem extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ToggleItem({
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: Icon(
              icon,
              key: ValueKey(isSelected),
              color: isSelected ? Colors.black : Colors.white54,
              size: 16,
            ),
          ),
        ),
      ),
    );
  }
}
