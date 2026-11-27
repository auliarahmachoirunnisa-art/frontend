import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets.dart';

/// 6. Riwayat dan Laporan Kejadian (dibuka dari Menu cepat di Dashboard)
class RiwayatScreen extends StatelessWidget {
  const RiwayatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              title: 'Riwayat & Laporan',
              titleSize: 22,
              leading: SquareIconButton(
                icon: Icons.chevron_left_rounded,
                tooltip: 'Kembali',
                onPressed: () => Navigator.of(context).maybePop(),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                child: Column(
                  spacing: 14,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      spacing: 8,
                      children: [
                        const Expanded(
                          child: _FilterButton(
                            icon: Icons.calendar_month_outlined,
                            label: '1–26 Nov 2026',
                          ),
                        ),
                        const Expanded(
                          child: _FilterButton(
                            label: 'Semua jenis',
                            trailing: Icons.keyboard_arrow_down_rounded,
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          tooltip: 'Unduh laporan',
                          icon: const Icon(Icons.download_rounded, size: 20),
                          style: IconButton.styleFrom(
                            fixedSize: const Size(44, 44),
                            backgroundColor: AppColors.primaryTint,
                            foregroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Row(
                      spacing: 10,
                      children: [
                        Expanded(child: _Summary('14', 'Total kejadian')),
                        Expanded(
                          child: _Summary('11', 'Ditangani',
                              color: AppColors.primary),
                        ),
                        Expanded(
                          child: _Summary('3', 'Dalam proses',
                              color: AppColors.amber),
                        ),
                      ],
                    ),
                    AppCard(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 8,
                        children: [
                          const SectionTitle('Kejadian per minggu'),
                          Semantics(
                            label:
                                'Kejadian per minggu pada November 2026: tanggal 1 sampai 7 ada 3, 8 sampai 14 ada 5, 15 sampai 21 ada 4, 22 sampai 26 ada 2',
                            child: SizedBox(
                              height: 108,
                              width: double.infinity,
                              child: CustomPaint(
                                painter: _WeeklyBarPainter(
                                  weeklyIncidentLabels,
                                  weeklyIncidentCounts,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SectionTitle('Daftar kejadian'),
                    for (final i in incidents) _IncidentCard(incident: i),
                  ],
                ),
              ),
            ),
            Container(
              color: AppColors.bg,
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
              child: FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add_rounded, size: 20),
                label: const Text('Buat laporan kejadian'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  backgroundColor: AppColors.primary,
                  textStyle: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({this.icon, required this.label, this.trailing});

  final IconData? icon;
  final String label;
  final IconData? trailing;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {},
        child: SizedBox(
          height: 44,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              spacing: 8,
              children: [
                if (icon != null)
                  Icon(icon, size: 18, color: AppColors.primary),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (trailing != null)
                  Icon(trailing, size: 18, color: AppColors.muted),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary(this.value, this.label, {this.color = AppColors.text});

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              height: 1.1,
              color: color,
            ),
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}

class _IncidentCard extends StatelessWidget {
  const _IncidentCard({required this.incident});

  final IncidentInfo incident;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                incident.date,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.muted,
                ),
              ),
              StatusChip(incident.statusLabel, incident.statusTone),
            ],
          ),
          Text(
            incident.title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          Text(
            incident.location,
            style: const TextStyle(fontSize: 12, color: AppColors.muted),
          ),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.description_outlined, size: 18),
            label: const Text('Lihat laporan'),
            style: TextButton.styleFrom(
              minimumSize: const Size(0, 44),
              padding: EdgeInsets.zero,
              foregroundColor: AppColors.primary,
              textStyle:
                  const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class _WeeklyBarPainter extends CustomPainter {
  _WeeklyBarPainter(this.labels, this.counts);

  final List<String> labels;
  final List<int> counts;

  @override
  void paint(Canvas canvas, Size size) {
    const labelH = 18.0, topPad = 16.0;
    final baseY = size.height - labelH;
    final maxH = baseY - topPad;
    final maxCount = counts.reduce((a, b) => a > b ? a : b);
    final slot = size.width / counts.length;
    const barW = 40.0;

    canvas.drawLine(
      Offset(0, baseY),
      Offset(size.width, baseY),
      Paint()
        ..color = AppColors.border
        ..strokeWidth = 1,
    );

    for (var i = 0; i < counts.length; i++) {
      final cx = slot * i + slot / 2;
      final bh = maxH * counts[i] / maxCount;
      final top = baseY - bh;
      final isMax = counts[i] == maxCount;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(cx - barW / 2, top, barW, bh),
          const Radius.circular(8),
        ),
        Paint()
          ..color = isMax ? AppColors.primary : const Color(0xFFA8CDB7),
      );
      drawChartText(
        canvas,
        '${counts[i]}',
        Offset(cx, top - 16),
        size: 12,
        color: AppColors.text,
        bold: true,
      );
      drawChartText(canvas, labels[i], Offset(cx, baseY + 3));
    }
  }

  @override
  bool shouldRepaint(covariant _WeeklyBarPainter old) =>
      old.labels != labels || old.counts != counts;
}
