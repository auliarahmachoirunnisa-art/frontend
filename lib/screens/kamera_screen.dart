import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets.dart';

/// 4. Monitoring Kamera
class KameraScreen extends StatelessWidget {
  const KameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ScreenHeader(
          title: 'Monitoring Kamera',
          subtitle: '6 dari 8 kamera online',
          trailing: SquareIconButton(
            icon: Icons.grid_view_rounded,
            tooltip: 'Pilih tampilan kamera',
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              spacing: 14,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _MainFeed(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SectionTitle('Kamera lainnya'),
                        Text(
                          'Ketuk untuk memantau',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: cameras.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        mainAxisExtent: 142,
                      ),
                      itemBuilder: (_, i) => _CameraTile(camera: cameras[i]),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _MainFeed extends StatelessWidget {
  const _MainFeed();

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: AspectRatio(
            aspectRatio: 350 / 197,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Semantics(
                  label:
                      'Tampilan kamera KAM-03 di Blok C, terlihat kepulan asap di punggung bukit',
                  child: CustomPaint(
                    painter: ForestScenePainter(variant: 0, smoke: true),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.red,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 6,
                      children: [
                        CircleAvatar(radius: 3.5, backgroundColor: Colors.white),
                        Text(
                          'LIVE',
                          style: TextStyle(
                            fontSize: 11,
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
                  child: _DarkPill(
                    child: const Text(
                      '26 Nov 2026 · 09.41',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 12,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'KAM-03',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Blok C · Hutan Produksi',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const StatusChip('Terdeteksi asap', Tone.amber),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Row(
          spacing: 8,
          children: [
            const Expanded(
              child: _ActionButton(
                icon: Icons.photo_camera_outlined,
                label: 'Ambil foto',
              ),
            ),
            const Expanded(
              child: _ActionButton(
                icon: Icons.fiber_manual_record_outlined,
                label: 'Rekam',
              ),
            ),
            const Expanded(
              child: _ActionButton(
                icon: Icons.fullscreen_rounded,
                label: 'Layar penuh',
                primary: true,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _DarkPill extends StatelessWidget {
  const _DarkPill({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(999),
      ),
      child: child,
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    this.primary = false,
  });

  final IconData icon;
  final String label;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final fg = primary ? Colors.white : AppColors.text;
    return Material(
      color: primary ? AppColors.primary : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: primary ? AppColors.primary : AppColors.border,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {},
        child: SizedBox(
          height: 44,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 5,
            children: [
              Icon(icon, size: 18, color: fg),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: fg,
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

class _CameraTile extends StatelessWidget {
  const _CameraTile({required this.camera});

  final CameraInfo camera;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(
              aspectRatio: 169 / 100,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (camera.online)
                    Semantics(
                      label: 'Tampilan kamera ${camera.id}, hutan tenang',
                      child: CustomPaint(
                        painter: ForestScenePainter(
                          variant: camera.sceneVariant,
                        ),
                      ),
                    )
                  else
                    Container(
                      color: const Color(0xFF2A3430),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 6,
                        children: [
                          Icon(Icons.videocam_off_outlined,
                              color: Color(0xFFD6DED9), size: 26),
                          Text(
                            'Tidak ada sinyal',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFD6DED9),
                            ),
                          ),
                        ],
                      ),
                    ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: camera.online
                        ? _DarkPill(
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              spacing: 5,
                              children: [
                                CircleAvatar(
                                  radius: 3.5,
                                  backgroundColor: Color(0xFF8FE0B0),
                                ),
                                Text(
                                  'Online',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const StatusChip('Offline', Tone.red),
                  ),
                ],
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                camera.id,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
              ),
              Text(
                camera.location,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, color: AppColors.muted),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Ilustrasi pemandangan hutan sebagai pengganti video.
/// Ganti widget ini dengan pemutar video/stream (mis. paket `video_player`
/// atau `flutter_vlc_player`) saat sudah terhubung ke kamera sungguhan.
class ForestScenePainter extends CustomPainter {
  ForestScenePainter({required this.variant, this.smoke = false});

  final int variant;
  final bool smoke;

  // Tinggi punggung bukit per varian (pecahan dari tinggi kanvas).
  static const _ridges = <List<double>>[
    [0.61, 0.48, 0.57, 0.41, 0.56, 0.43, 0.58],
    [0.60, 0.45, 0.58, 0.38, 0.55, 0.42, 0.55],
    [0.52, 0.36, 0.50, 0.30, 0.46, 0.34, 0.52],
    [0.58, 0.40, 0.56, 0.34, 0.50, 0.40, 0.50],
    [0.56, 0.42, 0.54, 0.36, 0.48, 0.38, 0.54],
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFF1B2A22));

    final ridge = _ridges[variant % _ridges.length];
    final far = Path()..moveTo(0, h * ridge.first);
    for (var i = 1; i < ridge.length; i++) {
      far.lineTo(w * i / (ridge.length - 1), h * ridge[i]);
    }
    far
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(far, Paint()..color = const Color(0xFF26382E));

    final near = Path()
      ..moveTo(0, h * 0.76)
      ..lineTo(w * 0.17, h * 0.63)
      ..lineTo(w * 0.34, h * 0.74)
      ..lineTo(w * 0.54, h * 0.60)
      ..lineTo(w * 0.74, h * 0.72)
      ..lineTo(w, h * 0.63)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(near, Paint()..color = const Color(0xFF2F4A3B));

    canvas.drawRect(
      Rect.fromLTWH(0, h * 0.87, w, h * 0.13),
      Paint()..color = const Color(0xFF385742),
    );

    // Pohon.
    final tree = Paint()..color = const Color(0xFF1E3326);
    const xs = [0.08, 0.20, 0.38, 0.62, 0.80, 0.92];
    const hs = [0.20, 0.16, 0.24, 0.19, 0.26, 0.15];
    final base = h * 0.87;
    for (var i = 0; i < xs.length; i++) {
      final cx = w * xs[(i + variant) % xs.length];
      final th = h * hs[i];
      final tw = w * 0.07;
      canvas.drawPath(
        Path()
          ..moveTo(cx - tw, base)
          ..lineTo(cx, base - th)
          ..lineTo(cx + tw, base)
          ..close(),
        tree,
      );
    }

    // Kepulan asap.
    if (smoke) {
      final p = Paint()..color = const Color(0xFFD9D9D2);
      void puff(double fx, double fy, double fr, double a) {
        p.color = const Color(0xFFD9D9D2).withValues(alpha: a);
        canvas.drawCircle(Offset(w * fx, h * fy), w * fr, p);
      }

      puff(0.586, 0.487, 0.034, 0.35);
      puff(0.611, 0.406, 0.046, 0.30);
      puff(0.649, 0.315, 0.057, 0.25);
    }
  }

  @override
  bool shouldRepaint(covariant ForestScenePainter old) =>
      old.variant != variant || old.smoke != smoke;
}
