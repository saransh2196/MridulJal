/// Postgres `decimal` columns can arrive over JSON as either a number or a
/// numeric string depending on the driver/serializer path. Parse defensively.
num parseNum(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.parse(value);
  throw FormatException('Expected a number, got: $value');
}
