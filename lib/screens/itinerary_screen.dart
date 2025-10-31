import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/trip_data.dart';
import '../models/itinerary_stop.dart';
import '../models/itinerary_day.dart';
import '../models/activity.dart';
import '../constants/app_constants.dart';

class ItineraryScreen extends StatelessWidget {
  final TripData tripData;
  final String? selectedCity;

  const ItineraryScreen({super.key, required this.tripData, this.selectedCity});

  @override
  Widget build(BuildContext context) {
    final stops = selectedCity != null
        ? tripData.itinerary
              .where(
                (stop) =>
                    stop.city.toLowerCase() == selectedCity!.toLowerCase(),
              )
              .toList()
        : tripData.itinerary;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: stops.isEmpty
          ? const _EmptyState()
          : ListView.separated(
              padding: AppConstants.screenPaddingAll,
              itemCount: stops.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(height: AppConstants.cardMarginBottom),
              itemBuilder: (context, index) {
                final stop = stops[index];
                return _ItineraryCard(stop: stop);
              },
            ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('No hay itinerarios disponibles'));
  }
}

class _ItineraryCard extends StatefulWidget {
  final ItineraryStop stop;

  const _ItineraryCard({required this.stop});

  @override
  State<_ItineraryCard> createState() => _ItineraryCardState();
}

class _ItineraryCardState extends State<_ItineraryCard>
    with SingleTickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _animationController;
  int _currentDayIndex = 0;
  double _pageOffset = 0.0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _pageController.addListener(() {
      if (_pageController.hasClients) {
        setState(() {
          _pageOffset = _pageController.page! - _currentDayIndex;
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentDayIndex = index;
      _pageOffset = 0.0;
    });
    _animationController.forward(from: 0.0);
  }

  void _goToPreviousDay() {
    if (_currentDayIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _goToNextDay() {
    if (_currentDayIndex < widget.stop.days.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    }
  }

  String _formatDayShort(DateTime date) {
    const weekdays = ['Dom', 'Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb'];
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

    final weekdayIndex = date.weekday % 7;
    final weekday = weekdays[weekdayIndex];
    final day = date.day.toString().padLeft(2, '0');
    final month = months[date.month];

    return '$weekday $day $month';
  }

  DateTime? _parseDate(String dateStr) {
    try {
      return DateTime.parse(dateStr);
    } catch (e) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final days = widget.stop.days;

    if (days.isEmpty) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);

    return Container(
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
            // Elegant header
            _CardHeader(
              city: widget.stop.city,
              dates: widget.stop.dates,
              theme: theme,
            ),

            // Swipeable content area
            SizedBox(
              height: 420,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                physics: const BouncingScrollPhysics(),
                itemCount: days.length,
                itemBuilder: (context, dayIndex) {
                  final day = days[dayIndex];
                  final date = _parseDate(day.date);

                  // Calculate parallax effect
                  final offset = (dayIndex - _currentDayIndex) + _pageOffset;
                  final opacity = (1 - (offset.abs() * 0.3)).clamp(0.0, 1.0);

                  return Opacity(
                    opacity: opacity,
                    child: Transform.translate(
                      offset: Offset(offset * 20, 0),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: _DaySlide(
                          day: day,
                          date: date,
                          city: widget.stop.city,
                          formatDayShort: _formatDayShort,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Refined navigation indicator
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AppConstants.spacingM,
              ),
              child: _NavigationIndicator(
                currentIndex: _currentDayIndex,
                totalDays: days.length,
                theme: theme,
              ),
            ),

            // Minimal navigation buttons
            Padding(
              padding: EdgeInsets.only(
                left: AppConstants.cardPadding,
                right: AppConstants.cardPadding,
                bottom: AppConstants.cardPadding,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _MinimalNavButton(
                    icon: CupertinoIcons.chevron_left,
                    onTap: _goToPreviousDay,
                    isEnabled: _currentDayIndex > 0,
                    theme: theme,
                  ),
                  Text(
                    '${_currentDayIndex + 1} de ${days.length}',
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeS,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[AppConstants.greyMedium],
                      letterSpacing: 0.2,
                    ),
                  ),
                  _MinimalNavButton(
                    icon: CupertinoIcons.chevron_right,
                    onTap: _goToNextDay,
                    isEnabled: _currentDayIndex < days.length - 1,
                    theme: theme,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardHeader extends StatelessWidget {
  final String city;
  final String dates;
  final ThemeData theme;

  const _CardHeader({
    required this.city,
    required this.dates,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppConstants.cardPaddingAll,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primary.withOpacity(
              AppConstants.gradientEndOpacity,
            ),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  CupertinoIcons.calendar,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      city,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: AppConstants.fontSizeXL,
                        fontWeight: FontWeight.bold,
                        letterSpacing: AppConstants.letterSpacingMedium,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Itinerario',
                      style: TextStyle(
                        color: Colors.white.withOpacity(
                          AppConstants.subtitleOpacity,
                        ),
                        fontSize: AppConstants.fontSizeS,
                        letterSpacing: AppConstants.letterSpacingNormal,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.spacingL),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(CupertinoIcons.clock, color: Colors.white, size: 14),
                const SizedBox(width: 6),
                Text(
                  dates,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DaySlide extends StatelessWidget {
  final ItineraryDay day;
  final DateTime? date;
  final String city;
  final String Function(DateTime) formatDayShort;

  const _DaySlide({
    required this.day,
    required this.date,
    required this.city,
    required this.formatDayShort,
  });

  IconData _getPeriodIcon(String period) {
    switch (period.toLowerCase()) {
      case 'mañana':
        return CupertinoIcons.sunrise_fill;
      case 'tarde':
        return CupertinoIcons.sun_max_fill;
      case 'noche':
        return CupertinoIcons.moon_fill;
      default:
        return CupertinoIcons.circle_fill;
    }
  }

  Color _getPeriodColor(String period, ThemeData theme) {
    switch (period.toLowerCase()) {
      case 'mañana':
        return Colors.orange;
      case 'tarde':
        return Colors.amber;
      case 'noche':
        return Colors.indigo;
      default:
        return theme.colorScheme.primary;
    }
  }

  String _capitalizeFirst(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  Future<void> _launchActivityLink(String description, String city) async {
    final query = Uri.encodeComponent('$description $city');
    final url = 'https://www.google.com/search?q=$query';

    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      debugPrint('Error launching URL: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dateStr = date != null ? formatDayShort(date!) : day.date;

    final morningActivity = day.activities.firstWhere(
      (a) => a.period.toLowerCase() == 'mañana',
      orElse: () =>
          Activity(period: 'mañana', description: 'No activity defined'),
    );
    final afternoonActivity = day.activities.firstWhere(
      (a) => a.period.toLowerCase() == 'tarde',
      orElse: () =>
          Activity(period: 'tarde', description: 'No activity defined'),
    );
    final nightActivity = day.activities.firstWhere(
      (a) => a.period.toLowerCase() == 'noche',
      orElse: () =>
          Activity(period: 'noche', description: 'No activity defined'),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Date header with elegant typography
        Padding(
          padding: const EdgeInsets.only(bottom: AppConstants.spacingL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                dateStr,
                style: const TextStyle(
                  fontSize: AppConstants.fontSizeL,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppConstants.spacingXS),
              Text(
                city,
                style: TextStyle(
                  fontSize: AppConstants.fontSizeS,
                  color: Colors.grey[AppConstants.greyMedium],
                ),
              ),
            ],
          ),
        ),

        // Activities list with beautiful spacing
        Expanded(
          child: ListView(
            physics: const BouncingScrollPhysics(),
            children: [
              _ActivityCard(
                activity: morningActivity,
                getPeriodIcon: _getPeriodIcon,
                getPeriodColor: (p) => _getPeriodColor(p, theme),
                capitalizeFirst: _capitalizeFirst,
                onTap: () =>
                    _launchActivityLink(morningActivity.description, city),
              ),
              const SizedBox(height: AppConstants.spacingM),
              _ActivityCard(
                activity: afternoonActivity,
                getPeriodIcon: _getPeriodIcon,
                getPeriodColor: (p) => _getPeriodColor(p, theme),
                capitalizeFirst: _capitalizeFirst,
                onTap: () =>
                    _launchActivityLink(afternoonActivity.description, city),
              ),
              const SizedBox(height: AppConstants.spacingM),
              _ActivityCard(
                activity: nightActivity,
                getPeriodIcon: _getPeriodIcon,
                getPeriodColor: (p) => _getPeriodColor(p, theme),
                capitalizeFirst: _capitalizeFirst,
                onTap: () =>
                    _launchActivityLink(nightActivity.description, city),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ActivityCard extends StatelessWidget {
  final Activity activity;
  final IconData Function(String) getPeriodIcon;
  final Color Function(String) getPeriodColor;
  final String Function(String) capitalizeFirst;
  final VoidCallback onTap;

  const _ActivityCard({
    required this.activity,
    required this.getPeriodIcon,
    required this.getPeriodColor,
    required this.capitalizeFirst,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final periodColor = getPeriodColor(activity.period);
    final isNoActivity =
        activity.description.toLowerCase() == 'no activity defined';

    return CupertinoButton(
      padding: EdgeInsets.zero,
      minSize: 0,
      onPressed: isNoActivity ? null : onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: periodColor.withOpacity(0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: periodColor.withOpacity(0.15), width: 1),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon with beautiful background
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: periodColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                getPeriodIcon(activity.period),
                color: periodColor,
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    capitalizeFirst(activity.period),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: periodColor,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    activity.description,
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeM,
                      color: isNoActivity
                          ? Colors.grey[AppConstants.greyMedium]
                          : Colors.grey[AppConstants.greyDark],
                      fontStyle: isNoActivity
                          ? FontStyle.italic
                          : FontStyle.normal,
                    ),
                  ),
                ],
              ),
            ),
            if (!isNoActivity) ...[
              const SizedBox(width: 12),
              Icon(
                CupertinoIcons.chevron_right,
                size: 18,
                color: periodColor.withOpacity(0.6),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _NavigationIndicator extends StatelessWidget {
  final int currentIndex;
  final int totalDays;
  final ThemeData theme;

  const _NavigationIndicator({
    required this.currentIndex,
    required this.totalDays,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalDays, (index) {
        final isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          width: isActive ? 28 : 8,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: isActive ? theme.colorScheme.primary : Colors.grey[300],
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

class _MinimalNavButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isEnabled;
  final ThemeData theme;

  const _MinimalNavButton({
    required this.icon,
    required this.onTap,
    required this.isEnabled,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minSize: 0,
      onPressed: isEnabled ? onTap : null,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: isEnabled
              ? theme.colorScheme.primary.withOpacity(
                  AppConstants.backgroundOpacity,
                )
              : Colors.grey[200],
          borderRadius: BorderRadius.circular(AppConstants.buttonBorderRadius),
          border: isEnabled
              ? Border.all(
                  color: theme.colorScheme.primary.withOpacity(
                    AppConstants.borderOpacity,
                  ),
                  width: AppConstants.buttonBorderWidth,
                )
              : null,
        ),
        child: Icon(
          icon,
          size: AppConstants.iconSizeS,
          color: isEnabled ? theme.colorScheme.primary : Colors.grey[600],
        ),
      ),
    );
  }
}
