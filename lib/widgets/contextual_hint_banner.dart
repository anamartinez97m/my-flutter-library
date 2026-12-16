import 'package:flutter/material.dart';
import 'package:myrandomlibrary/config/v2_design_system.dart';
import 'package:myrandomlibrary/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Dismissible first-time tip banner shown on empty states.
class ContextualHintBanner extends StatefulWidget {
  final String hintKey;
  final String title;
  final String body;
  final String? actionLabel;
  final VoidCallback? onAction;

  const ContextualHintBanner({
    super.key,
    required this.hintKey,
    required this.title,
    required this.body,
    this.actionLabel,
    this.onAction,
  });

  static String prefKey(String hintKey) => 'contextual_hint_dismissed_$hintKey';

  @override
  State<ContextualHintBanner> createState() => _ContextualHintBannerState();
}

class _ContextualHintBannerState extends State<ContextualHintBanner> {
  bool? _dismissed;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final dismissed =
        prefs.getBool(ContextualHintBanner.prefKey(widget.hintKey)) ?? false;
    if (mounted) {
      setState(() => _dismissed = dismissed);
    }
  }

  Future<void> _dismiss() async {
    setState(() => _dismissed = true);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(ContextualHintBanner.prefKey(widget.hintKey), true);
  }

  @override
  Widget build(BuildContext context) {
    if (_dismissed != false) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        color: V2Colors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: V2Colors.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Container(
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: V2Colors.primary, width: 4)),
          ),
          padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.hint_badge.toUpperCase(),
                      style: TextStyle(
                        fontFamily: V2Typography.family,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.6,
                        color: V2Colors.secondary,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _dismiss,
                    icon: Icon(
                      Icons.close_rounded,
                      size: 18,
                      color: V2Colors.textMuted,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 28,
                      minHeight: 28,
                    ),
                    tooltip: l10n.hint_got_it,
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                widget.title,
                style: TextStyle(
                  fontFamily: V2Typography.family,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: V2Colors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.body,
                style: TextStyle(
                  fontFamily: V2Typography.family,
                  fontSize: 12.5,
                  color: V2Colors.textSecondary,
                  height: 1.42,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (widget.actionLabel != null && widget.onAction != null)
                    FilledButton(
                      onPressed: widget.onAction,
                      style: FilledButton.styleFrom(
                        backgroundColor: V2Colors.primary,
                        foregroundColor: V2Colors.onPrimary,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                        elevation: 0,
                      ),
                      child: Text(widget.actionLabel!),
                    ),
                  TextButton(
                    onPressed: _dismiss,
                    style: TextButton.styleFrom(
                      backgroundColor: V2Colors.chip,
                      foregroundColor: V2Colors.primary,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    child: Text(l10n.hint_got_it),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
