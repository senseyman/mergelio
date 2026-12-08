import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/ai/ollama.dart';

void main() {
  group('ollamaBaseUri', () {
    test('empty means the default local address', () {
      expect(ollamaBaseUri(''), Uri.parse(kDefaultOllamaUrl));
      expect(ollamaBaseUri('   '), Uri.parse(kDefaultOllamaUrl));
    });

    test('trims and drops a trailing slash', () {
      expect(ollamaBaseUri('  http://h:1/ ').toString(), 'http://h:1');
      expect(ollamaBaseUri('https://h/ollama/').toString(), 'https://h/ollama');
    });

    test('drops a query and fragment so they never reach the endpoints', () {
      expect(ollamaBaseUri('http://h:1/?x=1#f').toString(), 'http://h:1');
      expect(
        ollamaEndpoint(ollamaBaseUri('http://h:1/p?x=1')!, 'tags').toString(),
        'http://h:1/p/api/tags',
      );
    });

    test('rejects anything that is not an http(s) url with a host', () {
      expect(ollamaBaseUri('ftp://h'), isNull);
      expect(ollamaBaseUri('localhost:11434'), isNull);
      expect(ollamaBaseUri('http://'), isNull);
      expect(ollamaBaseUri('not a url'), isNull);
    });

    test('rejects a user name or password in the address', () {
      // Settings are stored in plain text and the field shows its value.
      expect(ollamaBaseUri('http://me:s3cret@gpu-box:11434'), isNull);
      expect(ollamaBaseUri('http://me@gpu-box:11434'), isNull);
    });
  });

  test('ollamaEndpoint keeps a base path and adds /api once', () {
    expect(
      ollamaEndpoint(Uri.parse('http://h:1/proxy'), 'tags').toString(),
      'http://h:1/proxy/api/tags',
    );
    expect(
      ollamaEndpoint(ollamaBaseUri('http://h:1/')!, 'version').toString(),
      'http://h:1/api/version',
    );
  });

  test('isLoopbackHost', () {
    for (final h in [
      'localhost',
      'LOCALHOST',
      '127.0.0.1',
      '127.1.2.3',
      '::1',
    ]) {
      expect(isLoopbackHost(h), isTrue, reason: h);
    }
    for (final h in [
      '10.0.0.2',
      'ollama.lan',
      '128.0.0.1',
      'localhost.evil.com',
    ]) {
      expect(isLoopbackHost(h), isFalse, reason: h);
    }
  });

  group('parseOllamaVersion', () {
    test('reads the version string', () {
      expect(parseOllamaVersion('{"version":"0.5.1"}'), '0.5.1');
    });
    test('null for anything else', () {
      expect(parseOllamaVersion('<html></html>'), isNull);
      expect(parseOllamaVersion('{}'), isNull);
      expect(parseOllamaVersion('[1]'), isNull);
      expect(parseOllamaVersion('{"version":5}'), isNull);
    });
  });

  group('parseOllamaTags', () {
    test('reads models sorted by name', () {
      final models = parseOllamaTags('''
{"models":[
  {"name":"qwen2.5-coder:7b","size":4683087332,"details":{"parameter_size":"7.6B"}},
  {"name":"llama3.2:latest","size":2019393189}
]}''')!;
      expect(models.map((m) => m.name), [
        'llama3.2:latest',
        'qwen2.5-coder:7b',
      ]);
      expect(models[1].sizeBytes, 4683087332);
      expect(models[1].parameterSize, '7.6B');
      expect(models[0].parameterSize, isNull);
    });

    test('skips entries without a name', () {
      expect(
        parseOllamaTags('{"models":[{"size":1},{"name":"a"}]}')!
            .map((m) => m.name),
        ['a'],
      );
    });

    test('null when the shape is wrong', () {
      expect(parseOllamaTags('{"models":"x"}'), isNull);
      expect(parseOllamaTags('<html>'), isNull);
      expect(parseOllamaTags('{}'), isNull);
    });
  });
}
