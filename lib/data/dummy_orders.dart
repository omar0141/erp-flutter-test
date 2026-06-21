const List<String> _customers = [
  'Cairo Build Supplies',
  'Nile Construction Group',
  'Alex Coatings Trading',
  'Delta Hardware Co.',
  'Giza Paint Distributors',
  'Horizon Contractors',
  'Al Noor Trading Co.',
  'Pioneer Industrial Supplies',
  'Green Valley Developers',
  'Smart Home Furnishing',
];

const List<String> _products = [
  'Exterior Acrylic Paint 20L',
  'Industrial Primer 18L',
  'Anti-Rust Coating 20L',
  'Wood Varnish 4L',
  'Interior Matte Paint 9L',
  'Waterproofing Membrane',
  'Decorative Plaster 25kg',
  'Thermal Insulation Coating',
];

const List<String> _reps = ['Sara Hassan', 'Youssef Adel', 'Mona Farid', 'Karim Said'];

const List<String> _regions = ['Cairo', 'Giza', 'Alexandria', 'Tanta', 'Mansoura', 'Suez', 'October City'];

const List<String> _statuses = ['Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled'];

const List<String> _priorities = ['High', 'Medium', 'Low'];

/// Deterministically generated dummy dataset — no `Random`, so the data is
/// stable across reloads, but varied enough to make pagination, grouping,
/// quick filters and the aggregation row meaningful.
final List<Map<String, dynamic>> dummyOrders = List.generate(48, (i) {
  final customer = _customers[i % _customers.length];
  final product = _products[(i * 3 + 1) % _products.length];
  final rep = _reps[i % _reps.length];
  final region = _regions[(i * 2 + 1) % _regions.length];
  final status = _statuses[(i * 5 + 2) % _statuses.length];
  final priority = _priorities[(i + 1) % _priorities.length];
  final amount = (2800 + ((i * 1733) % 78000)).toDouble();
  final date = DateTime(2026, 3, 15).add(Duration(days: i));

  return {
    'id': i + 1,
    'orderId': 'ORD-${2300 + i + 1}',
    'customer': customer,
    'product': product,
    'amount': amount,
    'status': status,
    'priority': priority,
    'rep': rep,
    'date': date,
    'region': region,
  };
});
