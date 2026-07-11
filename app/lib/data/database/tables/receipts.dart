import 'package:drift/drift.dart';

class Receipts extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get receiptNumber => text()();

  TextColumn get supplier => text()();

  RealColumn get amount => real()();

  DateTimeColumn get date => dateTime()();

  TextColumn get status => text()();

  TextColumn get description =>
      text().withDefault(const Constant(''))();

  TextColumn get photoPath =>
      text().nullable()();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}