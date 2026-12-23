import 'package:flutter/material.dart';

class StatCardModel {
  final String title;
  final String value;
  final String? subtitle;
  final IconData icon;
  final Color color;
  final String? badgeText;
  final bool isPositive;

  const StatCardModel({
    required this.title,
    required this.value,
    this.subtitle,
    required this.icon,
    required this.color,
    this.badgeText,
    this.isPositive = true,
  });
}

class ScheduleItemModel {
  final String time;
  final String subject;
  final String detail; // e.g. "کلاس ۲۰۱" or "دبیر: استاد تقوی"
  final String room;
  final bool isNow;

  const ScheduleItemModel({
    required this.time,
    required this.subject,
    required this.detail,
    required this.room,
    this.isNow = false,
  });
}

class TaskAssignmentModel {
  final String id;
  final String title;
  final String subject;
  final String deadline;
  final int submittedCount;
  final int totalCount;
  final String? status; // e.g. "در انتظار تحویل" or "بررسی شده"

  const TaskAssignmentModel({
    required this.id,
    required this.title,
    required this.subject,
    required this.deadline,
    required this.submittedCount,
    required this.totalCount,
    this.status,
  });
}

class NoticeItemModel {
  final String id;
  final String title;
  final String category;
  final String date;
  final String priority; // "زیاد", "متوسط", "کم"
  final Color color;

  const NoticeItemModel({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.priority,
    required this.color,
  });
}

class PendingActionModel {
  final String title;
  final String subtitle;
  final String actionLabel;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const PendingActionModel({
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.icon,
    required this.color,
    this.onTap,
  });
}
