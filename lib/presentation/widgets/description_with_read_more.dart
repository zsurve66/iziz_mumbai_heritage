import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

class DescriptionWithReadMore extends StatefulWidget {
  final String description;
  final String image;
  final String title;
  final String type;
  final List<String> languages;
  final ThemeData theme;
  final ScrollController scrollController;

  const DescriptionWithReadMore({
    super.key,
    required this.description,
    required this.theme,
    required this.scrollController,
    required this.title,
    required this.type,
    required this.languages,
    required this.image,
  });

  @override
  State<DescriptionWithReadMore> createState() =>
      _DescriptionWithReadMoreState();
}

class _DescriptionWithReadMoreState extends State<DescriptionWithReadMore>
    with SingleTickerProviderStateMixin {
  static const int _truncateLength = 250;
  bool _isExpanded = false;
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 400));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shortHtml = widget.description.length > _truncateLength
        ? '${widget.description.substring(0, _truncateLength)}...'
        : widget.description;

    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: SlideTransition(
        position: _slideAnimation,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 24),
                  decoration: BoxDecoration(
                    color: widget.theme.colorScheme.onSurface.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              Container(
                width: double.infinity,
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade100,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    imageUrl: widget.image,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const Center(
                      child: Icon(
                        Icons.photo_size_select_actual_outlined,
                        size: 80,
                        color: Colors.blueGrey,
                      ),
                    ),
                    errorWidget: (context, url, error) => const Center(
                      child: Icon(
                        Icons.broken_image_outlined,
                        size: 80,
                        color: Colors.redAccent,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Title
              Text(
                widget.title,
                style: widget.theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: widget.theme.colorScheme.onSurface,
                ),
              ),

              const SizedBox(height: 8),

              // Chips row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildChip(
                    widget.type.toUpperCase(),
                    widget.theme.colorScheme.primary,
                  ),
                  _buildScrollableLanguages(
                    widget.languages,
                    widget.theme.colorScheme.primary,
                  ),
                ],
              ),
              Html(
                data: _isExpanded ? widget.description : shortHtml,
                style: {
                  "body": Style(
                    fontSize: FontSize(14),
                    lineHeight: const LineHeight(1.5),
                    color: widget.theme.colorScheme.onSurfaceVariant,
                  ),
                },
              ),
              if (widget.description.length > _truncateLength)
                GestureDetector(
                  onTap: () => setState(() => _isExpanded = !_isExpanded),
                  child: Text(
                    _isExpanded ? 'Read Less' : 'Read More',
                    style: widget.theme.textTheme.bodySmall?.copyWith(
                      color: widget.theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildScrollableLanguages(List<String> languages, Color color) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: languages.map((lang) {
          return Container(
            margin: const EdgeInsets.only(right: 6),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(123),
            ),
            child: Text(
              lang.toUpperCase(),
              style: TextStyle(color: color, fontSize: 12),
            ),
          );
        }).toList(),
      ),
    );
  }
}
