import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets.dart';

/// 3. Manajemen Node (dibuka dari Menu cepat di Dashboard)
class NodeScreen extends StatefulWidget {
  const NodeScreen({super.key});

  @override
  State<NodeScreen> createState() => _NodeScreenState();
}

class _NodeScreenState extends State<NodeScreen> {
  static const _filters = ['Semua 20', 'Aktif 18', 'Offline 2'];
  int _filter = 0;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final list = nodes.where((n) {
      final okFilter = switch (_filter) {
        1 => !n.isOffline,
        2 => n.isOffline,
        _ => true,
      };
      final q = _query.trim().toLowerCase();
      final okQuery = q.isEmpty ||
          n.id.toLowerCase().contains(q) ||
          n.location.toLowerCase().contains(q);
      return okFilter && okQuery;
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              title: 'Manajemen Node',
              titleSize: 22,
              leading: SquareIconButton(
                icon: Icons.chevron_left_rounded,
                tooltip: 'Kembali',
                onPressed: () => Navigator.of(context).maybePop(),
              ),
              trailing: SquareIconButton(
                icon: Icons.add_rounded,
                tooltip: 'Tambah node baru',
                filled: true,
                onPressed: () {},
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                child: Column(
                  spacing: 14,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        spacing: 10,
                        children: [
                          const Icon(Icons.search_rounded,
                              size: 20, color: AppColors.muted),
                          Expanded(
                            child: TextField(
                              onChanged: (v) => setState(() => _query = v),
                              style: const TextStyle(fontSize: 14),
                              decoration: const InputDecoration(
                                hintText: 'Cari nama atau lokasi node',
                                border: InputBorder.none,
                                isDense: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    PillRow(
                      labels: _filters,
                      selected: _filter,
                      onChanged: (i) => setState(() => _filter = i),
                    ),
                    if (list.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 32),
                        child: Center(
                          child: Text(
                            'Node tidak ditemukan',
                            style: TextStyle(color: AppColors.muted),
                          ),
                        ),
                      ),
                    for (final n in list) _NodeCard(node: n),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NodeCard extends StatelessWidget {
  const _NodeCard({required this.node});

  final NodeInfo node;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      onTap: () {},
      child: Column(
        spacing: 10,
        children: [
          Row(
            spacing: 12,
            children: [
              IconBox(Icons.memory, node.iconTone),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      node.id,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      node.location,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              StatusChip(node.statusLabel, node.statusTone),
            ],
          ),
          Wrap(
            spacing: 16,
            runSpacing: 4,
            children: [
              _Meta(
                icon: Icons.battery_5_bar_rounded,
                text: 'Baterai ${node.battery}%',
                warn: node.lowBattery,
              ),
              _Meta(icon: Icons.signal_cellular_alt_rounded, text: node.signal),
              _Meta(icon: Icons.schedule_rounded, text: node.lastSeen),
            ],
          ),
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.text, this.warn = false});

  final IconData icon;
  final String text;
  final bool warn;

  @override
  Widget build(BuildContext context) {
    final color = warn ? AppColors.amber : AppColors.muted;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 5,
      children: [
        Icon(icon, size: 16, color: color),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: color,
            fontWeight: warn ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
