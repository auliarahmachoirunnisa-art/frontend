import 'package:flutter/material.dart';

import 'widgets.dart';

// Data contoh. Nanti ganti dengan data dari API / Firebase / MQTT.

class SensorReading {
  const SensorReading({
    required this.category,
    required this.label,
    required this.value,
    required this.unit,
    required this.icon,
    required this.iconTone,
    required this.status,
    required this.statusTone,
  });

  final String category;
  final String label;
  final String value;
  final String unit;
  final IconData icon;
  final Tone iconTone;
  final String status;
  final Tone statusTone;
}

const sensorReadings = [
  SensorReading(
    category: 'Suhu',
    label: 'Suhu udara',
    value: '31,4',
    unit: '°C',
    icon: Icons.thermostat,
    iconTone: Tone.green,
    status: 'Normal',
    statusTone: Tone.green,
  ),
  SensorReading(
    category: 'Kelembapan',
    label: 'Kelembapan udara',
    value: '62',
    unit: '%',
    icon: Icons.water_drop_outlined,
    iconTone: Tone.blue,
    status: 'Normal',
    statusTone: Tone.green,
  ),
  SensorReading(
    category: 'Kelembapan',
    label: 'Kelembapan tanah',
    value: '28',
    unit: '%',
    icon: Icons.grass,
    iconTone: Tone.amber,
    status: 'Rendah',
    statusTone: Tone.amber,
  ),
  SensorReading(
    category: 'Asap',
    label: 'Kadar asap',
    value: '112',
    unit: 'µg/m³',
    icon: Icons.cloud_outlined,
    iconTone: Tone.red,
    status: 'Bahaya · NODE-07',
    statusTone: Tone.red,
  ),
  SensorReading(
    category: 'Angin',
    label: 'Kecepatan angin',
    value: '14',
    unit: 'km/j',
    icon: Icons.air,
    iconTone: Tone.green,
    status: 'Normal',
    statusTone: Tone.green,
  ),
  SensorReading(
    category: 'Hujan',
    label: 'Curah hujan',
    value: '0',
    unit: 'mm',
    icon: Icons.umbrella_outlined,
    iconTone: Tone.blue,
    status: 'Tidak hujan',
    statusTone: Tone.neutral,
  ),
];

/// Suhu rata-rata 24 jam terakhir (tiap 3 jam, mulai pukul 09.00).
const temperatureHistory = <double>[30, 34, 36.5, 33, 28, 26, 25, 27, 31.4];

class NodeInfo {
  const NodeInfo({
    required this.id,
    required this.location,
    required this.battery,
    required this.signal,
    required this.lastSeen,
    required this.statusLabel,
    required this.statusTone,
    required this.iconTone,
    this.isOffline = false,
  });

  final String id;
  final String location;
  final int battery;
  final String signal;
  final String lastSeen;
  final String statusLabel;
  final Tone statusTone;
  final Tone iconTone;
  final bool isOffline;

  bool get lowBattery => battery <= 20;
}

const nodes = [
  NodeInfo(
    id: 'NODE-01',
    location: 'Blok A · Hutan Lindung',
    battery: 86,
    signal: 'Sinyal kuat',
    lastSeen: '09:40',
    statusLabel: 'Aktif',
    statusTone: Tone.green,
    iconTone: Tone.green,
  ),
  NodeInfo(
    id: 'NODE-03',
    location: 'Blok A · Hutan Lindung',
    battery: 72,
    signal: 'Sinyal kuat',
    lastSeen: '09:39',
    statusLabel: 'Aktif',
    statusTone: Tone.green,
    iconTone: Tone.green,
  ),
  NodeInfo(
    id: 'NODE-07',
    location: 'Blok C · Hutan Produksi',
    battery: 64,
    signal: 'Sinyal sedang',
    lastSeen: '09:40',
    statusLabel: '1 peringatan',
    statusTone: Tone.red,
    iconTone: Tone.red,
  ),
  NodeInfo(
    id: 'NODE-12',
    location: 'Blok E · Hutan Produksi',
    battery: 14,
    signal: 'Sinyal kuat',
    lastSeen: '09:38',
    statusLabel: 'Baterai rendah',
    statusTone: Tone.amber,
    iconTone: Tone.amber,
  ),
  NodeInfo(
    id: 'NODE-14',
    location: 'Blok F · Hutan Lindung',
    battery: 41,
    signal: 'Sinyal putus',
    lastSeen: '07:21',
    statusLabel: 'Offline',
    statusTone: Tone.red,
    iconTone: Tone.neutral,
    isOffline: true,
  ),
];

class CameraInfo {
  const CameraInfo({
    required this.id,
    required this.location,
    required this.online,
    required this.sceneVariant,
  });

  final String id;
  final String location;
  final bool online;
  final int sceneVariant;
}

const cameras = [
  CameraInfo(id: 'KAM-01', location: 'Blok A · Hutan Lindung', online: true, sceneVariant: 1),
  CameraInfo(id: 'KAM-02', location: 'Blok B · Hutan Lindung', online: true, sceneVariant: 2),
  CameraInfo(id: 'KAM-04', location: 'Blok D · Hutan Produksi', online: true, sceneVariant: 3),
  CameraInfo(id: 'KAM-05', location: 'Blok F · Hutan Lindung', online: false, sceneVariant: 4),
];

enum AlertKind { alert, system }

class AlertInfo {
  const AlertInfo({
    required this.day,
    required this.kind,
    required this.label,
    required this.tone,
    required this.icon,
    required this.time,
    required this.title,
    required this.subtitle,
    this.detail,
    this.unread = false,
    this.hasActions = false,
  });

  final String day;
  final AlertKind kind;
  final String label;
  final Tone tone;
  final IconData icon;
  final String time;
  final String title;
  final String subtitle;
  final String? detail;
  final bool unread;
  final bool hasActions;

  AlertInfo markRead() => AlertInfo(
        day: day,
        kind: kind,
        label: label,
        tone: tone,
        icon: icon,
        time: time,
        title: title,
        subtitle: subtitle,
        detail: detail,
        unread: false,
        hasActions: hasActions,
      );
}

const alertItems = [
  AlertInfo(
    day: 'Hari ini',
    kind: AlertKind.alert,
    label: 'Bahaya',
    tone: Tone.red,
    icon: Icons.local_fire_department_outlined,
    time: '09:12',
    title: 'Asap terdeteksi tinggi',
    subtitle: 'NODE-07 · Blok C · Hutan Produksi',
    detail:
        'Kadar asap 112 µg/m³ di NODE-07, Blok C. Kamera KAM-03 menangkap kepulan asap.',
    unread: true,
    hasActions: true,
  ),
  AlertInfo(
    day: 'Hari ini',
    kind: AlertKind.alert,
    label: 'Waspada',
    tone: Tone.amber,
    icon: Icons.thermostat,
    time: '08:47',
    title: 'Suhu melewati ambang 38°C',
    subtitle: 'NODE-03 · Blok A · Hutan Lindung',
    unread: true,
  ),
  AlertInfo(
    day: 'Hari ini',
    kind: AlertKind.alert,
    label: 'Waspada',
    tone: Tone.amber,
    icon: Icons.grass,
    time: '08:15',
    title: 'Kelembapan tanah rendah (28%)',
    subtitle: 'NODE-05 · Blok B · Hutan Lindung',
    unread: true,
  ),
  AlertInfo(
    day: 'Hari ini',
    kind: AlertKind.system,
    label: 'Sistem',
    tone: Tone.blue,
    icon: Icons.battery_alert_outlined,
    time: '07:50',
    title: 'Baterai NODE-12 tinggal 14%',
    subtitle: 'Blok E · Hutan Produksi',
  ),
  AlertInfo(
    day: 'Kemarin',
    kind: AlertKind.alert,
    label: 'Selesai',
    tone: Tone.green,
    icon: Icons.check_circle_outline,
    time: '25 Nov · 16:30',
    title: 'Suhu tinggi NODE-09 sudah ditangani',
    subtitle: 'Blok D · Hutan Produksi',
  ),
];

class IncidentInfo {
  const IncidentInfo({
    required this.date,
    required this.title,
    required this.location,
    required this.statusLabel,
    required this.statusTone,
  });

  final String date;
  final String title;
  final String location;
  final String statusLabel;
  final Tone statusTone;
}

const incidents = [
  IncidentInfo(
    date: '26 Nov 2026 · 09:12',
    title: 'Asap terdeteksi tinggi',
    location: 'NODE-07 · KAM-03 · Blok C',
    statusLabel: 'Dalam proses',
    statusTone: Tone.amber,
  ),
  IncidentInfo(
    date: '25 Nov 2026 · 14:05',
    title: 'Suhu tinggi berkepanjangan',
    location: 'NODE-09 · Blok D',
    statusLabel: 'Ditangani',
    statusTone: Tone.green,
  ),
  IncidentInfo(
    date: '22 Nov 2026 · 11:20',
    title: 'Titik api kecil terdeteksi kamera',
    location: 'KAM-02 · Blok B',
    statusLabel: 'Ditangani',
    statusTone: Tone.green,
  ),
];

/// Jumlah kejadian per minggu pada November 2026.
const weeklyIncidentLabels = ['1–7', '8–14', '15–21', '22–26'];
const weeklyIncidentCounts = <int>[3, 5, 4, 2];

class UserInfo {
  const UserInfo({
    required this.initials,
    required this.name,
    required this.sub,
    required this.role,
    required this.tone,
  });

  final String initials;
  final String name;
  final String sub;
  final String role;
  final Tone tone;
}

const users = [
  UserInfo(initials: 'BS', name: 'Budi Santoso', sub: 'Anda', role: 'Administrator', tone: Tone.green),
  UserInfo(initials: 'SW', name: 'Sari Wulandari', sub: 'Wilayah 1', role: 'Petugas lapangan', tone: Tone.blue),
  UserInfo(initials: 'AP', name: 'Agus Pratama', sub: 'Wilayah 2', role: 'Pengamat', tone: Tone.neutral),
];
