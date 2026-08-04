Submodule ( outlook_rules_data_mod ) tag_junk_words_smod
!
  Implicit None
!
Contains
!
  Module Procedure Tag_Junk_Words
!
     Use string_data_mod
!
     Integer(KIND=ikind)  :: word, junk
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
! Set success to true
!
     Success = .true.
!
! set the junk words from parameters in mod file
!
     If ( .not. ORD%Create_Junk_Words() ) Then
        Success = .false.
        Write ( *, '(a)' ) 'Create_Junk_Words failed'
        Return
     End If
!
! Allocate the Junk Words to search for
!
     Allocate ( ORD%Junk(ORD%Number_Words) )
     ORD%Junk = .false.
!
! Search the words for junk words and set the Junk flag
!
A:   Do word = 1, ORD%Number_Words
B:      Do junk = 1, ORD%Number_Junk_Words
           If ( SD%String_Compare ( ORD%Words(word), ORD%Junk_Words(junk) ) ) Then
              ORD%Junk(word) = .true.
              Exit B
           End If
        End Do B
     End Do A
!
! Set the Junk flag for all 0 and 1 character words
!
     Do word = 1, ORD%Number_Words
        If ( .not. ORD%Junk(word) ) Then
           If ( len_trim(ORD%Words(word)) .le. 1 ) Then
              ORD%Junk(word) = .true.
           End If
        End If
     End Do
!
! Write out debug
!
     If ( debug_flag ) Then
        Write ( *, '(//,a,i10)' ) 'DEBUG: Number of non-Junk Words ', ORD%Number_Words
        Do word = 1, ORD%Number_Words
           If ( .not. ORD%Junk(word) ) Then
              Write ( *, '(a,i10,a,2a)' ) 'DEBUG ', word, ' non-Junk Word ', trim(ORD%Words(word))
           End If
        End Do
     End If
!
  End    Procedure Tag_Junk_Words
!
End Submodule tag_junk_words_smod
