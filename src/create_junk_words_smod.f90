Submodule ( outlook_rules_data_mod ) create_junk_words_smod
!
  Implicit None
!
Contains
!
  Module Procedure create_Junk_Words
!
     Use string_data_mod
!
     Integer(KIND=ikind)  :: word, letter
     Logical              :: debug_flag
     Type ( String_Data ) :: SD
!
     If ( Present(debug) ) Then
        debug_flag = debug
     Else
        debug_flag = .false.
     End If
!
     Success = .true.
!
     ORD%Number_Junk_Words = Number_Junk_Words
!
     Allocate ( ORD%Junk_Words(ORD%Number_Junk_Words), source=Junk_Words )
     Do word = 1, ORD%Number_Junk_Words
        Do letter = 1, len_trim(ORD%Junk_Words(word))
           If ( SD%String_Compare ( ORD%Junk_Words(word)(letter:letter), '!' ) ) ORD%Junk_Words(word)(letter:letter) = char(39)  ! sub ! for '
           If ( SD%String_Compare ( ORD%Junk_Words(word)(letter:letter), '$' ) ) ORD%Junk_Words(word)(letter:letter) = char(34)  ! sub $ for "
        End Do
     End Do
!
     If ( debug_flag ) Then
        Write ( *, '(//,a,i10)' ) 'DEBUG: Number of Junk Words: ', ORD%Number_Junk_Words
        Do word = 1, ORD%Number_Junk_Words
           Write ( *, '(a,i10,2a)' ) 'DEBUG: ', word, ' Junk Word: ', trim(ORD%Junk_Words(word))
        End Do
     End If
!
  End    Procedure Create_Junk_Words
!
End Submodule create_junk_words_smod
