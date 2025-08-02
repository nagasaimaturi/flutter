import 'dart:math';

class UuidGenerator {
  static final Random _random = Random();

  static String generate() {
    return '${_generateHex(8)}-${_generateHex(4)}-${_generateHex(4)}-${_generateHex(4)}-${_generateHex(12)}';
  }

  static String _generateHex(int length) {
    const chars = '0123456789abcdef';
    return List.generate(length, (index) => chars[_random.nextInt(chars.length)]).join();
  }
}