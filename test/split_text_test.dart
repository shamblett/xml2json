@TestOn('vm')
library;

import 'dart:convert';

import 'package:test/test.dart';
import 'package:xml2json/xml2json.dart';

void main() {
  const texts = {
    '<p>Hello <b>big</b> world</p>': 'Hello  world',
    '<p>1<!-- comment -->2</p>': '12',
    '<p>a<br/>b<br/>c</p>': 'abc',
    '<p>x<![CDATA[y]]>z</p>': 'xz',
    '<p>"a" <b>b</b> c\\d</p>': r'"a"  c\d',
  };

  texts.forEach((xml, text) {
    test('Badgerfish $xml', () {
      final xmlParser = Xml2Json()..parse(xml);
      expect(jsonDecode(xmlParser.toBadgerfish())['p'][r'$'], text);
    });

    test('GData $xml', () {
      final xmlParser = Xml2Json()..parse(xml);
      expect(jsonDecode(xmlParser.toGData())['p'][r'$t'], text);
    });
  });
}
