// Test: name-as-sort-order applies to short names that show a given name
//
// form="short" prints the family name only. When disambiguation adds the given
// name, it was always printed first, whatever name-as-sort-order says.

#import "/lib.typ": csl-bibliography, init-csl-json

#let test-csl = ```xml
<?xml version="1.0" encoding="utf-8"?>
<style xmlns="http://purl.org/net/xbiblio/csl" class="note" version="1.0" default-locale="en-US">
  <info><title>Test</title><id>test</id><updated>2026-01-01T00:00:00+00:00</updated></info>
  <citation disambiguate-add-givenname="true" givenname-disambiguation-rule="all-names">
    <layout delimiter="; ">
      <group delimiter=", ">
        <names variable="author"><name form="short" name-as-sort-order="all" delimiter="/"/></names>
        <text variable="title"/>
      </group>
    </layout>
  </citation>
  <bibliography><layout><text variable="title"/></layout></bibliography>
</style>
```.text

#let test-json = ```json
[
  {"id": "a", "type": "book", "title": "Alpha", "author": [{"family": "Doe", "given": "Jane"}]},
  {"id": "b", "type": "book", "title": "Beta", "author": [{"family": "Doe", "given": "John"}]},
  {"id": "c", "type": "book", "title": "Gamma", "author": [{"family": "Roe", "given": "Mary"}]}
]
```.text

#show: init-csl-json.with(test-json, test-csl)

Footnote 1 @a // expect: Doe, Jane, Alpha

Footnote 2 @b // expect: Doe, John, Beta

Footnote 3 @c // expect: Roe, Gamma

#csl-bibliography()
