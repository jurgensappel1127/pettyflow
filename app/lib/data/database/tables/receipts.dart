import 'package:drift/drift.dart';

abstract final class ReceiptCategories {
  static const fuel = 'Fuel';
  static const accommodation = 'Accommodation';
  static const meals = 'Meals';
  static const toolsAndEquipment = 'Tools & Equipment';
  static const materials = 'Materials';
  static const transport = 'Transport';
  static const officeSupplies = 'Office Supplies';
  static const other = 'Other';

  static const values = <String>[
    fuel,
    accommodation,
    meals,
    toolsAndEquipment,
    materials,
    transport,
    officeSupplies,
    other,
  ];
}

class Receipts extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get receiptNumber => text()();

  TextColumn get supplier => text()();

  RealColumn get amount => real()();

  DateTimeColumn get date => dateTime()();

  TextColumn get status => text()();

  TextColumn get category =>
      text().withDefault(const Constant(ReceiptCategories.other))();

  TextColumn get description => text().withDefault(const Constant(''))();

  TextColumn get photoPath => text().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
