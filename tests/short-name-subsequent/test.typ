// Test: subsequent cites in note styles keep disambiguated given names
//
// With givenname-disambiguation-rule="all-names", ambiguous names are expanded
// in every cite. Subsequent cites used to drop the given name, and the
// disambiguate condition then added the title instead.
// Each "expect" comment below gives the correct output of that footnote.

#import "/lib.typ": csl-bibliography, init-csl-json, multicite

#let test-csl = ```xml
<?xml version="1.0" encoding="utf-8"?>
<style xmlns="http://purl.org/net/xbiblio/csl" class="note" version="1.0" default-locale="en-US">
  <info><title>Test</title><id>test</id><updated>2026-01-01T00:00:00+00:00</updated></info>
  <macro name="author">
    <names variable="author"><name form="short" name-as-sort-order="all" delimiter="/"/></names>
  </macro>
  <citation disambiguate-add-givenname="true" givenname-disambiguation-rule="all-names">
    <layout delimiter="; ">
      <group delimiter=", ">
        <text macro="author"/>
        <choose>
          <if position="subsequent">
            <group delimiter=", ">
              <choose>
                <if disambiguate="true"><text variable="title"/></if>
              </choose>
              <text variable="first-reference-note-number" prefix="supra note "/>
            </group>
          </if>
          <else><text variable="title"/></else>
        </choose>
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
  {"id": "c", "type": "book", "title": "Gamma", "author": [{"family": "Roe", "given": "Mary"}]},
  {"id": "d", "type": "book", "title": "Delta", "author": [{"family": "Roe", "given": "Mary"}]}
]
```.text

#show: init-csl-json.with(test-json, test-csl)

Footnote 1 #multicite("a", "b") // expect: Doe, Jane, Alpha; Doe, John, Beta

Footnote 2 #multicite("c", "d") // expect: Roe, Gamma; Roe, Delta

Footnote 3 @a // expect: Doe, Jane, supra note 1

Footnote 4 @b // expect: Doe, John, supra note 1

Footnote 5 @c // expect: Roe, Gamma, supra note 2

Footnote 6 @d // expect: Roe, Delta, supra note 2

#csl-bibliography()
