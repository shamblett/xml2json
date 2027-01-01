/*
 * Packge : xml2json
 * Author : S. Hamblett <steve.hamblett@linux.com>
 * Date   : 12/09/2013
 * Copyright :  S.Hamblett@OSCF
 */

import 'dart:convert';
import 'package:xml2json/xml2json.dart';
import 'package:test/test.dart';
import 'xml2json_test_strings.dart';

void main() {
  /* Group 1 - XML parse tests */
  group('1. Parse not performed  - ', () {
    /* Initialise */
    final myTransformer = Xml2Json();

    test('Badgerfish', () {
      expect(
        myTransformer.toBadgerfish,
        throwsA(
          predicate(
            (dynamic e) =>
                e is Xml2JsonException &&
                e.toString() ==
                    'Xml2JsonException: message = toBadgerfish - '
                        'no parse result',
          ),
        ),
      );
    });

    test('Parker', () {
      expect(
        myTransformer.toParker,
        throwsA(
          predicate(
            (dynamic e) =>
                e is Xml2JsonException &&
                e.toString() ==
                    'Xml2JsonException: message = toParker - no parse result',
          ),
        ),
      );
    });

    test('GData', () {
      expect(
        myTransformer.toGData,
        throwsA(
          predicate(
            (dynamic e) =>
                e is Xml2JsonException &&
                e.toString() ==
                    'Xml2JsonException: message = toGData - no parse result',
          ),
        ),
      );
    });

    test('OpenRally', () {
      expect(
        myTransformer.toOpenRally,
        throwsA(
          predicate(
            (dynamic e) =>
                e is Xml2JsonException &&
                e.toString() ==
                    'Xml2JsonException: message = toOpenRally - no parse result',
          ),
        ),
      );
    });
  });

  /* Group 2 - XML Parsing */
  group('2. XML Parse - ', () {
    /* Initialise */
    final myTransformer = Xml2Json();

    test('Invalid XML', () {
      expect(
        () => myTransformer.parse(rubbishXmlString),
        throwsA(
          predicate(
            (dynamic e) =>
                e is Xml2JsonException &&
                e.toString() ==
                    'Xml2JsonException: message = parse error - invalid XML',
          ),
        ),
      );
    });

    test('Valid XML', () {
      myTransformer.parse(goodXmlString);
      final dynamic result = myTransformer.xmlParserResult;
      expect(result, isNot(isNull));
    });

    test('Valid CMIS ATOM Feed', () {
      myTransformer.parse(cmisAtomXmlString);
      final dynamic result = myTransformer.xmlParserResult;
      expect(result, isNot(isNull));
    });
  });

  /* Group 3 - Badgerfish */
  group('3. Badgerfish - ', () {
    /* Initialise */
    final myTransformer = Xml2Json();

    test('Parse Simple test string', () {
      myTransformer.parse(goodXmlString);
      final dynamic result = myTransformer.xmlParserResult;
      expect(result, isNot(isNull));
    });

    test('Transform Simple test string', () {
      final res = myTransformer.toBadgerfish();
      expect(
        res.replaceAll(' ', ''),
        equals(badgerfishSimpleJsonCheckString.replaceAll(' ', '')),
      );
      /* Re parse just to check */
      expect(
        json.encode(res),
        isNot(throwsA(const TypeMatcher<FormatException>())),
      );
    });

    test('Parse Complex test string', () {
      myTransformer.parse(complexXmlTestString);
      final dynamic result = myTransformer.xmlParserResult;
      expect(result, isNot(isNull));
    });

    test('Transform Complex test string', () {
      final res = myTransformer.toBadgerfish();
      expect(
        res.replaceAll(' ', ''),
        equals(badgerfishComplexJsonCheckString.replaceAll(' ', '')),
      );
      /* Re parse just to check */
      expect(
        json.encode(res),
        isNot(throwsA(const TypeMatcher<FormatException>())),
      );
    });

    test('Transform Local Node Name test string', () {
      myTransformer.parse(badgerfishLocalNodeXmlTestString);
      final dynamic result = myTransformer.xmlParserResult;
      expect(result, isNot(isNull));
      final res = myTransformer.toBadgerfish(useLocalNameForNodes: true);
      expect(
        res.replaceAll(' ', ''),
        equals(badgerfishLocalNodeCheckString.replaceAll(' ', '')),
      );
      /* Re parse just to check */
      expect(
        json.encode(res),
        isNot(throwsA(const TypeMatcher<FormatException>())),
      );
    });
  });

  /* Group 4 - Parker */
  group('4. Parker - ', () {
    /* Initialise */
    final myTransformer = Xml2Json();

    test('Parse Simple test string', () {
      myTransformer.parse(goodXmlString);
      final dynamic result = myTransformer.xmlParserResult;
      expect(result, isNot(isNull));
    });

    test('Transform Simple test string', () {
      final res = myTransformer.toParker();
      expect(
        res.replaceAll(' ', ''),
        equals(parkerSimpleJsonCheckString.replaceAll(' ', '')),
      );
      /* Re parse just to check */
      expect(
        json.encode(res),
        isNot(throwsA(const TypeMatcher<FormatException>())),
      );
    });

    test('Parse Complex test string', () {
      myTransformer.parse(complexXmlTestString);
      final dynamic result = myTransformer.xmlParserResult;
      expect(result, isNot(isNull));
    });

    test('Transform Complex test string', () {
      final res = myTransformer.toParker();
      expect(
        res.replaceAll(' ', ''),
        equals(parkerComplexJsonCheckString.replaceAll(' ', '')),
      );
      /* Re parse just to check */
      expect(
        json.encode(res),
        isNot(throwsA(const TypeMatcher<FormatException>())),
      );
    });
  });

  /* Group 5 - GData */
  group('5. GData - ', () {
    /* Initialise */
    final myTransformer = Xml2Json();

    test('Parse Simple test string', () {
      myTransformer.parse(goodXmlString);
      final dynamic result = myTransformer.xmlParserResult;
      expect(result, isNot(isNull));
    });

    test('Transform Simple test string', () {
      final res = myTransformer.toGData();
      expect(
        res.replaceAll(' ', ''),
        equals(gDataSimpleJsonCheckString.replaceAll(' ', '')),
      );
      /* Re parse just to check */
      expect(
        json.encode(res),
        isNot(throwsA(const TypeMatcher<FormatException>())),
      );
    });

    test('Parse Complex test string', () {
      myTransformer.parse(gDatacomplexXmlTestString);
      final dynamic result = myTransformer.xmlParserResult;
      expect(result, isNot(isNull));
    });

    test('Transform Complex test string', () {
      final res = myTransformer.toGData();
      expect(
        res.replaceAll(' ', ''),
        equals(gDataComplexJsonCheckString.replaceAll(' ', '')),
      );
      /* Re parse just to check */
      expect(
        json.encode(res),
        isNot(throwsA(const TypeMatcher<FormatException>())),
      );
    });
  });

  /* Group 6 - OpenRally */
  group('6. OpenRally - ', () {
    /* Initialise */
    final myTransformer = Xml2Json();

    test('Parse test string', () {
      myTransformer.parse(openRallyStringXML);
      final dynamic result = myTransformer.xmlParserResult;
      expect(result, isNot(isNull));
    });

    test('Transform test string', () {
      final res = myTransformer.toOpenRally();
      expect(
        res.replaceAll(' ', '').replaceAll('\n', ''),
        equals(openRallyStringJson.replaceAll(' ', '').replaceAll('\n', '')),
      );
      /* Re parse just to check */
      expect(
        json.encode(res),
        isNot(throwsA(const TypeMatcher<FormatException>())),
      );
    });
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
  });

  /* Group 7 - Text splitting */
  group('Text splitting - ', () {
    const texts = {
      '<p>Hello <b>big</b> world</p>': 'Hello  world',
      '<p>1<!-- comment -->2</p>': '12',
      '<p>a<br/>b<br/>c</p>': 'abc',
      '<p>x<![CDATA[y]]>z</p>': 'xz',
      '<p>"a" <b>b</b> c\\d</p>': r'"a"  c\d',
    };

    // Text that is split by child elements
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
  });
}
