import 'package:test/test.dart';

import 'zz_spike_helper.dart';

void main() {
  group('spike', () {
    test('direct failure', () {
      expect(1, equals(2));
    });

    test('failure in a helper', () {
      expectTwo(1);
    });

    test('thrown error', () {
      throw StateError('boom');
    });

    test('async failure', () async {
      await Future<void>.delayed(const Duration(milliseconds: 1));
      expect(1, equals(2));
    });
  });
}
