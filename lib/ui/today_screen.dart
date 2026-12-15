import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../data/family_store.dart';
import '../l10n/app_localizations.dart';
import '../logic/progress.dart';
import '../logic/week.dart';
import '../models/family.dart';
import 'celebration.dart';
import 'common.dart';
import 'habit_editor.dart';
import 'look.dart';
import 'pin_dialog.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key, required this.store});

  final FamilyStore store;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final look = Look.of(context);
    final locale = Localizations.localeOf(context);
    final weekStart = startOfWeek(store.today, store.weekStartFor(locale));
    final me = store.activeMember;
    if (me == null) return Center(child: Text(l10n.noHabitsYet));
    final today = store.today;
    final family = [
      for (final h in store.familyHabits)
        if (h.isScheduledOn(today)) h,
    ];
    final mine = [
      for (final h in store.habitsOf(me.id))
        if (h.isScheduledOn(today)) h,
    ];
    final otherDays = [
      for (final h in [...store.familyHabits, ...store.habitsOf(me.id)])
        if (!h.isScheduledOn(today) && !store.isDoneToday(h)) h,
    ];
    String doneOf(List<Habit> habits) =>
        '${habits.where(store.isDoneToday).length}/${habits.length}';

    final scheduled = [...family, ...mine];
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 16, 96),
      children: [
        _DayHeader(
          date: DateFormat.MMMMEEEEd(locale.toString()).format(store.today),
          greeting: l10n.hiName(me.nickname),
          done: scheduled.where(store.isDoneToday).length,
          total: scheduled.length,
          switcher: _ProfileSwitcher(store: store, onHero: true),
        ),
        if (store.childInView case final child?) ...[
          const SizedBox(height: 12),
          _ChildDayHint(text: l10n.childDayHint(child.nickname)),
        ],
        const SizedBox(height: 4),
        if (family.isNotEmpty) ...[
          SectionTitle(l10n.familyHabits, trailing: doneOf(family)),
          for (final habit in family)
            HabitCard(store: store, habit: habit, weekStart: weekStart),
        ],
        if (mine.isNotEmpty) ...[
          SectionTitle(l10n.myHabits, trailing: doneOf(mine)),
          for (final habit in mine)
            HabitCard(store: store, habit: habit, weekStart: weekStart),
        ],
        if (otherDays.isNotEmpty) ...[
          SectionTitle(l10n.otherDays),
          for (final habit in otherDays)
            HabitCard(store: store, habit: habit, weekStart: weekStart),
        ],
        if (mine.isEmpty && family.isEmpty && otherDays.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 32),
            child: Center(
              child: Text(
                l10n.noHabitsYet,
                style: TextStyle(color: look.muted),
              ),
            ),
          ),
      ],
    );
  }
}

class _ProfileSwitcher extends StatelessWidget {
  const _ProfileSwitcher({required this.store, this.onHero = false});

  final FamilyStore store;

  /// Drawn on the navy My day header, with each member's progress today.
  final bool onHero;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final look = Look.of(context);
    return Semantics(
      label: l10n.switchProfile,
      child: Wrap(
        spacing: onHero ? 2 : 4,
        runSpacing: 4,
        children: [
          for (final m in store.availableMembers)
            _ProfileButton(
              key: Key('profile-${m.id}'),
              name: m.nickname,
              role: m.isParent ? l10n.parent : l10n.child,
              color: memberColor(context, store, m.id),
              selected: m.id == store.activeMember?.id,
              look: look,
              onHero: onHero,
              progress: onHero ? _todayProgress(store, m.id) : null,
              onTap: () => _open(context, store, m),
            ),
        ],
      ),
    );
  }
}

class _ProfileButton extends StatelessWidget {
  const _ProfileButton({
    super.key,
    required this.name,
    required this.role,
    required this.color,
    required this.selected,
    required this.look,
    required this.onTap,
    this.onHero = false,
    this.progress,
  });

  final String name;
  final String role;
  final Color color;
  final bool selected;
  final Look look;
  final VoidCallback onTap;
  final bool onHero;

  /// Share of their habits done today, drawn as a ring around the avatar.
  final double? progress;

  @override
  Widget build(BuildContext context) {
    final ink = onHero ? look.heroInk : look.ink;
    final soft = onHero ? look.heroInk.withValues(alpha: 0.7) : look.muted;
    final ringTrack = onHero
        ? look.heroInk.withValues(alpha: 0.16)
        : look.muted.withValues(alpha: 0.18);
    final ringColor = onHero ? _mint : look.primary;
    return Semantics(
      button: true,
      selected: selected,
      label: '$name, $role',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          child: Column(
            children: [
              SizedBox(
                width: 46,
                height: 46,
                child: CustomPaint(
                  painter: _RingPainter(
                    progress: progress,
                    selected: selected,
                    track: ringTrack,
                    color: ringColor,
                    selectedColor: onHero ? look.heroInk : look.primary,
                  ),
                  child: Center(
                    child: MemberAvatar(name: name, color: color, size: 36),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                name,
                style: TextStyle(
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected ? ink : soft,
                  fontSize: 12,
                ),
              ),
              Text(role, style: TextStyle(color: soft, fontSize: 10)),
            ],
          ),
        ),
      ),
    );
  }
}

/// The ring around a member's avatar: their progress today when known, and
/// a solid ring when they are the one being shown.
class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.progress,
    required this.selected,
    required this.track,
    required this.color,
    required this.selectedColor,
  });

  final double? progress;
  final bool selected;
  final Color track;
  final Color color;
  final Color selectedColor;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 3.0;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    final progress = this.progress;
    if (progress == null) {
      if (selected) canvas.drawOval(rect, paint..color = selectedColor);
      return;
    }
    canvas.drawOval(
      rect,
      paint..color = selected ? selectedColor.withValues(alpha: 0.35) : track,
    );
    if (progress > 0) {
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * progress.clamp(0, 1),
        false,
        paint..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress ||
      old.selected != selected ||
      old.track != track ||
      old.color != color ||
      old.selectedColor != selectedColor;
}

/// Tells a parent they are looking at a child's day.
class _ChildDayHint extends StatelessWidget {
  const _ChildDayHint({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final look = Look.of(context);
    return Container(
      key: const Key('childDayHint'),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: look.tint(look.primary),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(Icons.child_care_rounded, size: 20, color: look.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: TextStyle(color: look.ink, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

/// How much of [memberId]'s own habits for today are done, or null when
/// they have none today.
double? _todayProgress(FamilyStore store, String memberId) {
  final today = [
    for (final h in store.habitsOf(memberId))
      if (h.isScheduledOn(store.today)) h,
  ];
  if (today.isEmpty) return null;
  return today.where(store.isDoneToday).length / today.length;
}

/// The navy card at the top of My day: the date, a greeting, how much of
/// today is done, and the family to switch between.
class _DayHeader extends StatelessWidget {
  const _DayHeader({
    required this.date,
    required this.greeting,
    required this.done,
    required this.total,
    required this.switcher,
  });

  final String date;
  final String greeting;
  final int done;
  final int total;
  final Widget switcher;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final look = Look.of(context);
    final soft = look.heroInk.withValues(alpha: 0.74);
    final allDone = total > 0 && done == total;
    return Container(
      key: const Key('dayHeader'),
      padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 20, 8),
      decoration: BoxDecoration(
        gradient: look.hero,
        borderRadius: BorderRadius.circular(look.radius + 4),
        boxShadow: look.isDark
            ? null
            : const [
                BoxShadow(
                  color: Color(0x330E2345),
                  blurRadius: 24,
                  offset: Offset(0, 10),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            date,
            style: TextStyle(
              color: soft,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Text(greeting, style: look.heading(26, color: look.heroInk)),
          if (total > 0) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                if (allDone) ...[
                  Icon(Icons.verified_rounded, size: 18, color: _mint),
                  const SizedBox(width: 6),
                ],
                Expanded(
                  child: Text(
                    allDone ? l10n.allDoneToday : l10n.doneToday(done, total),
                    style: TextStyle(
                      color: look.heroInk,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _DayBar(done: done, total: total),
          ],
          const SizedBox(height: 12),
          Container(height: 1, color: look.heroInk.withValues(alpha: 0.12)),
          const SizedBox(height: 6),
          switcher,
        ],
      ),
    );
  }
}

/// Bright mint that reads on the navy header.
const _mint = Color(0xFF5BE3B6);

/// One segment per habit today, filled as they get done.
class _DayBar extends StatelessWidget {
  const _DayBar({required this.done, required this.total});

  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    final look = Look.of(context);
    final empty = look.heroInk.withValues(alpha: 0.16);
    Widget piece(bool filled) => AnimatedContainer(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
      height: 8,
      decoration: BoxDecoration(
        color: filled ? _mint : empty,
        borderRadius: BorderRadius.circular(4),
      ),
    );
    // Too many habits for separate pieces: one smooth bar instead.
    if (total > 12) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: done / total),
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic,
          builder: (context, value, _) => LinearProgressIndicator(
            value: value,
            minHeight: 8,
            color: _mint,
            backgroundColor: empty,
          ),
        ),
      );
    }
    return Row(
      children: [
        for (var i = 0; i < total; i++) ...[
          if (i > 0) const SizedBox(width: 4),
          Expanded(child: piece(i < done)),
        ],
      ],
    );
  }
}

Future<void> _open(
  BuildContext context,
  FamilyStore store,
  Member member,
) async {
  if (store.needsPin(member) && !await askPin(context, store, member)) return;
  store.switchTo(member.id);
}

/// One habit for today: tap anywhere to check it in.
class HabitCard extends StatelessWidget {
  const HabitCard({
    super.key,
    required this.store,
    required this.habit,
    required this.weekStart,
  });

  final FamilyStore store;
  final Habit habit;
  final DateTime weekStart;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final look = Look.of(context);
    final done = store.isDoneToday(habit);
    final cat = categoryLook(l10n, store, habit.category);
    final enabled = store.canCheckIn(habit);
    final offDay = !habit.isScheduledOn(store.today) && !done;
    final firstWeekday = store.weekStartFor(Localizations.localeOf(context));

    final Widget subtitle;
    if (offDay) {
      subtitle = _Meta(
        icon: Icons.event_repeat_rounded,
        iconColor: look.muted,
        text: scheduleLabel(context, habit, firstWeekday),
      );
    } else if (habit.isFamily) {
      subtitle = _Meta(
        icon: Icons.groups_rounded,
        iconColor: look.familyColor,
        text: l10n.weekTarget(
          doneThisWeek(habit, store.checkIns, weekStart),
          habit.timesPerWeek,
        ),
      );
    } else {
      final days = streak(habit, store.checkIns, store.today);
      subtitle = Wrap(
        spacing: 10,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(cat.label, style: TextStyle(color: look.muted, fontSize: 13)),
          if (!habit.isEveryDay)
            _Meta(
              icon: Icons.event_repeat_rounded,
              iconColor: look.muted,
              text: scheduleLabel(context, habit, firstWeekday),
            ),
          _Meta(
            icon: Icons.local_fire_department_rounded,
            iconColor: days > 0 ? look.streak : look.muted,
            text: l10n.streakDays(days),
          ),
        ],
      );
    }

    final bubble = HabitBubble(habit: habit, look: cat, size: 46);
    return Semantics(
      checked: done,
      enabled: enabled,
      child: SoftCard(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 14, 12),
        color: done
            ? Color.alphaBlend(look.done.withValues(alpha: 0.07), look.card)
            : null,
        onTap: enabled ? () => _toggle(context) : null,
        child: Row(
          children: [
            if (store.canManage)
              IconButton(
                padding: EdgeInsets.zero,
                tooltip: l10n.editHabit,
                onPressed: () => showHabitEditor(context, store, habit: habit),
                icon: bubble,
              )
            else
              bubble,
            const SizedBox(width: 12),
            Expanded(
              child: Opacity(
                opacity: enabled || done ? 1 : 0.6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 220),
                      style: TextStyle(
                        fontFamily: look.bodyFont,
                        fontFamilyFallback: const [Look.fallbackFont],
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: done ? look.muted : look.ink,
                      ),
                      child: Text(habit.name),
                    ),
                    const SizedBox(height: 4),
                    subtitle,
                  ],
                ),
              ),
            ),
            if (!offDay) ...[
              const SizedBox(width: 8),
              CheckCircle(done: done, enabled: enabled),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _toggle(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final name = store.activeMember?.nickname ?? '';
    if (!store.isDoneToday(habit)) {
      celebrateHabit(context, habit, habit.name);
    }
    final familyCheckIn = await store.toggleToday(habit);
    if (familyCheckIn) {
      // Stand-in for the push notification every member will get.
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.familyCheckedIn(name, habit.name))),
      );
    }
  }
}

class _Meta extends StatelessWidget {
  const _Meta({
    required this.icon,
    required this.iconColor,
    required this.text,
  });

  final IconData icon;
  final Color iconColor;
  final String text;

  @override
  Widget build(BuildContext context) {
    final look = Look.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: iconColor),
        const SizedBox(width: 3),
        Flexible(
          child: Text(text, style: TextStyle(color: look.muted, fontSize: 13)),
        ),
      ],
    );
  }
}

/// The big round check on a habit: empty ring, or a filled circle with a tick.
class CheckCircle extends StatelessWidget {
  const CheckCircle({super.key, required this.done, required this.enabled});

  final bool done;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final look = Look.of(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutBack,
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: done ? look.done : look.background,
        border: Border.all(
          color: done ? look.done : look.muted.withValues(alpha: 0.38),
          width: 2,
        ),
        boxShadow: done && !look.isDark
            ? [
                BoxShadow(
                  color: look.done.withValues(alpha: 0.35),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ]
            : null,
      ),
      child: done
          ? const Icon(Icons.check_rounded, color: Colors.white, size: 22)
          : enabled
          ? null
          : Icon(Icons.lock_outline_rounded, color: look.muted, size: 18),
    );
  }
}

/// The row of family members at the top of a screen, to switch whose habits
/// are shown.
class ProfileSwitcher extends StatelessWidget {
  const ProfileSwitcher({super.key, required this.store});

  final FamilyStore store;

  @override
  Widget build(BuildContext context) => _ProfileSwitcher(store: store);
}
