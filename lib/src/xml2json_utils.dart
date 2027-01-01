/*
 * Package : xml2json
 * Author : S. Hamblett <steve.hamblett@linux.com>
 * Date   : 12/09/2013
 * Copyright :  S.Hamblett@OSCF
 *
 * General utility class
 * 
 */

part of '../xml2json.dart';

/// General utilities
class _Xml2JsonUtils {
  static const mapValueLength = 2;

  /// Escape any control characters and quotes for JSON encoding
  static String escapeTextForJson(String text) {
    var text1 = text.replaceAll('\n', '\\\\n');
    text1 = text1.replaceAll(r'\', r'\\');
    text1 = text1.replaceAll(r'"', r'\"');
    text1 = text1.replaceAll('\r', '\\\\r');
    text1 = text1.replaceAll('\t', '\\\\t');
    text1 = text1.replaceAll('\b', '\\\\f');

    return text1;
  }

  /// All the text of an element, which is split into several nodes by child
  /// elements, comments and CDATA sections.
  static String textOf(XmlNode node) => node.children
      .where((child) => child is XmlText || child is XmlCDATA)
      .map((child) => child.value)
      .join();

  /// Join two quoted JSON strings into one, for text that is split by a
  /// child element, a comment or a CDATA section.
  static String joinQuoted(String first, String second) =>
      first.substring(0, first.length - 1) + second.substring(1);

  /// Turn the processing node into a map of values.
  static Map<String, String> mapProcessingNode(String text) {
    final nodeMap = <String, String>{};
    var text1 = text.trim();
    text1 = text1.replaceAll('"', '');
    final properties = text1.split(' ');
    for (final dynamic element in properties) {
      final List<String> elementList = element.split('=');
      if (elementList.length == mapValueLength) {
        nodeMap[elementList.first] = elementList[1];
      }
    }

    return nodeMap;
  }

  /// Prepare the input XML string, close up tags, strip newlines
  /// between tags etc.
  static String prepareXmlString(String xmlString) {
    var xmlString1 = xmlString.trim();
    xmlString1 = xmlString1.replaceAll('>\n', '>');
    final regex = RegExp(r'>\s*<');
    return xmlString1 = xmlString1.replaceAll(regex, '><');
  }
}
