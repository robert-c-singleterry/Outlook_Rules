Submodule ( breakup_xml_data_mod ) read_file_smod
!
  Implicit None
!
Contains
!
  Module Procedure Read_File
!
     Integer(KIND=ikind) :: LU, skip
!
     Success = .true.
!
     Open ( newunit=LU, file=FILE, status='old' )
!
     Do skip = 1, 3
        Read ( unit=LU, fmt=* )
     End Do
!
     If ( .not. BXD%Read_IDs ( LU ) ) Then
        Write ( *, '(a)' ) 'Read_File: Read_IDs failed'
        Success = .false.
        Return
     End If
!
     If ( .not. BXD%Read_Entries ( LU ) ) Then
        Write ( *, '(a)' ) 'Read_File: Read_IDs failed'
        Success = .false.
        Return
     End If
!
     Close ( unit=LU )
!
  End    Procedure Read_File
!
End Submodule read_file_smod
