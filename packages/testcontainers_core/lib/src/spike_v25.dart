/// Verification fixture.
library;

/// A parent.
class F25Parent {}

/// A service.
class F25Svc {
  /// Renames a named parameter.
  void renameNamed({required int beta}) {}
  /// Adds a required named parameter.
  void addNamed({required int a, required int c}) {}
  /// Renames a method.
  void newM() {}
  /// Removes a positional.
  void rmPos(int a) {}
  /// Adds an optional named.
  void addOpt(int a, {int? b}) {}
  /// Adds a required positional.
  void addReqPos(int a, int b) {}
  /// Nullable param.
  void nullP(int a) {}
  /// Nullable return.
  int? retN() => 0;
  /// Default.
  void def({int a = 2}) {}
  /// Getter to method.
  int gm() => 0;
  /// Static.
  static void st() {}
  /// Deprecated.
  @Deprecated('use other')
  void dep() {}
  /// A much longer description.
  void docOnly() {}
}

/// A mixin.
mixin F25On on F25Parent {}

/// A mixin off.
mixin F25Off {}

/// A class.
abstract class F25Abs {}

/// A final class.
final class F25Mod {}

/// A sealed class.
sealed class F25Sealed {}

/// An enum.
enum F25Enum { a, b }

/// An enum removed.
enum F25EnumRm { a }

/// A const class.
class F25Const {
  /// Creates.
  F25Const();
}

/// A field class.
class F25Field {
  /// A.
  int a = 0;
  /// B.
  final int b = 0;
}

/// An abstract class.
abstract class F25AbsM {
  /// One.
  void one();
  /// Two.
  void two();
}

/// A generic.
class F25Gen<T extends num> {}

/// A generic relaxed.
class F25GenR<T> {}

/// A typedef.
typedef F25Def = int Function(String);

/// A top-level function.
num f25Top(int a) => 0;

/// A top-level const.
const int f25Const = 2;

/// Extends.
class F25Sub {}

/// Implements.
class F25Impl {}
