Submodule ( breakup_xml_data_mod ) write_entry_smod
!
  Implicit None
!
Contains
!
  Module Procedure Write_Entry
!
     Write ( unit=LU, fmt='( a)' ) "	<entry>"
     Write ( unit=LU, fmt='( a)' ) "		<category term='filter'></category>"
     Write ( unit=LU, fmt='( a)' ) "		<title>Mail Filter</title>"
     Write ( unit=LU, fmt='(3a)' ) "		<id>tag:mail.google.com,2008:filter:",trim(BXD%IDs(data)),"</id>"
     Write ( unit=LU, fmt='(3a)' ) "		<updated>",trim(BXD%Times(data)),"</updated>"
     Write ( unit=LU, fmt='( a)' ) "		<content></content>"
     Write ( unit=LU, fmt='(5a)' ) "		<apps:property name='",trim(BXD%From_Subjects(data)),"' value='",trim(BXD%From_Subject_Values(data)),"'/>"
     Write ( unit=LU, fmt='(3a)' ) "		<apps:property name='label' value='",trim(BXD%Label_Values(data)),"'/>"
     Write ( unit=LU, fmt='( a)' ) "		<apps:property name='shouldMarkAsRead' value='false'/>"
     Write ( unit=LU, fmt='( a)' ) "		<apps:property name='shouldArchive' value='true'/>"
     Write ( unit=LU, fmt='( a)' ) "		<apps:property name='shouldNeverSpam' value='true'/>"
     Write ( unit=LU, fmt='( a)' ) "		<apps:property name='shouldNeverMarkAsImportant' value='true'/>"
     Write ( unit=LU, fmt='( a)' ) "		<apps:property name='sizeOperator' value='s_sl'/>"
     Write ( unit=LU, fmt='( a)' ) "		<apps:property name='sizeUnit' value='s_smb'/>"
     Write ( unit=LU, fmt='( a)' ) "	</entry>"
!
     Success = .true.
!
  End    Procedure Write_Entry
!
End Submodule write_entry_smod
