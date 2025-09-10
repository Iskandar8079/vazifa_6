import 'package:flutter_test/flutter_test.dart';
import 'package:vazifa/utils.dart';

void main() {
  test('AddNumbers ikkita sonni togri qoshishi kerak', () {
    expect(addNumbers(2, 3), 5);
    expect(addNumbers(-1, 1), 0);
    expect(addNumbers(0, 0), 0);
  });
}
