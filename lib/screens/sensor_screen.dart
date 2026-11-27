import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets.dart';

/// 2. Monitoring Sensor
class SensorScreen extends StatefulWidget {
  const SensorScreen({super.key});

  @override
  State<SensorScreen> createState() => _SensorScreenState();
}

class _SensorScreenState extends State<SensorScreen> {
  static const _filters = ['Semua', 'Suhu', 'Kelembapan', 'Asap', 'Angin'];
  int _filter = 0;

  @override
  Widget build(BuildContext context) {
    final list = _filter == 0
        ? sensorReadings
        : sensorReadings.where((s) => s.category == _filters[_filter]).toList();

    return Column(
      children: [
        const ScreenHeader(
          title: 'Monitoring Sensor',
          subtitle: 'Data langsung · diperbarui 09:40 WIB',
          trailing: SquareIconButton(
            icon: Icons.refresh_rounded,
            tooltip: 'Muat ulang data',
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              spacing: 14,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppCard(
                  radius: 16,
                  onTap: () {},
                  child: const Row(
                    spacing: 10,
                    children: [
                      Icon(Icons.place_outlined,
                          size: 20, color: AppColors.primary),
                      Expanded(
                        child: Text(
                          'Semua node (20)',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Icon(Icons.keyboard_arrow_down_rounded,
                          color: AppColors.muted),
                    ],
                  ),
                ),
                PillRow(
                  labels: _filters,
                  selected: _filter,
                  onChanged: (i) => setState(() => _filter = i),
                ),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: list.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    mainAxisExtent: 132,
                  ),
                  itemBuilder: (_, i) => _SensorCard(reading: list[i]),
                ),
                const _TempChartCard(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SensorCard extends StatelessWidget {
  const _SensorCard({required this.reading});

  final SensorReading reading;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Row(
            spacing: 8,
            children: [
              IconBox(reading.icon, reading.iconTone, size: 28),
              Expanded(
                child: Text(
                  reading.label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.muted,
                  ),
                ),
              ),
            ],
          ),
          Text.rich(
            TextSpan(
              text: reading.value,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                height: 1,
              ),
              children: [
                TextSpan(
                  text: ' ${reading.unit}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          StatusChip(reading.status, reading.statusTone),
        ],
      ),
    );
  }
}

class _TempChartCard extends StatelessWidget {
  const _TempChartCard();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SectionTitle('Suhu 24 jam terakhir'),
              Flexible(
                child: Text(
                  'Rata-rata semua node',
                  style: TextStyle(fontSize: 12, color: AppColors.muted),
                ),
              ),
            ],
          ),
          Semantics(
            label:
                'Grafik suhu 24 jam terakhir, puncak 36,5 derajat Celsius sekitar pukul 15.00, saat ini 31,4 derajat',
            child: SizedBox(
              height: 124,
              width: double.infinity,
              child: CustomPaint(
                painter: _TempChartPainter(temperatureHistory),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TempChartPainter extends CustomPainter {
  _TempChartPainter(this.values);

  final List<double> values;

  static const _minV = 22.0;
  static const _maxV = 40.0;
  static const _threshold = 38.0;

  @override
  void paint(Canvas canvas, Size size) {
    const left = 4.0, right = 4.0, top = 18.0, bottom = 22.0;
    final w = size.width - left - right;
    final h = size.height - top - bottom;

    double x(int i) => left + w * i / (values.length - 1);
    double y(double v) => top + h * (1 - (v - _minV) / (_maxV - _minV));

    // Garis ambang suhu (putus-putus).
    final ty = y(_threshold);
    final dash = Paint()
      ..color = AppColors.amber
      ..strokeWidth = 1.2;
    for (double dx = left; dx < left + w; dx += 8) {
      canvas.drawLine(
        Offset(dx, ty),
        Offset((dx + 4).clamp(left, left + w), ty),
        dash,
      );
    }
    drawChartText(
      canvas,
      'Ambang 38°C',
      Offset(left, ty - 16),
      color: AppColors.amber,
      bold: true,
      align: TextAlign.left,
    );

    // Area + garis.
    final line = Path()..moveTo(x(0), y(values[0]));
    for (var i = 1; i < values.length; i++) {
      line.lineTo(x(i), y(values[i]));
    }
    final area = Path.from(line)
      ..lineTo(x(values.length - 1), top + h)
      ..lineTo(x(0), top + h)
      ..close();
    canvas.drawPath(
      area,
      Paint()..color = AppColors.primary.withValues(alpha: 0.1),
    );
    canvas.drawPath(
      line,
      Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // Titik terakhir.
    final last = Offset(x(values.length - 1), y(values.last));
    canvas.drawCircle(last, 6.5, Paint()..color = Colors.white);
    canvas.drawCircle(last, 4.5, Paint()..color = AppColors.primary);

    // Label jam.
    const labels = ['09.00', '15.00', '21.00', '03.00', '09.00'];
    final ly = size.height - 16;
    for (var i = 0; i < labels.length; i++) {
      final idx = i * 2;
      final align = i == 0
          ? TextAlign.left
          : (i == labels.length - 1 ? TextAlign.right : TextAlign.center);
      drawChartText(canvas, labels[i], Offset(x(idx), ly), align: align);
    }
  }

  @override
  bool shouldRepaint(covariant _TempChartPainter oldDelegate) =>
      oldDelegate.values != values;
}
