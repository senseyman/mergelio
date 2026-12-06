import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/forge/forge_actions.dart';

void main() {
  test('names what to put on and what to take off', () {
    final c = labelChanges(['bug', 'old'], ['bug', 'docs']);

    expect(c.add, {'docs'});
    expect(c.remove, {'old'});
  });

  test('nothing changed is nothing to send', () {
    final c = labelChanges(['bug', 'docs'], ['docs', 'bug']);

    expect(c.add, isEmpty);
    expect(c.remove, isEmpty);
  });

  test('a label edit with nothing in it is refused', () {
    expect(() => checkLabelEdit({}, {}), throwsArgumentError);
    expect(() => checkLabelEdit({'a'}, {}), returnsNormally);
    expect(() => checkLabelEdit({}, {'a'}), returnsNormally);
  });
}
