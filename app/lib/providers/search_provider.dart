import 'package:flutter_riverpod/flutter_riverpod.dart';

final receiptSearchProvider = StateProvider<String>((ref) => '');

final receiptCategoryFilterProvider = StateProvider<String?>((ref) => null);
