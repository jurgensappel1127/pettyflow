import '../models/receipt.dart';

class ReceiptRepository {
  List<Receipt> getReceipts() {
    return [
      Receipt(
        id: "1",
        receiptNumber: "RC0001",
        supplier: "Builders Warehouse",
        amount: 2450,
        vat: 319.57,
        date: DateTime(2026, 7, 6),
        category: "Fuel",
        status: "Approved",
        uploadedBy: "Appel",
      ),
      Receipt(
        id: "2",
        receiptNumber: "RC0002",
        supplier: "Makro",
        amount: 980,
        vat: 127.83,
        date: DateTime(2026, 7, 5),
        category: "Tools",
        status: "Pending",
        uploadedBy: "Andre",
      ),
      Receipt(
        id: "3",
        receiptNumber: "RC0003",
        supplier: "Takealot",
        amount: 620,
        vat: 80.87,
        date: DateTime(2026, 7, 4),
        category: "Office",
        status: "Approved",
        uploadedBy: "Appel",
      ),
    ];
  }
}