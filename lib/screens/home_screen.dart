import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../models/trip_data.dart';
import '../constants/app_constants.dart';
import 'flights_screen.dart';
import 'hotels_screen.dart';
import 'itinerary_screen.dart';

enum HomeSection { flights, hotels, itinerary }

class HomeScreen extends StatefulWidget {
  final TripData tripData;

  const HomeScreen({super.key, required this.tripData});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeSection _currentSection = HomeSection.flights;

  void _changeSection(HomeSection section) {
    setState(() {
      _currentSection = section;
    });
  }

  String _getAppBarTitle() {
    switch (_currentSection) {
      case HomeSection.flights:
        return 'Vuelos';
      case HomeSection.hotels:
        return 'Alojamiento';
      case HomeSection.itinerary:
        return 'Itinerario';
    }
  }

  IconData _getAppBarIcon() {
    switch (_currentSection) {
      case HomeSection.flights:
        return CupertinoIcons.airplane;
      case HomeSection.hotels:
        return CupertinoIcons.building_2_fill;
      case HomeSection.itinerary:
        return CupertinoIcons.calendar;
    }
  }

  Widget _getCurrentScreen() {
    switch (_currentSection) {
      case HomeSection.flights:
        return FlightsScreen(tripData: widget.tripData);
      case HomeSection.hotels:
        return HotelsScreen(tripData: widget.tripData);
      case HomeSection.itinerary:
        return ItineraryScreen(tripData: widget.tripData);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      extendBody: true,
      body: _getCurrentScreen(),
      bottomNavigationBar: _CustomBottomNavigationBar(
        currentIndex: _currentSection.index,
        onTap: (index) {
          _changeSection(HomeSection.values[index]);
        },
        theme: theme,
      ),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(110),
        child: _CustomAppBar(
          title: _getAppBarTitle(),
          icon: _getAppBarIcon(),
          theme: theme,
        ),
      ),
    );
  }
}

class _CustomAppBar extends StatelessWidget {
  final String title;
  final IconData icon;
  final ThemeData theme;

  const _CustomAppBar({
    required this.title,
    required this.icon,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                theme.colorScheme.primary.withOpacity(0.95),
                theme.colorScheme.primary.withOpacity(0.85),
              ],
            ),
            border: Border(
              bottom: BorderSide(
                color: Colors.white.withOpacity(0.1),
                width: 0.5,
              ),
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.cardPadding,
                vertical: AppConstants.spacingM,
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: AppConstants.spacingM),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: AppConstants.fontSizeXXL,
                            fontWeight: FontWeight.bold,
                            letterSpacing: AppConstants.letterSpacingMedium,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Mi Viaje',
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
            ),
          ),
        ),
      ),
    );
  }
}

class _CustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final ThemeData theme;

  const _CustomBottomNavigationBar({
    required this.currentIndex,
    required this.onTap,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 88,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            border: Border(
              top: BorderSide(
                color: Colors.black.withOpacity(0.05),
                width: 0.5,
              ),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spacingM,
                vertical: AppConstants.spacingXS,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavItem(
                    icon: CupertinoIcons.airplane,
                    selectedIcon: CupertinoIcons.airplane,
                    label: 'Vuelos',
                    isSelected: currentIndex == 0,
                    onTap: () => onTap(0),
                    theme: theme,
                  ),
                  _NavItem(
                    icon: CupertinoIcons.building_2_fill,
                    selectedIcon: CupertinoIcons.building_2_fill,
                    label: 'Alojamiento',
                    isSelected: currentIndex == 1,
                    onTap: () => onTap(1),
                    theme: theme,
                  ),
                  _NavItem(
                    icon: CupertinoIcons.calendar,
                    selectedIcon: CupertinoIcons.calendar,
                    label: 'Itinerario',
                    isSelected: currentIndex == 2,
                    onTap: () => onTap(2),
                    theme: theme,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final ThemeData theme;

  const _NavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        minSize: 0,
        onPressed: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(
            vertical: AppConstants.spacingXS / 2,
            horizontal: AppConstants.spacingS,
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? theme.colorScheme.primary.withOpacity(0.12)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, animation) {
                  return ScaleTransition(scale: animation, child: child);
                },
                child: Icon(
                  isSelected ? selectedIcon : icon,
                  key: ValueKey(isSelected),
                  color: isSelected
                      ? theme.colorScheme.primary
                      : Colors.grey[AppConstants.greyMedium],
                  size: 22,
                ),
              ),
              const SizedBox(height: 2),
              Flexible(
                child: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeXS,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected
                        ? theme.colorScheme.primary
                        : Colors.grey[AppConstants.greyMedium],
                    letterSpacing: 0.3,
                    height: 1.1,
                  ),
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
