import 'package:test/test.dart';
import 'package:xml2json/xml2json.dart';

void main() {
  test('Text split by comments and CDATA sections is kept', () {
    final transformer = Xml2Json();
    for (final xml in [
      '<a>foo<!--c-->bar</a>',
      '<a><![CDATA[foo]]><![CDATA[bar]]></a>',
      '<a>foo<![CDATA[bar]]></a>',
    ]) {
      transformer.parse(xml);

      expect(transformer.toParker(), '{"a": "foobar"}', reason: xml);
      expect(transformer.toParkerWithAttrs(), '{"a": "foobar"}', reason: xml);
      expect(transformer.toOpenRally(), '{"a": "foobar"}', reason: xml);
    }
  });
}
