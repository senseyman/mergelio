import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/forge/forge_actions.dart';

void main() {
  test('switched off blocks writes whatever the token can do', () {
    expect(
      writeBlock(enabled: false, access: const WriteAllowed(confirmed: true)),
      WriteBlock.off,
    );
    expect(writeBlock(enabled: false, access: null), WriteBlock.off);
  });

  test('switched on, the token decides', () {
    expect(writeBlock(enabled: true, access: null), WriteBlock.noForge);
    expect(
      writeBlock(enabled: true, access: const WriteNoToken()),
      WriteBlock.noToken,
    );
    expect(
      writeBlock(enabled: true, access: const WriteReadOnly('repo')),
      WriteBlock.readOnly,
    );
  });

  test('an allowed or unknown token is not blocked', () {
    expect(
      writeBlock(enabled: true, access: const WriteAllowed(confirmed: true)),
      isNull,
    );
    expect(
      writeBlock(enabled: true, access: const WriteAllowed(confirmed: false)),
      isNull,
    );
  });

  test('which decisions need text', () {
    expect(reviewNeedsBody(ReviewDecision.approve), isFalse);
    expect(reviewNeedsBody(ReviewDecision.comment), isTrue);
    expect(reviewNeedsBody(ReviewDecision.requestChanges), isTrue);
  });
}
