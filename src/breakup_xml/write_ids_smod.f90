Submodule ( breakup_xml_data_mod ) write_ids_smod
!
  Implicit None
!
Contains
!
  Module Procedure Write_IDs
!
     Integer(KIND=ikind) :: id, start_id, end_id
!
     start_id = ( number_per_file * offset ) + 1
     end_id   = start_id + number_per_file - 1
!
     Write ( unit=LU, fmt='(a)' ) "<?xml version='1.0' encoding='UTF-8'?>"
     Write ( unit=LU, fmt='(a)' ) "<feed xmlns='http://www.w3.org/2005/Atom' xmlns:apps='http://schemas.google.com/apps/2006'>"
     Write ( unit=LU, fmt='(a)' ) "	<title>Mail Filters</title>"
     Write ( unit=LU, fmt='(a)', advance='no' ) "<id>tag:mail.google.com,2008:filters:"
     Do id = start_id, end_id
        Write ( unit=LU, fmt='(2a)', advance='no' ) trim(BXD%IDs(id)), ','
     End Do
     Write ( unit=LU, fmt='(a)' ) "</id>"
     Write ( unit=LU, fmt='(a)' ) "	<updated>2026-01-01T00:00:00Z</updated>"
     Write ( unit=LU, fmt='(a)' ) "	<author>"
     Write ( unit=LU, fmt='(a)' ) "		<name>Robert Singleterry</name>"
     Write ( unit=LU, fmt='(a)' ) "		<email>robert.c.singleterry@gmail.com</email>"
     Write ( unit=LU, fmt='(a)' ) "	</author>"
!
     Success = .true.
!
  End    Procedure Write_IDs
!
End Submodule write_ids_smod
