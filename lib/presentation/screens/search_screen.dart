import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:mumbai_heritage_walk/core/constants/app_colors.dart';
import 'package:mumbai_heritage_walk/core/constants/app_strings.dart';
import 'package:mumbai_heritage_walk/core/utils/app_utils.dart';
import 'package:mumbai_heritage_walk/presentation/providers/search_provider.dart';
import 'package:mumbai_heritage_walk/presentation/widgets/empty_search_widget.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();

  void _onSubmitted(String query) {
    if (query.trim().isNotEmpty) {
      context.read<SearchProvider>().search(query.trim());
    }
  }

  void _clearSearch() {
    _controller.clear();
    context.read<SearchProvider>().clear();
    setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _searchAppBar(theme),
      body: Consumer<SearchProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(
              child: SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(strokeWidth: 3),
              ),
            );
          }

          if (provider.error != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  provider.error!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.error,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          if (provider.tourResults.isEmpty) {
            return EmptySearchWidget(
              query: _controller.text,
              onSuggestionTap: (city) {
                _controller.text = city;
                _onSubmitted(city);
                setState(() {});
              },
            );
          }

          return _searchedListView(provider, theme);
        },
      ),
    );
  }

  Widget _searchedListView(SearchProvider provider, ThemeData theme) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      itemCount: provider.tourResults.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 0.72,
      ),
      itemBuilder: (context, index) {
        return _singleSearchedCard(provider, theme, index);
      },
    );
  }

  Widget _singleSearchedCard(
      SearchProvider provider, ThemeData theme, int index) {
    final result = provider.tourResults[index];
    final address = result.address;
    final rating = result.reviews?.ratingAverage;

    return GestureDetector(
      onTap: () => provider.navigateToDetailScreen(result, context),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        elevation: 8,
        shadowColor: Colors.black.withOpacity(0.3),
        clipBehavior: Clip.hardEdge,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Hero(
                tag: result.uuid,
                child: CachedNetworkImage(
                  imageUrl: AppUtils.getImageUrl(result),
                  fit: BoxFit.cover,
                  width: double.infinity,
                  placeholder: (context, url) => Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Colors.blueAccent,
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(Icons.broken_image,
                        size: 48, color: Colors.grey),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Title text
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                (result.content.isNotEmpty &&
                        result.content.first.title.isNotEmpty)
                    ? result.content.first.title
                    : 'No Title Available',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            const SizedBox(height: 4),

            // Address and rating row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  const Icon(Icons.location_on_outlined,
                      size: 16, color: Colors.grey),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      address,
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: Colors.grey.shade600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (rating != null) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.blueAccent.shade100,
                            Colors.blueAccent.shade200
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blueAccent.withOpacity(0.2),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          const Icon(Iconsax.star_1,
                              size: 14, color: Colors.white),
                          const SizedBox(width: 4),
                          Text(
                            rating.toStringAsFixed(1),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  AppBar _searchAppBar(ThemeData theme) {
    return AppBar(
      backgroundColor: const Color(0xfff5f7fa),
      elevation: 0,
      titleSpacing: 0,
      title: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: TextField(
          controller: _controller,
          decoration: InputDecoration(
            hintText: AppStrings.searchCity,
            prefixIcon: Icon(Icons.search, color: theme.colorScheme.primary),
            suffixIcon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _controller.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: _clearSearch,
                      tooltip: 'Clear search',
                    )
                  : const SizedBox.shrink(),
            ),
            border: InputBorder.none,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
          ),
          textInputAction: TextInputAction.search,
          onSubmitted: _onSubmitted,
          style:
              theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
          onChanged: (_) => setState(() {}),
        ),
      ),
    );
  }
}
