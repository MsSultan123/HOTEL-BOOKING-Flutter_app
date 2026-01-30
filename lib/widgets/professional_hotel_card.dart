import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/hotel.dart';
import '../theme/professional_theme.dart';

class ProfessionalHotelCard extends StatefulWidget {
  final Hotel hotel;
  final VoidCallback? onTap;
  final VoidCallback? onFavorite;
  final bool isFavorite;

  const ProfessionalHotelCard({
    Key? key,
    required this.hotel,
    this.onTap,
    this.onFavorite,
    this.isFavorite = false,
  }) : super(key: key);

  @override
  State<ProfessionalHotelCard> createState() => _ProfessionalHotelCardState();
}

class _ProfessionalHotelCardState extends State<ProfessionalHotelCard> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    if (isMobile) {
      return _buildMobileCard();
    } else {
      return _buildDesktopCard();
    }
  }

  Widget _buildMobileCard() {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: ProfessionalTheme.spacingMedium),
        decoration: BoxDecoration(
          color: ProfessionalTheme.white,
          borderRadius: BorderRadius.circular(ProfessionalTheme.radiusLarge),
          border: Border.all(color: ProfessionalTheme.dividerGray),
          boxShadow: [ProfessionalTheme.cardShadow],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(ProfessionalTheme.radiusLarge),
                    ),
                    gradient: LinearGradient(
                      colors: [Colors.blue.shade200, Colors.blue.shade100],
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.image,
                      size: 48,
                      color: Colors.blue.shade300,
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: ProfessionalTheme.darkGray.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(
                        ProfessionalTheme.radiusSmall,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: ProfessionalTheme.gold,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${widget.hotel.overallRating}',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: GestureDetector(
                    onTap: () {
                      setState(() => _isFavorite = !_isFavorite);
                      widget.onFavorite?.call();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [ProfessionalTheme.cardShadow],
                      ),
                      child: Icon(
                        _isFavorite
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: _isFavorite
                            ? ProfessionalTheme.dangerRed
                            : ProfessionalTheme.mediumGray,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(ProfessionalTheme.spacingMedium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.hotel.isFeatured || widget.hotel.isSeasonal) ...[
                    Wrap(
                      spacing: 6,
                      children: [
                        if (widget.hotel.isFeatured)
                          _buildTag('Featured', ProfessionalTheme.accentBlue),
                        if (widget.hotel.isSeasonal)
                          _buildTag(
                            '${_getSeasonEmoji(widget.hotel.season)} ${widget.hotel.season}',
                            ProfessionalTheme.warningOrange,
                          ),
                      ],
                    ),
                    const SizedBox(height: ProfessionalTheme.spacingSmall),
                  ],
                  Text(
                    widget.hotel.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: ProfessionalTheme.textPrimary,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: ProfessionalTheme.mediumGray,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${widget.hotel.location}, ${widget.hotel.countryName}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: ProfessionalTheme.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _getCategoryLabel(widget.hotel.category),
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: ProfessionalTheme.textTertiary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '${widget.hotel.reviews.length} reviews',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: ProfessionalTheme.textTertiary,
                        ),
                      ),
                    ],
                  ),
                  const Divider(
                    color: ProfessionalTheme.dividerGray,
                    height: 12,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Price per night',
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              color: ProfessionalTheme.textSecondary,
                            ),
                          ),
                          Text(
                            '\$${widget.hotel.pricePerNight.toStringAsFixed(0)}',
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: ProfessionalTheme.primaryBlue,
                            ),
                          ),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: widget.onTap,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ProfessionalTheme.primaryBlue,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                        ),
                        child: const Text('View'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopCard() {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: ProfessionalTheme.spacingLarge),
        decoration: BoxDecoration(
          color: ProfessionalTheme.white,
          borderRadius: BorderRadius.circular(ProfessionalTheme.radiusLarge),
          border: Border.all(color: ProfessionalTheme.dividerGray),
          boxShadow: [ProfessionalTheme.cardShadow],
        ),
        child: Row(
          children: [
            Container(
              width: 280,
              height: 220,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(ProfessionalTheme.radiusLarge),
                ),
                gradient: LinearGradient(
                  colors: [Colors.blue.shade200, Colors.blue.shade100],
                ),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Icon(
                      Icons.image,
                      size: 64,
                      color: Colors.blue.shade300,
                    ),
                  ),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: ProfessionalTheme.darkGray.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(
                          ProfessionalTheme.radiusSmall,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: ProfessionalTheme.gold,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${widget.hotel.overallRating}',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: GestureDetector(
                      onTap: () {
                        setState(() => _isFavorite = !_isFavorite);
                        widget.onFavorite?.call();
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [ProfessionalTheme.cardShadow],
                        ),
                        child: Icon(
                          _isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: _isFavorite
                              ? ProfessionalTheme.dangerRed
                              : ProfessionalTheme.mediumGray,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(ProfessionalTheme.spacingLarge),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (widget.hotel.isFeatured ||
                            widget.hotel.isSeasonal) ...[
                          Wrap(
                            spacing: 8,
                            children: [
                              if (widget.hotel.isFeatured)
                                _buildTag(
                                    'Featured', ProfessionalTheme.accentBlue),
                              if (widget.hotel.isSeasonal)
                                _buildTag(
                                  '${_getSeasonEmoji(widget.hotel.season)} ${widget.hotel.season}',
                                  ProfessionalTheme.warningOrange,
                                ),
                            ],
                          ),
                          const SizedBox(
                              height: ProfessionalTheme.spacingSmall),
                        ],
                        Text(
                          widget.hotel.name,
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: ProfessionalTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: ProfessionalTheme.spacingSmall),
                        Row(
                          spacing: ProfessionalTheme.spacingLarge,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 14,
                                  color: ProfessionalTheme.mediumGray,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${widget.hotel.location}, ${widget.hotel.countryName}',
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    color: ProfessionalTheme.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: ProfessionalTheme.lightGray,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                _getCategoryLabel(widget.hotel.category),
                                style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  color: ProfessionalTheme.textSecondary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: ProfessionalTheme.spacingSmall),
                        Text(
                          widget.hotel.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: ProfessionalTheme.textSecondary,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: ProfessionalTheme.spacingSmall),
                        if (widget.hotel.nearbyPlaces.isNotEmpty)
                          Wrap(
                            spacing: 8,
                            children: widget.hotel.nearbyPlaces
                                .take(3)
                                .map(
                                  (place) => Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: ProfessionalTheme.lightBlue,
                                      borderRadius: BorderRadius.circular(
                                        ProfessionalTheme.radiusSmall,
                                      ),
                                    ),
                                    child: Text(
                                      place.name,
                                      style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        color: ProfessionalTheme.primaryBlue,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'from',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                color: ProfessionalTheme.textSecondary,
                              ),
                            ),
                            Text(
                              '\$${widget.hotel.pricePerNight.toStringAsFixed(0)}',
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: ProfessionalTheme.primaryBlue,
                              ),
                            ),
                            Text(
                              'per night',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                color: ProfessionalTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        ElevatedButton(
                          onPressed: widget.onTap,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ProfessionalTheme.primaryBlue,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 12,
                            ),
                          ),
                          child: const Text('See availability'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String label, Color backgroundColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(ProfessionalTheme.radiusSmall),
        border: Border.all(color: backgroundColor.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: backgroundColor,
        ),
      ),
    );
  }

  String _getSeasonEmoji(String season) {
    switch (season.toLowerCase()) {
      case 'winter':
        return '❄️';
      case 'summer':
        return '☀️';
      case 'monsoon':
        return '🌧️';
      case 'spring':
        return '🌸';
      case 'autumn':
        return '🍂';
      default:
        return '🏖️';
    }
  }

  String _getCategoryLabel(HotelCategory category) {
    return category
        .toString()
        .split('.')
        .last
        .replaceAllMapped(RegExp(r'([A-Z])'), (match) => ' ${match.group(1)}')
        .trim();
  }
}
