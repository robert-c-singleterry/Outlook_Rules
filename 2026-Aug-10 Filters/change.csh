#/bin/csh
#
if ( -e output.xml ) then
    rm output.xml
endif
cp mailFilters.xml output.xml
sed -i "s/name='shouldMarkAsRead' value='true'/name='shouldMarkAsRead' value='false'/g" output.xml
