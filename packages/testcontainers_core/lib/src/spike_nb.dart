/// Function that is new.
void nbAddedFn() {}

/// Class that is new.
class NbAddedClass {}

/// Function that is public after the change.
void nbWasPrivate() {}

/// Function that gains an optional positional parameter.
void nbOptPos(int a, [int b = 0]) {}

/// Function that gains an optional named parameter.
void nbOptNamed(int a, {int b = 0}) {}

/// Function whose required positional parameter becomes optional.
void nbRelax(int a, [int b = 0]) {}

/// Function whose required named parameter becomes optional.
void nbReqNamed({int a = 0}) {}

/// Function whose parameter type is widened.
void nbWiden(num a) {}

/// Function whose parameter becomes nullable.
void nbNullableParam(int? a) {}

/// Function whose return type is narrowed.
int nbNarrowRet() => 1;

/// Function whose return type is narrowed to a subtype.
String nbNarrowObj() => '';

/// Function whose documentation now says a good deal more than before.
void nbDocOnly() {}

/// Function whose body changes.
int nbBody() => 2 + 3;

/// Function that is declared second.
void nbOrderB() {}

/// Function that is declared first.
void nbOrderA() {}

/// Function that calls a private helper that is renamed.
void nbCallsPrivate() => _nbHelperRenamed();

void _nbHelperRenamed() {}

/// Function whose positional parameter is renamed.
void nbRenamePos(int renamed, [int other = 0]) {}

/// Function whose named parameters are reordered.
void nbReorderNamed({int b = 0, int a = 0}) {}

/// Function whose optional parameter gains a default.
void nbGainDefault([int? a = 1]) {}

/// Enum that gains a value.
enum NbEnum {
  /// First.
  one,

  /// Second.
  two,

  /// Third.
  three
}

/// Abstract class whose method gains a default implementation.
abstract class NbIface {
  /// Method that gains a body.
  void m();
}

/// Class whose bound is loosened.
class NbBound<T extends num> {}

/// Class that gains members.
class NbGrows {
  /// Field that stays.
  int kept = 0;

  /// Private field that is renamed.
  int _hidden = 0;

  /// Getter that gains a setter.
  int get both => _hidden;

  /// Final field that becomes mutable.
  final int becomesMutable = 0;

  /// Final field that becomes late final.
  final int lateFinal = 0;

  /// Getter that becomes a field.
  int get getterToField => 0;

  /// Constructor that becomes const.
  NbGrows();

  /// Factory that becomes generative.
  factory NbGrows.fact() => NbGrows();

  /// Method that moves to a mixin the class applies.
  void moves() {}
}

/// Class that applies no mixin yet.
class NbMixed {}

/// Marker interface.
abstract class NbMarker {}

/// Class that implements an interface later.
class NbImpl {}

/// Class that becomes a mixin class.
class NbMixinClass {}

/// Extension that gains a method.
extension NbExt on int {
  /// Existing.
  int get nbDouble => this * 2;
}

/// Class that gains a const constructor.
class NbConst {
  /// Constructor.
  NbConst();
}

/// Class with a field that is deprecated later.
class NbDeprecate {
  /// Field.
  int old = 0;
}

/// Class that exports a hidden type later.
class NbHidden {}
