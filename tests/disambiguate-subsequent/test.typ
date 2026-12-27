// Test: the disambiguate condition for subsequent cites in note styles
//
// Ambiguity used to be judged by names and years only. In note styles the
// subsequent cite often omits the year, so "Doe, supra note 1" could refer to
// two works from different years while the condition stayed false.
// Each "expect" comment below gives the correct output of that footnote.

#import "/lib.typ": csl-bibliography, init-csl-json, multicite

#let test-csl = ```xml
<?xml version="1.0" encoding="utf-8"?>
<style xmlns="http://purl.org/net/xbiblio/csl" class="note" version="1.0" default-locale="en-US">
  <info><title>Test</title><id>test</id><updated>2026-01-01T00:00:00+00:00</updated></info>
  <macro name="short">
    <group delimiter=", ">
      <names variable="author"><name form="short"/></names>
      <choose>
        <if disambiguate="true"><text variable="title"/></if>
      </choose>
      <text variable="first-reference-note-number" prefix="supra note "/>
    </group>
  </macro>
  <macro name="full">
    <group delimiter=", ">
      <names variable="author"><name form="short"/></names>
      <choose>
        <if disambiguate="true"><text value="WRONG"/></if>
      </choose>
      <text variable="title"/>
      <date variable="issued"><date-part name="year"/></date>
    </group>
  </macro>
  <citation>
    <layout delimiter="; ">
      <choose>
        <if position="subsequent"><text macro="short"/></if>
        <else><text macro="full"/></else>
      </choose>
    </layout>
  </citation>
  <bibliography><layout><text macro="full"/></layout></bibliography>
</style>
```.text

#let test-json = ```json
[
  {"id": "a", "type": "book", "title": "Alpha", "author": [{"family": "Doe"}], "issued": {"date-parts": [[2000]]}},
  {"id": "b", "type": "book", "title": "Beta", "author": [{"family": "Doe"}], "issued": {"date-parts": [[2001]]}},
  {"id": "c", "type": "book", "title": "Gamma", "author": [{"family": "Doe"}], "issued": {"date-parts": [[2002]]}},
  {"id": "d", "type": "book", "title": "Delta", "author": [{"family": "Roe"}], "issued": {"date-parts": [[2003]]}}
]
```.text

#show: init-csl-json.with(test-json, test-csl)

Footnote 1 #multicite("a", "b") // expect: Doe, Alpha, 2000; Doe, Beta, 2001

Footnote 2 @c // expect: Doe, Gamma, 2002

Footnote 3 @d // expect: Roe, Delta, 2003

Footnote 4 @a // expect: Doe, Alpha, supra note 1

Footnote 5 @b // expect: Doe, Beta, supra note 1

Footnote 6 @c // expect: Doe, supra note 2

Footnote 7 @d // expect: Roe, supra note 3

#csl-bibliography() // expect: no "WRONG" in any entry
