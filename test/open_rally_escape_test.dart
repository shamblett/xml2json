import 'dart:convert';
import 'package:test/test.dart';
import 'package:xml2json/xml2json.dart';

void main() {
  test('OpenRally escapes text only once', () {
    final transformer = Xml2Json();
    for (final MapEntry(key: xml, value: text) in {
      '<a><![CDATA[say "hi" \\ bye]]></a>': 'say "hi" \\ bye',
      '<a>&lt;b&gt; &amp;</a>': '<b> &',
    }.entries) {
      transformer.parse(xml);

      expect(jsonDecode(transformer.toOpenRally()), {'a': text}, reason: xml);
    }
  });
}
