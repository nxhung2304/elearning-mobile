import 'package:elearning_mobile/core/debouncer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('runs only the last action after the delay', (tester) async {
    final debouncer = Debouncer();
    final ranActions = <String>[];

    debouncer.run(() => ranActions.add('a'));
    await tester.pump(const Duration(milliseconds: 200));
    debouncer.run(() => ranActions.add('ab'));
    await tester.pump(const Duration(milliseconds: 399));
    expect(ranActions, isEmpty);

    await tester.pump(const Duration(milliseconds: 1));
    expect(ranActions, ['ab']);
  });

  testWidgets('does not run a cancelled action', (tester) async {
    final debouncer = Debouncer();
    var didRun = false;

    debouncer.run(() => didRun = true);
    debouncer.cancel();
    await tester.pump(const Duration(seconds: 1));

    expect(didRun, isFalse);
  });
}
