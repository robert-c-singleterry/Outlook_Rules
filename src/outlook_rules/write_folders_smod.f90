Submodule ( outlook_rules_data_mod ) write_folders_smod
!
  Implicit None
!
Contains
!
  Module Procedure Write_Folders
!
     Use string_data_mod
!
     Integer(KIND=ikind)        :: word, LU
     Character(LEN=Word_Length) :: Folder
     Character(LEN=1024)        :: FILE
     Logical                    :: First, debug_flag, write_flag
     Type ( String_Data )       :: SD
!
     If ( Present(debug) ) Then
        debug_flag = debug
     Else
        debug_flag = .false.
     End If
!
     If ( Present(write) ) Then
        write_flag = write
     Else
        write_flag = .false.
     End If
!
     Success = .true.
!
     If ( debug_flag ) Then
        Write ( *, '(//,a)' ) 'DEBUG: Writing Folders'
     End If
!
     First = .true.
     Do word = 1, ORD%Number_Out_Words
!
        If ( ORD%Out_Labels(word) ) Then
!
           If ( First ) Then
!
              Folder = ORD%Out_Words(word)
              FILE = trim(Folder) // '.dat'
              FILE = Clean ( FILE )
              First = .false.
              If ( debug_flag ) Then
                 Write ( *, '(/,4a)' ) 'DEBUG: Opening ', trim(Folder), ' as file name ', trim(FILE)
              End If
              If ( write_flag ) Then
                 Open ( newunit=LU, file=FILE, status='replace' )
                 Write ( LU, '(2a)' ) 'Folder = ', trim(Folder)
              End If
!
           Else
!
              First = .true.
              If ( debug_flag ) Then
                 Write ( *, '(4a)' ) 'DEBUG: Closing ', trim(Folder), ' as file name ', trim(FILE)
              End If
              If ( write_flag ) Then
                 Close ( unit=LU )
              End If
!
           End If
!
        Else
!
           If ( debug_flag ) Then
              Write ( *, '(6a)' ) 'DEBUG: Writing ', trim(ORD%Out_Words(word)), ' for ', trim(Folder), ' in ', trim(FILE)
           End If
           If ( write_flag ) Then
              Write ( unit=LU, fmt='(a)' ) trim(ORD%Out_Words(word))
           End If
!
        End If
!
     End Do
!
  End    Procedure Write_Folders
!
  Function Clean ( FILE ) Result ( Clean_File )
    Character(LEN=*), Intent(in) :: FILE
    Character(LEN=len(FILE))     :: Clean_File
    Integer(KIND=ikind)          :: i
    Clean_File = FILE
    Do i = 1, len_trim(Clean_File)
       If ( Clean_File(i:i) .eq. ' '      ) Clean_File(i:i) = '_'
       If ( Clean_File(i:i) .eq. '&'      ) Clean_File(i:i) = '_'
       If ( Clean_File(i:i) .eq. char(39) ) Clean_File(i:i) = '_'
    End Do
  End Function Clean
!
End Submodule write_folders_smod
