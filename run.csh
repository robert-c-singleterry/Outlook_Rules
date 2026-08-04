#!/bin/csh
#
echo "********************  Running test for outlook_rules"
echo
fpm run --target outlook_rules >& outlook_rules.log
#
foreach file ( `ls -1 *.dat` )
    echo "Differences on output file: $file"
    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $file Out/$file
    rm $file
    echo "End Differences"
    echo
end
#
foreach file ( `ls -1 outlook_rules.log` )
    echo "Differences on output file: $file"
    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $file Out/$file
    rm $file
    echo "End Differences"
    echo
end
#
#exit
#
echo "********************  Running test for gmail_filters"
echo
fpm run --target gmail_filters >& gmail_filters.log
#
foreach file ( `ls -1 *.xml` )
    echo "Differences on output file: $file"
    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $file Out/$file
    rm $file
    echo "End Differences"
    echo
end
#
foreach file ( `ls -1 rejects.out` )
    echo "Differences on output file: $file"
    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $file Out/$file
    rm $file
    echo "End Differences"
    echo
end
#
foreach file ( `ls -1 gmail_filters.log` )
    echo "Differences on output file: $file"
    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $file Out/$file
    rm $file
    echo "End Differences"
    echo
end
