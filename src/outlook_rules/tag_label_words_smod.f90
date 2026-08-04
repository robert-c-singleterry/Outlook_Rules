Submodule ( outlook_rules_data_mod ) tag_labelwords_smod
!
  Implicit None
!
Contains
!
  Module Procedure Tag_Label_Words
!
     Use string_data_mod
!
     Integer(KIND=ikind)  :: word
     Logical              :: debug_flag
     Type ( String_Data ) :: SD
!
! Set debug_flag
!
     If ( Present(debug) ) Then
        debug_flag = debug
     Else
        debug_flag = .false.
     End If
!
! Write the label debug
!
     If ( debug_flag ) Then
        Write ( *, '(//,a)' ) 'DEBUG: Tagging labels'
     End If
!
! Set the first folder
!
     Allocate ( ORD%Label(ORD%Number_Words) )
     ORD%Label = .false.
!
! Set the other folders
!
     word = 1
     Do
        If ( .not. ORD%Junk(word) ) Then
           ORD%Label(word) = .true.
           If ( debug_flag ) Then
              Write ( *, '(/,2a)' ) 'DEBUG: Starting folder name ', trim(ORD%Words(word))
           End If
           Exit
        Else
           word = word + 1
        End If
     End Do
!
     Do
!
        If ( SD%String_Compare ( ORD%Words(word), Label_Word ) ) Then
           word = word + 1
           ORD%Label(word) = .true.
           If ( debug_flag ) Then
              Write ( *, '(2a)' ) 'DEBUG: Ending   folder name ', trim(ORD%Words(word))
           End If
           word = word + 1
           If ( word .ge. ORD%Number_Words ) Exit
           ORD%Label(word) = .true.
           If ( debug_flag ) Then
              Write ( *, '(/,2a)' ) 'DEBUG: Starting folder name ', trim(ORD%Words(word))
           End If
        Else
           word = word + 1
           If ( word .ge. ORD%Number_Words ) Exit
        End If
!
     End Do
!
  End    Procedure Tag_Label_Words
!
End Submodule tag_labelwords_smod
