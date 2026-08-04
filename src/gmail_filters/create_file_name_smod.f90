Submodule ( gmail_filters_data_mod ) create_file_name_smod
!
  Implicit None
!
Contains
!
  Module Procedure Create_File_Name
!
     Use string_data_mod
!
     Integer(KIND=ikind)  :: letter, i
     Type ( String_Data ) :: SD
!
! 
     If ( SD%String_Compare ( ext, 'dat' ) ) Then
        FILE = trim(GFD%Labels(label)) // '.' // ext
        Do letter = 1, len_trim(FILE)
           Do i = 1, File_Substitute
              If ( FILE(letter:letter) .eq. Look(i) ) Then
                 FILE(letter:letter) = Subt(i)
              End If
           End Do
        End Do
        FILE = 'Data/' // trim(FILE)
     Else
        FILE = trim(GFD%Labels(label)) // '.' // ext
        Do letter = 1, len_trim(FILE)
           Do i = 1, File_Substitute
              If ( FILE(letter:letter) .eq. Look(i) ) Then
                 FILE(letter:letter) = Subt(i)
              End If
           End Do
        End Do
     End If
!
  End    Procedure Create_File_Name
!
End Submodule create_file_name_smod
