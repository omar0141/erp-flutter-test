import 'package:flutter/material.dart';
import 'app_colors.dart';

/// A single badge style: foreground color, tinted background and label.
class StatusStyle {
  final Color color;
  final Color bg;
  final String label;
  const StatusStyle({required this.color, required this.bg, required this.label});
}

const Map<String, StatusStyle> orderStatusStyles = {
  'Pending': StatusStyle(color: AppColors.neutral, bg: AppColors.neutralBg, label: 'Pending'),
  'Processing': StatusStyle(color: AppColors.info, bg: AppColors.infoBg, label: 'Processing'),
  'Shipped': StatusStyle(color: AppColors.warning, bg: AppColors.warningBg, label: 'Shipped'),
  'Delivered': StatusStyle(color: AppColors.success, bg: AppColors.successBg, label: 'Delivered'),
  'Cancelled': StatusStyle(color: AppColors.danger, bg: AppColors.dangerBg, label: 'Cancelled'),
};

const Map<String, StatusStyle> orderPriorityStyles = {
  'High': StatusStyle(color: AppColors.danger, bg: AppColors.dangerBg, label: 'High'),
  'Medium': StatusStyle(color: AppColors.warning, bg: AppColors.warningBg, label: 'Medium'),
  'Low': StatusStyle(color: AppColors.success, bg: AppColors.successBg, label: 'Low'),
};

StatusStyle statusStyleFor(String? status) =>
    orderStatusStyles[status] ?? orderStatusStyles['Pending']!;

StatusStyle priorityStyleFor(String? priority) =>
    orderPriorityStyles[priority] ?? orderPriorityStyles['Medium']!;
