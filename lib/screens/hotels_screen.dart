import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/trip_data.dart';
import '../models/hotel.dart';
import '../constants/app_constants.dart';

class HotelsScreen extends StatelessWidget {
  final TripData tripData;
  final String? selectedCity;

  const HotelsScreen({super.key, required this.tripData, this.selectedCity});

  @override
  Widget build(BuildContext context) {
    final hotels = selectedCity != null
        ? tripData.hotels.where((hotel) {
            // Simple city matching - can be improved later
            return hotel.address.toLowerCase().contains(
                  selectedCity!.toLowerCase(),
                ) ||
                hotel.hotelName.toLowerCase().contains(
                  selectedCity!.toLowerCase(),
                );
          }).toList()
        : tripData.hotels;

    return Scaffold(
      body: hotels.isEmpty
          ? const Center(child: Text('No hay alojamientos disponibles'))
          : ListView.builder(
              padding: AppConstants.screenPaddingAll,
              itemCount: hotels.length,
              itemBuilder: (context, index) {
                final hotel = hotels[index];
                return _HotelCard(hotel: hotel);
              },
            ),
    );
  }
}

class _HotelCard extends StatelessWidget {
  final Hotel hotel;

  const _HotelCard({required this.hotel});

  String _formatDate(String dateStr) {
    if (dateStr.isEmpty || dateStr == 'Not defined') return 'No definido';

    try {
      // Parse the date - DateTime.parse handles ISO format like "2025-11-02T14:00:00"
      final date = DateTime.parse(dateStr);

      // Check if it includes time (contains 'T' or has non-zero time)
      if (dateStr.contains('T') || (date.hour != 0 || date.minute != 0)) {
        // Compact format: "Nov 02 | 14:00" (no weekday)
        return '${_getMonth(date.month)} ${date.day.toString().padLeft(2, '0')} | ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
      } else {
        // Just date: "Nov 02"
        return '${_getMonth(date.month)} ${date.day.toString().padLeft(2, '0')}';
      }
    } catch (e) {
      debugPrint('Error formatting date: $dateStr, error: $e');
      // Try manual parsing as fallback
      try {
        final trimmed = dateStr.trim();
        if (trimmed.contains('T')) {
          final parts = trimmed.split('T');
          final dateParts = parts[0].split('-');
          final timeParts = parts.length > 1 ? parts[1].split(':') : null;

          if (dateParts.length >= 3) {
            final month = int.parse(dateParts[1]);
            final day = int.parse(dateParts[2]);

            if (timeParts != null && timeParts.isNotEmpty) {
              final hour = int.tryParse(timeParts[0]) ?? 0;
              final minute = timeParts.length > 1
                  ? (int.tryParse(timeParts[1]) ?? 0)
                  : 0;
              return '${_getMonth(month)} ${day.toString().padLeft(2, '0')} | ${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
            }
            return '${_getMonth(month)} ${day.toString().padLeft(2, '0')}';
          }
        } else {
          final dateParts = trimmed.split('-');
          if (dateParts.length >= 3) {
            final month = int.parse(dateParts[1]);
            final day = int.parse(dateParts[2]);
            return '${_getMonth(month)} ${day.toString().padLeft(2, '0')}';
          }
        }
      } catch (_) {}

      return 'Fecha inválida';
    }
  }

  String _formatDateShort(String dateStr) {
    if (dateStr.isEmpty || dateStr == 'Not defined') return 'No definido';

    try {
      if (dateStr.contains('T')) {
        final date = DateTime.parse(dateStr);
        // Shorter format for compact display: "02 Nov 14:30"
        return '${date.day.toString().padLeft(2, '0')} ${_getMonth(date.month)} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
      } else {
        final date = DateTime.parse(dateStr);
        return '${date.day.toString().padLeft(2, '0')} ${_getMonth(date.month)} ${date.year}';
      }
    } catch (e) {
      return dateStr;
    }
  }

  String _getWeekday(int weekday) {
    const weekdays = ['Dom', 'Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb'];
    return weekdays[weekday % 7];
  }

  String _getMonth(int month) {
    const months = [
      '',
      'Ene',
      'Feb',
      'Mar',
      'Abr',
      'May',
      'Jun',
      'Jul',
      'Ago',
      'Sep',
      'Oct',
      'Nov',
      'Dic',
    ];
    return months[month];
  }

  String _createAppleMapsLink(String address) {
    final encoded = Uri.encodeComponent(address);
    // On iOS, use maps:// scheme for native app
    if (Platform.isIOS) {
      // Use maps:// URL scheme to open native Apple Maps app
      return 'maps://?q=$encoded';
    }
    // For other platforms, use web version
    return 'https://maps.apple.com/?q=$encoded';
  }

  String _createGoogleMapsLink(String address) {
    final encoded = Uri.encodeComponent(address);
    // On iOS, try native app first with comgooglemaps:// scheme
    if (Platform.isIOS) {
      // Use comgooglemaps:// URL scheme to open native Google Maps app
      // Format: comgooglemaps://?q=query
      return 'comgooglemaps://?q=$encoded';
    }
    // For other platforms, use web version
    return 'https://www.google.com/maps/search/?api=1&query=$encoded';
  }

  Future<void> _launchUrl(String url, {String? fallbackUrl}) async {
    try {
      final uri = Uri.parse(url);

      // Check if we can launch the URL (app installed)
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else if (fallbackUrl != null) {
        // If native app not available, try fallback (web version)
        final fallbackUri = Uri.parse(fallbackUrl);
        if (await canLaunchUrl(fallbackUri)) {
          await launchUrl(fallbackUri, mode: LaunchMode.externalApplication);
        }
      }
    } catch (e) {
      // Silently handle errors - the URL might not be launchable
      debugPrint('Error launching URL: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasAddress =
        hotel.address.isNotEmpty && hotel.address != 'Not defined';

    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.cardMarginBottom),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(AppConstants.shadowOpacity),
            blurRadius: AppConstants.shadowBlurRadius,
            offset: AppConstants.shadowOffset,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
        child: Column(
          children: [
            // Hotel header section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.cardPadding,
                vertical: AppConstants.spacingL,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    theme.colorScheme.primary,
                    theme.colorScheme.primary.withOpacity(
                      AppConstants.gradientEndOpacity,
                    ),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    CupertinoIcons.building_2_fill,
                    color: Colors.white,
                    size: 28,
                  ),
                  const SizedBox(width: AppConstants.spacingM),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hotel.hotelName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: AppConstants.fontSizeXL,
                            fontWeight: FontWeight.bold,
                            letterSpacing: AppConstants.letterSpacingMedium,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          hotel.type,
                          style: TextStyle(
                            color: Colors.white.withOpacity(
                              AppConstants.subtitleOpacity,
                            ),
                            fontSize: AppConstants.fontSizeS,
                            letterSpacing: AppConstants.letterSpacingNormal,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Main hotel information
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.cardPadding,
                vertical: AppConstants.spacingL,
              ),
              child: Column(
                children: [
                  // Check-in / Check-out section - Apple-style compact layout
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Check-in section
                      Expanded(
                        child: _DateSection(
                          label: 'Check-in',
                          date: hotel.checkin,
                          formatDate: _formatDate,
                          theme: theme,
                        ),
                      ),
                      // Divider with arrow
                      Padding(
                        padding: const EdgeInsets.only(
                          top: AppConstants.spacingM,
                          left: AppConstants.spacingM,
                          right: AppConstants.spacingM,
                        ),
                        child: Icon(
                          CupertinoIcons.arrow_right,
                          size: 18,
                          color: Colors.grey[400],
                        ),
                      ),
                      // Check-out section
                      Expanded(
                        child: _DateSection(
                          label: 'Check-out',
                          date: hotel.checkout,
                          formatDate: _formatDate,
                          theme: theme,
                          isRightAligned: true,
                        ),
                      ),
                    ],
                  ),

                  // Divider
                  const SizedBox(height: AppConstants.spacingM),
                  Divider(height: 1, thickness: 1, color: Colors.grey[300]),
                  const SizedBox(height: AppConstants.spacingM),

                  // Address section
                  if (hasAddress)
                    Container(
                      padding: const EdgeInsets.all(AppConstants.spacingM),
                      decoration: BoxDecoration(
                        color: Colors.grey[AppConstants.greyLight],
                        borderRadius: BorderRadius.circular(
                          AppConstants.buttonBorderRadius,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            CupertinoIcons.location_solid,
                            size: AppConstants.locationIconSize,
                            color: Colors.grey[AppConstants.greyMedium],
                          ),
                          const SizedBox(width: AppConstants.spacingS),
                          Expanded(
                            child: Text(
                              hotel.address,
                              style: TextStyle(
                                fontSize: AppConstants.infoSize,
                                color: Colors.grey[AppConstants.greyDark],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  // Maps action buttons
                  if (hasAddress) ...[
                    const SizedBox(height: AppConstants.spacingL),
                    Column(
                      children: [
                        _MapButton(
                          imagePath: 'assets/appleMaps.png',
                          label: 'Apple Maps',
                          color: Colors.black,
                          onTap: () async {
                            final address = hotel.address;
                            final nativeUrl = _createAppleMapsLink(address);
                            // Fallback to web version if native app not available
                            final fallbackUrl = Platform.isIOS
                                ? 'http://maps.apple.com/?q=${Uri.encodeComponent(address)}'
                                : null;
                            await _launchUrl(
                              nativeUrl,
                              fallbackUrl: fallbackUrl,
                            );
                          },
                        ),
                        const SizedBox(height: AppConstants.buttonSpacing),
                        _MapButton(
                          imagePath: 'assets/googleMaps.png',
                          label: 'Google Maps',
                          color: const Color(0xFF4285F4),
                          onTap: () async {
                            final address = hotel.address;
                            final nativeUrl = _createGoogleMapsLink(address);
                            // Fallback to web version if native app not installed
                            final fallbackUrl = Platform.isIOS
                                ? 'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(address)}'
                                : null;
                            await _launchUrl(
                              nativeUrl,
                              fallbackUrl: fallbackUrl,
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DateSection extends StatelessWidget {
  final String label;
  final String date;
  final String Function(String) formatDate;
  final ThemeData theme;
  final bool isRightAligned;

  const _DateSection({
    required this.label,
    required this.date,
    required this.formatDate,
    required this.theme,
    this.isRightAligned = false,
  });

  @override
  Widget build(BuildContext context) {
    final formattedDate = formatDate(date);

    return Column(
      crossAxisAlignment: isRightAligned
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        // Label
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: AppConstants.fontSizeXS,
            fontWeight: FontWeight.w600,
            color: Colors.grey[AppConstants.greyMedium],
            letterSpacing: AppConstants.letterSpacingWide,
          ),
        ),
        const SizedBox(height: AppConstants.spacingXS),
        // Date and time - compact layout with wrap support
        Wrap(
          alignment: isRightAligned ? WrapAlignment.end : WrapAlignment.start,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppConstants.spacingXS,
          children: [
            Icon(
              CupertinoIcons.calendar,
              size: AppConstants.iconSizeM,
              color: theme.colorScheme.primary,
            ),
            Text(
              formattedDate,
              style: TextStyle(
                fontSize: AppConstants.fontSizeM,
                fontWeight: FontWeight.w500,
                color: Colors.grey[AppConstants.greyDark],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MapButton extends StatelessWidget {
  final String imagePath;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _MapButton({
    required this.imagePath,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.buttonBorderRadius),
        child: Container(
          padding: AppConstants.buttonPadding,
          decoration: BoxDecoration(
            color: color.withOpacity(AppConstants.backgroundOpacity),
            borderRadius: BorderRadius.circular(
              AppConstants.buttonBorderRadius,
            ),
            border: Border.all(
              color: color.withOpacity(AppConstants.borderOpacity),
              width: AppConstants.buttonBorderWidth,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                imagePath,
                width: AppConstants.mapButtonIconSize,
                height: AppConstants.mapButtonIconSize,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: AppConstants.spacingS),
              Text(
                label,
                style: TextStyle(
                  fontSize: AppConstants.buttonFontSize,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom painter for dashed line
class DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey[300]!
      ..strokeWidth = AppConstants.dashStrokeWidth;

    double startX = 0;

    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, 0),
        Offset(startX + AppConstants.dashWidth, 0),
        paint,
      );
      startX += AppConstants.dashWidth + AppConstants.dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
