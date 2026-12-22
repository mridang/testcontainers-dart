/// Verification fixture.
library;

/// A parent.
class F25Parent {}

/// A service.
class F25Svc {
  /// Renames a named parameter.
  void renameNamed({required int alpha}) {}
  /// Adds a required named parameter.
  void addNamed({required int a}) {}
  /// Renames a method.
  void oldM() {}
  /// Removes a positional.
  void rmPos(int a, int b) {}
  /// Adds an optional named.
  void addOpt(int a) {}
  /// Adds a required positional.
  void addReqPos(int a) {}
  /// Nullable param.
  void nullP(int? a) {}
  /// Nullable return.
  int retN() => 0;
  /// Default.
  void def({int a = 1}) {}
  /// Getter to method.
  int get gm => 0;
  /// Static.
  void st() {}
  /// Deprecated.
  void dep() {}
  /// Original.
  void docOnly() {}
}

/// A mixin.
mixin F25On {}

/// A mixin off.
mixin F25Off on F25Parent {}

/// A class.
class F25Abs {}

/// A final class.
class F25Mod {}

/// A sealed class.
class F25Sealed {}

/// An enum.
enum F25Enum { a }

/// An enum removed.
enum F25EnumRm { a, b }

/// A const class.
class F25Const {
  /// Creates.
  const F25Const();
}

/// A field class.
class F25Field {
  /// A.
  final int a = 0;
  /// B.
  int b = 0;
}

/// An abstract class.
abstract class F25AbsM {
  /// One.
  void one();
}

/// A generic.
class F25Gen<T> {}

/// A generic relaxed.
class F25GenR<T extends num> {}

/// A typedef.
typedef F25Def = int Function(int);

/// A top-level function.
int f25Top(int a) => 0;

/// A top-level const.
const int f25Const = 1;

/// Extends.
class F25Sub extends F25Parent {}

/// Implements.
class F25Impl implements F25Parent {}
