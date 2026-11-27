import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets.dart';

/// 5. Notifikasi dan Peringatan
class NotifikasiScreen extends StatefulWidget {
  const NotifikasiScreen({super.key, required this.onOpenTab});

  /// Pindah tab: 2 = Kamera
  final ValueChanged<int> onOpenTab;

  @override
  State<NotifikasiScreen> createState() => _NotifikasiScreenState();
}

class _NotifikasiScreenState extends State<NotifikasiScreen> {
  static const _tabs = ['Semua', 'Peringatan 3', 'Sistem'];
  int _tab = 1;
  late List<AlertInfo> _items = List.of(alertItems);
  bool _handled = false;

  List<AlertInfo> get _visible => switch (_tab) {
        1 => _items.where((a) => a.kind == AlertKind.alert).toList(),
        2 => _items.where((a) => a.kind == AlertKind.system).toList(),
        _ => _items,
      };

  void _markAllRead() =>
      setState(() => _items = _items.map((a) => a.markRead()).toList());

  @override
  Widget build(BuildContext context) {
    final visible = _visible;
    final days = <String>[];
    for (final a in visible) {
      if (!days.contains(a.day)) days.add(a.day);
    }

    return Column(
      children: [
        ScreenHeader(
          title: 'Notifikasi',
          trailing: TextButton(
            onPressed: _markAllRead,
            style: TextButton.styleFrom(
              minimumSize: const Size(0, 44),
              foregroundColor: AppColors.primary,
              textStyle:
                  const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
            child: const Text('Tandai semua dibaca'),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              spacing: 14,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Segmented(
                  labels: _tabs,
                  selected: _tab,
                  onChanged: (i) => setState(() => _tab = i),
                ),
                if (!_handled)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.redTint,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Row(
                      spacing: 12,
                      children: [
                        Icon(Icons.warning_amber_rounded,
                            color: AppColors.red, size: 24),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '3 peringatan aktif perlu tindakan',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.red,
                                ),
                              ),
                              Text(
                                'Periksa lalu tandai setelah ditangani',
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                if (visible.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 32),
                    child: Center(
                      child: Text(
                        'Tidak ada notifikasi',
                        style: TextStyle(color: AppColors.muted),
                      ),
                    ),
                  ),
                for (final day in days) ...[
                  SectionTitle(day, small: true),
                  for (final a in visible.where((x) => x.day == day))
                    _AlertCard(
                      alert: a,
                      handled: _handled,
                      onViewCamera: () => widget.onOpenTab(2),
                      onHandled: () => setState(() => _handled = true),
                    ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _AlertCard extends StatelessWidget {
  const _AlertCard({
    required this.alert,
    required this.handled,
    required this.onViewCamera,
    required this.onHandled,
  });

  final AlertInfo alert;
  final bool handled;
  final VoidCallback onViewCamera;
  final VoidCallback onHandled;

  @override
  Widget build(BuildContext context) {
    final isMajor = alert.hasActions;
    return AppCard(
      child: Column(
        spacing: 12,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              IconBox(alert.icon, alert.tone),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      spacing: 8,
                      children: [
                        StatusChip(alert.label, alert.tone),
                        Text(
                          alert.time,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.muted,
                          ),
                        ),
                        const Spacer(),
                        if (alert.unread)
                          Semantics(
                            label: 'Belum dibaca',
                            child: const CircleAvatar(
                              radius: 4,
                              backgroundColor: AppColors.primary,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      alert.title,
                      style: TextStyle(
                        fontSize: isMajor ? 15 : 14,
                        fontWeight: isMajor ? FontWeight.w800 : FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      alert.detail ?? alert.subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.muted,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (alert.hasActions)
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onViewCamera,
                    icon: const Icon(Icons.videocam_outlined, size: 18),
                    label: const Text('Lihat kamera'),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 44),
                      backgroundColor: AppColors.primary,
                      textStyle: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: OutlinedButton(
                    onPressed: handled ? null : onHandled,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 44),
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.primary),
                      textStyle: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(handled ? 'Sudah ditangani' : 'Tandai ditangani'),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
