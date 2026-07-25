Submodule ( outlook_rules_data_mod ) create_ignore_words_smod
!
  Implicit None
!
Contains
!
  Module Procedure Create_Ignore_Words
!
     Use string_data_mod
!
     Integer(KIND=ikind)  :: ignore, word, w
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
A:   Do ignore = 1, Number_Ignore_Words
B:      Do word = 1, ORD%Number_Words
           If ( SD%String_Compare ( Ignore_Words(ignore), ORD%Words(word) ) ) Then
              ORD%Number_Words = ORD%Number_Words - 1
              Do w = word, ORD%Number_Words
                 ORD%Words(w) = ORD%Words(w+1)
              End Do
              Cycle B
           End If
        End Do B
     End Do A
!
     If ( debug_flag ) Then
        Write ( *, '(//,a,i10)' ) 'DEBUG: Number of words with ignored set ', ORD%Number_Words
        Do word = 1, ORD%Number_Words
           Write ( *, '(a,i10,2a)' ) 'DEBUG: ', word, ' non-ignore Word ', trim(ORD%Words(word))
        End Do
     End If
!
  End    Procedure Create_Ignore_Words
!
End Submodule create_ignore_words_smod
