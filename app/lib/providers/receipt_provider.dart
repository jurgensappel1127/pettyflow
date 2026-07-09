import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/receipt_repository.dart';

final receiptRepositoryProvider = Provider<ReceiptRepository>((ref) {
  return ReceiptRepository();
});