#
# Generate the manual using AutoDoc
#
if fail = LoadPackage("AutoDoc", ">= 2016.01.21") then
    Error("AutoDoc 2016.01.21 or newer is required");
fi;
AutoDoc(rec(
    scaffold := rec(
        includes := [ "chapters.xml" ],
        appendix := [ "cli.xml" ],
        bib := "nqbib.xml",
        entities := rec(
            nq := "<Package>nq</Package>",
        ),
    ),
));
