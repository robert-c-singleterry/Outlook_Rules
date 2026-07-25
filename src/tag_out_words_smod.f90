Submodule ( outlook_rules_data_mod ) tag_out_words_smod
!
  Implicit None
!
Contains
!
  Module Procedure Tag_Out_Words
!
     Integer(KIND=ikind) :: word
     Logical             :: debug_flag, First
!
! Set debug_flag
!
     If ( Present(debug) ) Then
        debug_flag = debug
     Else
        debug_flag = .false.
     End If
!
! Set success to true
!
     Success = .true.
!
! Allocate memory
!
     Allocate ( ORD%Out_Labels(ORD%Number_Out_Words) )
     ORD%Out_Labels = .false.
!
! Loop over words
!
     Do word = 1, ORD%Number_Words
        If ( ORD%Label(word) ) Then
           ORD%Out_Labels ( ORD%Words_2_Out_Words(word) ) = .true.
        End If
     End Do
!
! Write debug
!
     If ( debug_flag ) Then
        Write ( *, '(//,a)' ) 'DEBUG: Tagging Out Labels'
        First = .true.
        Do word = 1, ORD%Number_Out_Words
           If ( ORD%Out_Labels(word) ) Then
              If ( First ) Then
                 Write ( *, '(/,2a)' ) 'DEBUG: Starting Folder name ', trim(ORD%Out_Words(word))
                 First = .false.
              Else
                 Write ( *, '(2a)' ) 'DEBUG: Ending   Folder name ', trim(ORD%Out_Words(word))
                 First = .true.
              End If
           End If
        End Do
     End If
!
  End    Procedure Tag_Out_Words
!
End Submodule tag_out_words_smod
