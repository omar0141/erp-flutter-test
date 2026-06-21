/// Static dummy dataset for the Orders console demo.
/// Every row uses plain `Map<String, dynamic>` since that's what
/// `OmDataGridController` expects for row data.
final List<Map<String, dynamic>> dummyOrders = [
  _o(1, 'Cairo Build Supplies', 'Exterior Acrylic Paint 20L', 18400, 'Delivered', 'Medium', 'Sara Hassan', 2026, 4, 2, 'Cairo'),
  _o(2, 'Nile Construction Group', 'Industrial Primer 18L', 42250, 'Processing', 'High', 'Youssef Adel', 2026, 4, 6, 'Giza'),
  _o(3, 'Alex Coatings Trading', 'Anti-Rust Coating 20L', 9100, 'Pending', 'Low', 'Mona Farid', 2026, 4, 9, 'Alexandria'),
  _o(4, 'Delta Hardware Co.', 'Wood Varnish 4L', 3120, 'Shipped', 'Medium', 'Karim Said', 2026, 4, 11, 'Tanta'),
  _o(5, 'Giza Paint Distributors', 'Interior Matte Paint 9L', 7650, 'Delivered', 'Low', 'Sara Hassan', 2026, 4, 14, 'Giza'),
  _o(6, 'Horizon Contractors', 'Waterproofing Membrane', 56200, 'Processing', 'High', 'Youssef Adel', 2026, 4, 16, 'Cairo'),
  _o(7, 'Al Noor Trading Co.', 'Decorative Plaster 25kg', 12880, 'Processing', 'Medium', 'Mona Farid', 2026, 4, 18, 'Mansoura'),
  _o(8, 'Pioneer Industrial Supplies', 'Thermal Insulation Coating', 31500, 'Pending', 'High', 'Karim Said', 2026, 4, 20, 'Suez'),
  _o(9, 'Green Valley Developers', 'Exterior Acrylic Paint 20L', 22760, 'Shipped', 'Medium', 'Sara Hassan', 2026, 4, 22, 'October City'),
  _o(10, 'Smart Home Furnishing', 'Interior Matte Paint 9L', 5400, 'Cancelled', 'Low', 'Youssef Adel', 2026, 4, 24, 'Cairo'),
  _o(11, 'Cairo Build Supplies', 'Anti-Rust Coating 20L', 16300, 'Delivered', 'Medium', 'Mona Farid', 2026, 4, 27, 'Cairo'),
  _o(12, 'Nile Construction Group', 'Waterproofing Membrane', 71400, 'Processing', 'High', 'Karim Said', 2026, 5, 1, 'Giza'),
  _o(13, 'Alex Coatings Trading', 'Wood Varnish 4L', 2980, 'Pending', 'Low', 'Sara Hassan', 2026, 5, 3, 'Alexandria'),
  _o(14, 'Delta Hardware Co.', 'Industrial Primer 18L', 38900, 'Shipped', 'High', 'Youssef Adel', 2026, 5, 5, 'Tanta'),
  _o(15, 'Giza Paint Distributors', 'Decorative Plaster 25kg', 14700, 'Delivered', 'Medium', 'Mona Farid', 2026, 5, 7, 'Giza'),
  _o(16, 'Horizon Contractors', 'Thermal Insulation Coating', 28300, 'Processing', 'Medium', 'Karim Said', 2026, 5, 9, 'Cairo'),
  _o(17, 'Pioneer Industrial Supplies', 'Exterior Acrylic Paint 20L', 19950, 'Pending', 'Low', 'Sara Hassan', 2026, 5, 12, 'Suez'),
  _o(18, 'Green Valley Developers', 'Interior Matte Paint 9L', 6800, 'Delivered', 'Low', 'Youssef Adel', 2026, 5, 14, 'October City'),
  _o(19, 'Al Noor Trading Co.', 'Anti-Rust Coating 20L', 11250, 'Shipped', 'Medium', 'Mona Farid', 2026, 5, 16, 'Mansoura'),
  _o(20, 'Smart Home Furnishing', 'Wood Varnish 4L', 3450, 'Processing', 'Low', 'Karim Said', 2026, 5, 18, 'Cairo'),
  _o(21, 'Cairo Build Supplies', 'Waterproofing Membrane', 84600, 'Pending', 'High', 'Sara Hassan', 2026, 5, 20, 'Cairo'),
  _o(22, 'Nile Construction Group', 'Decorative Plaster 25kg', 13900, 'Delivered', 'Medium', 'Youssef Adel', 2026, 5, 22, 'Giza'),
  _o(23, 'Alex Coatings Trading', 'Industrial Primer 18L', 45100, 'Shipped', 'High', 'Mona Farid', 2026, 5, 24, 'Alexandria'),
  _o(24, 'Delta Hardware Co.', 'Exterior Acrylic Paint 20L', 17200, 'Cancelled', 'Medium', 'Karim Said', 2026, 5, 26, 'Tanta'),
];

Map<String, dynamic> _o(
  int id,
  String customer,
  String product,
  num amount,
  String status,
  String priority,
  String rep,
  int y,
  int m,
  int d,
  String region,
) {
  return {
    'id': id,
    'orderId': 'ORD-${2300 + id}',
    'customer': customer,
    'product': product,
    'amount': amount.toDouble(),
    'status': status,
    'priority': priority,
    'rep': rep,
    'date': DateTime(y, m, d),
    'region': region,
  };
}
