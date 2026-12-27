// Test: straight quotes use the quote marks of the entry's layout locale
//
// The marks of the style's default locale were always used, so the English
// title below was rendered as The 「Rule」 of Law.

#import "/lib.typ": csl-bibliography, init-csl-json

#let test-csl = ```xml
<?xml version="1.0" encoding="utf-8"?>
<style xmlns="http://purl.org/net/xbiblio/csl" class="in-text" version="1.0" default-locale="zh-TW">
  <info><title>Test</title><id>test</id><updated>2026-01-01T00:00:00+00:00</updated></info>
  <locale xml:lang="en"><terms><term name="et-al">et al.</term></terms></locale>
  <locale xml:lang="de"><terms><term name="open-quote">»</term><term name="close-quote">«</term></terms></locale>
  <citation>
    <layout locale="en"><text variable="title"/></layout>
    <layout locale="de"><text variable="title"/></layout>
    <layout><text variable="title"/></layout>
  </citation>
  <bibliography>
    <layout locale="en"><text variable="title"/></layout>
    <layout locale="de"><text variable="title"/></layout>
    <layout><text variable="title"/></layout>
  </bibliography>
</style>
```.text

#let test-json = ```json
[
  {"id": "en", "type": "book", "language": "en", "title": "The 'Rule' of Law"},
  {"id": "de", "type": "book", "language": "de", "title": "Der \"Staat\" heute"},
  {"id": "zh", "type": "book", "language": "zh", "title": "論 \"法治\" 原則"},
  {"id": "apos", "type": "book", "language": "en", "title": "Women's Rights"}
]
```.text

#show: init-csl-json.with(test-json, test-csl)

@en // expect: The “Rule” of Law

@de // expect: Der »Staat« heute (terms overridden by the style)

@zh // expect: 論 「法治」 原則

@apos // expect: Women’s Rights

#csl-bibliography()
