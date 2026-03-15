// dashboard_screen.dart
// Main dashboard UI that loads local family data and renders compact sections.

import 'dart:async';

import 'package:family_dashboard/models/dashboard_entry.dart';
import 'package:family_dashboard/models/child.dart';
import 'package:family_dashboard/models/family_data.dart';
import 'package:family_dashboard/services/date_logic.dart';
import 'package:family_dashboard/services/family_data_service.dart';
import 'package:family_dashboard/theme/app_theme.dart';
import 'package:family_dashboard/widgets/dashboard_entry_card.dart';
import 'package:family_dashboard/widgets/section_header.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, required this.assetPath});

  final String assetPath;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with WidgetsBindingObserver {
  late final Future<FamilyData> _familyDataFuture;
  late DateTime _today;
  Timer? _midnightRefreshTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _familyDataFuture = FamilyDataService(assetPath: widget.assetPath).load();
    _today = DateLogic.dateOnly(DateTime.now());
    _scheduleMidnightRefresh();
  }

  @override
  void dispose() {
    _midnightRefreshTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshTodayIfNeeded();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Family Dashboard')),
      body: FutureBuilder<FamilyData>(
        future: _familyDataFuture,
        builder: (BuildContext context, AsyncSnapshot<FamilyData> snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const _LoadingState();
          }

          if (snapshot.hasError) {
            return _ErrorState(
              assetPath: widget.assetPath,
              error: snapshot.error,
            );
          }

          final FamilyData data = snapshot.requireData;
          final List<DashboardEntry> events = _buildEvents(data, _today);
          final List<DashboardEntry> adults = _buildAdults(data, _today);
          final List<DashboardEntry> children = _buildChildren(data, _today);

          return ListView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
            children: [
              _OverviewCard(
                today: _today,
                assetPath: widget.assetPath,
                eventsCount: events.length,
                adultsCount: adults.length,
                childrenCount: children.length,
              ),
              const SizedBox(height: 24),
              SectionHeader(title: 'Events', count: events.length),
              const SizedBox(height: 12),
              ..._buildEntryCards(events),
              const SizedBox(height: 24),
              SectionHeader(title: 'Adults', count: adults.length),
              const SizedBox(height: 12),
              ..._buildEntryCards(adults),
              const SizedBox(height: 24),
              SectionHeader(title: 'Children', count: children.length),
              const SizedBox(height: 12),
              ..._buildEntryCards(children),
            ],
          );
        },
      ),
    );
  }

  List<DashboardEntry> _buildEvents(FamilyData data, DateTime today) {
    return data.events
        .map(
          (event) => DashboardEntry(
            kind: DashboardEntryKind.event,
            name: event.name,
            dateText: DateLogic.formatIsoDate(event.date),
            statusLabel: event.status,
            ageText: DateLogic.formatAge(
              DateLogic.calculateAge(event.date, today),
            ),
            nextText: DateLogic.formatDays(
              DateLogic.getDaysUntilNext(event.date, today),
            ),
            schoolAge: null,
          ),
        )
        .toList();
  }

  List<DashboardEntry> _buildAdults(FamilyData data, DateTime today) {
    return data.adults
        .map(
          (adult) => DashboardEntry(
            kind: DashboardEntryKind.adult,
            name: adult.name,
            dateText: DateLogic.formatIsoDate(adult.dateOfBirth),
            statusLabel: adult.role,
            ageText: DateLogic.formatAge(
              DateLogic.calculateAge(adult.dateOfBirth, today),
            ),
            nextText: DateLogic.formatDays(
              DateLogic.getDaysUntilNext(adult.dateOfBirth, today),
            ),
            schoolAge: null,
          ),
        )
        .toList();
  }

  List<DashboardEntry> _buildChildren(FamilyData data, DateTime today) {
    final List<Child> sortedChildren = [...data.children]
      ..sort((Child first, Child second) {
        final DateTime? firstDate = first.dateOfBirth;
        final DateTime? secondDate = second.dateOfBirth;

        if (firstDate == null && secondDate == null) {
          return first.name.compareTo(second.name);
        }
        if (firstDate == null) {
          return 1;
        }
        if (secondDate == null) {
          return -1;
        }

        return firstDate.compareTo(secondDate);
      });

    return sortedChildren.map((Child child) {
      final DateTime? dateOfBirth = child.dateOfBirth;
      final int? schoolAge = DateLogic.getChildGradeAge(
        dateOfBirth,
        today,
        data.grades,
      );

      return DashboardEntry(
        kind: DashboardEntryKind.child,
        name: child.name,
        dateText: _childDateText(child),
        statusLabel: DateLogic.getChildGrade(dateOfBirth, today, data.grades),
        ageText: dateOfBirth == null
            ? '--'
            : DateLogic.formatAge(DateLogic.calculateAge(dateOfBirth, today)),
        nextText: dateOfBirth == null
            ? '--'
            : DateLogic.formatDays(
                DateLogic.getDaysUntilNext(dateOfBirth, today),
              ),
        schoolAge: schoolAge,
      );
    }).toList();
  }

  List<Widget> _buildEntryCards(List<DashboardEntry> entries) {
    return entries
        .map(
          (DashboardEntry entry) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: DashboardEntryCard(
              name: entry.name,
              dateText: entry.dateText,
              statusLabel: entry.statusLabel,
              ageText: entry.ageText,
              nextText: entry.nextText,
              accentColor: _accentFor(entry),
            ),
          ),
        )
        .toList();
  }

  Color _accentFor(DashboardEntry entry) {
    final String statusLabel = entry.statusLabel ?? '';

    switch (entry.kind) {
      case DashboardEntryKind.adult:
        if (statusLabel.toLowerCase() == 'wife') {
          return AppTheme.tealAccent;
        }
        return AppTheme.blueAccent;
      case DashboardEntryKind.child:
        final int? schoolAge = entry.schoolAge;
        if (schoolAge != null && schoolAge >= 12) {
          return AppTheme.tealAccent;
        }
        if (schoolAge != null && schoolAge <= 5) {
          return AppTheme.amberAccent;
        }
        return AppTheme.greenAccent;
      case DashboardEntryKind.event:
        return AppTheme.amberAccent;
    }
  }

  String _childDateText(Child child) {
    final DateTime? dateOfBirth = child.dateOfBirth;
    if (dateOfBirth != null) {
      return DateLogic.formatIsoDate(dateOfBirth);
    }

    final String? rawDate = child.rawDateOfBirth;
    if (rawDate != null && rawDate.trim().isNotEmpty) {
      return rawDate;
    }

    return '--';
  }

  void _scheduleMidnightRefresh() {
    _midnightRefreshTimer?.cancel();

    final DateTime now = DateTime.now();
    final DateTime nextMidnight = DateTime(now.year, now.month, now.day + 1);
    final Duration delay = nextMidnight.difference(now);

    _midnightRefreshTimer = Timer(delay, _handleMidnightRefresh);
  }

  void _handleMidnightRefresh() {
    _refreshToday(force: true);
  }

  void _refreshTodayIfNeeded() {
    final DateTime currentDate = DateLogic.dateOnly(DateTime.now());
    if (currentDate != _today) {
      _refreshToday(force: true);
      return;
    }

    _scheduleMidnightRefresh();
  }

  void _refreshToday({bool force = false}) {
    final DateTime currentDate = DateLogic.dateOnly(DateTime.now());
    if (!force && currentDate == _today) {
      return;
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _today = currentDate;
    });
    _scheduleMidnightRefresh();
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({
    required this.today,
    required this.assetPath,
    required this.eventsCount,
    required this.adultsCount,
    required this.childrenCount,
  });

  final DateTime today;
  final String assetPath;
  final int eventsCount;
  final int adultsCount;
  final int childrenCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.border),
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('CURRENT DATE', style: Theme.of(context).textTheme.labelSmall),
          const SizedBox(height: 10),
          Text(
            DateLogic.formatIsoDate(today),
            style: AppTheme.monospace(
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _OverviewStat(label: 'EVENTS', value: '$eventsCount'),
              _OverviewStat(label: 'ADULTS', value: '$adultsCount'),
              _OverviewStat(label: 'CHILDREN', value: '$childrenCount'),
            ],
          ),
          const SizedBox(height: 12),
          _OverviewStat(label: 'SOURCE', value: assetPath, wide: true),
        ],
      ),
    );
  }
}

class _OverviewStat extends StatelessWidget {
  const _OverviewStat({
    required this.label,
    required this.value,
    this.wide = false,
  });

  final String label;
  final String value;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: wide ? double.infinity : null,
      constraints: wide
          ? null
          : const BoxConstraints(minWidth: 112, maxWidth: 160),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.surfaceAlt,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelSmall),
          const SizedBox(height: 8),
          Text(
            value,
            maxLines: wide ? 2 : 1,
            overflow: TextOverflow.ellipsis,
            style: AppTheme.monospace(
              color: wide ? AppTheme.textSecondary : AppTheme.textPrimary,
              fontSize: wide ? 12 : 15,
              fontWeight: wide ? FontWeight.w600 : FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 28,
            height: 28,
            child: CircularProgressIndicator(strokeWidth: 2.4),
          ),
          const SizedBox(height: 16),
          Text(
            'Loading local family data...',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.assetPath, required this.error});

  final String assetPath;
  final Object? error;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Container(
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFF59353C)),
          ),
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Unable to load dashboard data',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              Text(
                'Check the selected asset path and make sure the file exists in your Flutter assets bundle.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              Text('ASSET', style: Theme.of(context).textTheme.labelSmall),
              const SizedBox(height: 6),
              Text(
                assetPath,
                style: AppTheme.monospace(
                  color: AppTheme.textSecondary,
                  fontSize: 12,
                ),
              ),
              if (error != null) ...[
                const SizedBox(height: 16),
                Text('ERROR', style: Theme.of(context).textTheme.labelSmall),
                const SizedBox(height: 6),
                Text(
                  '$error',
                  style: AppTheme.monospace(
                    color: const Color(0xFFFF7B72),
                    fontSize: 12,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
