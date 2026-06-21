import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class OrderFormResult {
  final String customer;
  final String product;
  final double amount;
  final String priority;
  final String status;
  final String rep;
  final String region;
  final DateTime date;

  OrderFormResult({
    required this.customer,
    required this.product,
    required this.amount,
    required this.priority,
    required this.status,
    required this.rep,
    required this.region,
    required this.date,
  });
}

class OrderForm extends StatefulWidget {
  final List<String> reps;
  final ValueChanged<OrderFormResult> onSubmit;
  final VoidCallback? onCancel;
  const OrderForm({super.key, required this.reps, required this.onSubmit, this.onCancel});

  @override
  State<OrderForm> createState() => _OrderFormState();
}

class _OrderFormState extends State<OrderForm> {
  final _formKey = GlobalKey<FormState>();
  final _customerCtrl = TextEditingController();
  final _productCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  final _regionCtrl = TextEditingController();

  String _priority = 'Medium';
  String _status = 'Pending';
  String? _rep;
  DateTime _date = DateTime.now();

  @override
  void initState() {
    super.initState();
    _rep = widget.reps.isNotEmpty ? widget.reps.first : null;
  }

  @override
  void dispose() {
    _customerCtrl.dispose();
    _productCtrl.dispose();
    _amountCtrl.dispose();
    _regionCtrl.dispose();
    super.dispose();
  }

  InputDecoration _dec(String label) => InputDecoration(
        labelText: label,
        isDense: true,
        labelStyle: const TextStyle(fontSize: 13, color: AppColors.ink2),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: AppColors.border2)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: AppColors.border2)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: AppColors.ink, width: 1.4)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: AppColors.danger)),
      );

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    widget.onSubmit(OrderFormResult(
      customer: _customerCtrl.text.trim(),
      product: _productCtrl.text.trim(),
      amount: double.parse(_amountCtrl.text.trim()),
      priority: _priority,
      status: _status,
      rep: _rep ?? '',
      region: _regionCtrl.text.trim().isEmpty ? 'Cairo' : _regionCtrl.text.trim(),
      date: _date,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            controller: _customerCtrl,
            decoration: _dec('Customer'),
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _productCtrl,
            decoration: _dec('Product'),
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFormField(
                  controller: _amountCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: _dec('Amount (EGP)'),
                  validator: (v) {
                    final n = double.tryParse((v ?? '').trim());
                    if (n == null || n <= 0) return 'Enter a valid amount';
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(controller: _regionCtrl, decoration: _dec('Region')),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _priority,
                  decoration: _dec('Priority'),
                  items: const ['High', 'Medium', 'Low']
                      .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                      .toList(),
                  onChanged: (v) => setState(() => _priority = v ?? _priority),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _status,
                  decoration: _dec('Status'),
                  items: const ['Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled']
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (v) => setState(() => _status = v ?? _status),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _rep,
                  decoration: _dec('Sales rep'),
                  items: widget.reps.map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
                  onChanged: (v) => setState(() => _rep = v),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: InkWell(
                  onTap: _pickDate,
                  child: InputDecorator(
                    decoration: _dec('Order date'),
                    child: Text(
                      '${_date.day.toString().padLeft(2, '0')}/${_date.month.toString().padLeft(2, '0')}/${_date.year}',
                      style: const TextStyle(fontSize: 14, color: AppColors.ink),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (widget.onCancel != null) ...[
                OutlinedButton(onPressed: widget.onCancel, child: const Text('Cancel')),
                const SizedBox(width: 8),
              ],
              ElevatedButton(onPressed: _submit, child: const Text('Create order')),
            ],
          ),
        ],
      ),
    );
  }
}

/// Desktop presentation: a centered modal dialog.
class OrderFormDialog extends StatelessWidget {
  final List<String> reps;
  final ValueChanged<OrderFormResult> onSubmit;
  const OrderFormDialog({super.key, required this.reps, required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(20, 14, 12, 14),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
              child: Row(
                children: [
                  const Expanded(
                    child: Text('New order', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                  ),
                  IconButton(icon: const Icon(Icons.close, size: 18), onPressed: () => Navigator.pop(context)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: OrderForm(
                reps: reps,
                onCancel: () => Navigator.pop(context),
                onSubmit: (result) {
                  Navigator.pop(context);
                  onSubmit(result);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Mobile presentation: a full-screen page instead of a cramped dialog.
class OrderFormPage extends StatelessWidget {
  final List<String> reps;
  final ValueChanged<OrderFormResult> onSubmit;
  const OrderFormPage({super.key, required this.reps, required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.ink,
        elevation: 0,
        title: const Text('New order', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: OrderForm(
          reps: reps,
          onSubmit: (result) {
            Navigator.pop(context);
            onSubmit(result);
          },
        ),
      ),
    );
  }
}
