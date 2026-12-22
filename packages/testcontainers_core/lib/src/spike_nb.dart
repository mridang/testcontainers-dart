/// Function that is public after the change.
void _nbWasPrivate() {}

/// Function that gains an optional positional parameter.
void nbOptPos(int a) {}

/// Function that gains an optional named parameter.
void nbOptNamed(int a) {}

/// Function whose required positional parameter becomes optional.
void nbRelax(int a, int b) {}

/// Function whose required named parameter becomes optional.
void nbReqNamed({required int a}) {}

/// Function whose parameter type is widened.
void nbWiden(int a) {}

/// Function whose parameter becomes nullable.
void nbNullableParam(int a) {}

/// Function whose return type is narrowed.
num nbNarrowRet() => 1;

/// Function whose return type is narrowed to a subtype.
Object nbNarrowObj() => '';

/// Function whose documentation changes only.
void nbDocOnly() {}

/// Function whose body changes.
int nbBody() => 1;

/// Function that is declared first.
void nbOrderA() {}

/// Function that is declared second.
void nbOrderB() {}

/// Function that calls a private helper that is renamed.
void nbCallsPrivate() => _nbHelper();

void _nbHelper() {}

/// Function whose positional parameter is renamed.
void nbRenamePos(int first, [int second = 0]) {}

/// Function whose named parameters are reordered.
void nbReorderNamed({int a = 0, int b = 0}) {}

/// Function whose optional parameter gains a default.
void nbGainDefault([int? a]) {}

/// Enum that gains a value.
enum NbEnum {
  /// First.
  one,

  /// Second.
  two
}

/// Abstract class whose method gains a default implementation.
abstract class NbIface {
  /// Method that gains a body.
  void m() {}
}

/// Class whose bound is loosened.
class NbBound<T extends Object> {}

/// Class that gains members.
class NbGrows with NbMover {
  /// Field that stays.
  int kept = 0;

  /// New field.
  int added = 0;

  /// New static.
  static const int addedStatic = 1;

  /// New method.
  void addedMethod() {}

  /// New named constructor.
  NbGrows.added();

  /// New operator.
  bool operator <(NbGrows o) => true;

  /// Private field that is renamed.
  int _hiddenRenamed = 0;

  /// Getter that gains a setter.
  int get both => _hiddenRenamed;

  set both(int v) {}

  /// Final field that becomes mutable.
  int becomesMutable = 0;

  /// Final field that becomes late final.
  late final int lateFinal;

  /// Getter that becomes a field.
  int getterToField = 0;

  /// Constructor that becomes const.
  NbGrows();

  /// Factory that becomes generative.
  NbGrows.fact();

  /// Method that moves to a mixin the class applies.
}

/// Mixin that provides moves.
mixin NbMover {
  /// Moves.
  void moves() {}
}

/// New mixin with a method.
mixin NbMix {
  /// Hello.
  void hello() {}
}

/// Class that applies no mixin yet.
class NbMixed with NbMix {}

/// Marker interface.
abstract class NbMarker {}

/// Class that implements an interface later.
class NbImpl implements NbMarker {}

/// Class that becomes a mixin class.
mixin class NbMixinClass {}

/// Extension that gains a method.
extension NbExt on int {
  /// Existing.
  int get nbDouble => this * 2;

  /// New method.
  int get nbTriple => this * 3;
}

/// Class that gains a const constructor.
class NbConst {
  /// Constructor.
  const NbConst();
}

/// Class with a field that is deprecated later.
class NbDeprecate {
  /// Field.
  @Deprecated('Use something else.')
  int old = 0;
}

/// New enum.
enum NbNewEnum {
  /// Only.
  only
}

/// New extension.
extension NbNewExt on String {}

/// New typedef.
typedef NbNewTypedef = void Function();

/// New extension type.
extension type NbNewId(int value) {}

/// Class that exports a hidden type later.
class NbHidden {}
