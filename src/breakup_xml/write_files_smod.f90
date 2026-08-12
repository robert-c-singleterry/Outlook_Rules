Submodule ( breakup_xml_data_mod ) write_files_smod
!
  Implicit None
!
Contains
!
  Module Procedure Write_Files
!
     Integer(KIND=ikind) :: LU, id, item, data, offset, even_end, non_even_end
     Character(LEN=3)    :: cnum
     Character(LEN=14)   :: FILE = 'output_nnn.xml'
!
     Success = .true.
!
     even_end = int ( BXD%Number_IDs / number_per_file ) * number_per_file
     non_even_end = BXD%Number_IDs - even_end
!
     Write ( *, '(a)' ) 'Writing the XML files: '
!
! Write the full data files
!
     offset = 0
     Do id = 1, even_end, number_per_file
!
        Write ( cnum, '(i3.3)' ) offset + 1
        FILE(8:10) = cnum
        Write ( *, '(5x,a)' ) trim(FILE)
        Open ( newunit=LU, file=FILE, status='replace' )
!
        If ( .not. BXD%Write_IDs ( LU, number_per_file, offset ) ) Then
           Write ( *, '(a,i10)' ) 'Write_Files: Write_IDs failed at id = ', id
           Success = .false.
           Return
        End If
!
        Do item = 1, number_per_file
!
           data = ( number_per_file * offset ) + item
!
           If ( .not. BXD%Write_Entry ( LU, data ) ) Then
              Write ( *, '(a,3i10)' ) 'Write_Files: Write_IDs failed at id, item, data = ', id, item, data
              Success = .false.
              Return
           End If
!
        End Do
!
        If ( .not. BXD%Write_Suffix ( LU ) ) Then
              Write ( *, '(a,3i10)' ) 'Write_Files: Write_IDs failed at id, item, data = ', id, item, data
              Success = .false.
              Return
        End If
!
        Close ( unit=LU )
!
        offset = offset + 1
!
     End Do
!
! The extra on the end
!
     Write ( cnum, '(i3.3)' ) offset + 1
     FILE(8:10) = cnum
     Write ( *, '(5x,a)' ) trim(FILE)
     Open ( newunit=LU, file=FILE, status='replace' )
!
     If ( .not. BXD%Write_Last_IDs ( LU, number_per_file*offset+1, BXD%Number_IDs ) ) Then
        Write ( *, '(a)' ) 'Write_Files: last Write_IDs failed'
        Success = .false.
        Return
     End If
!
     Do data = number_per_file*offset+1, BXD%Number_IDs
!
        If ( .not. BXD%Write_Entry ( LU, data ) ) Then
           Write ( *, '(a,2i10)' ) 'Write_Files: last Write_IDs failed at data = ', data
           Success = .false.
           Return
        End If
!
     End Do
!
     If ( .not. BXD%Write_Suffix ( LU ) ) Then
        Write ( *, '(a,2i10)' ) 'Write_Files: last Write_IDs failed at data = ', data
        Success = .false.
        Return
     End If
!
     Close ( unit=LU )
!
  End    Procedure Write_Files
!
End Submodule write_files_smod
