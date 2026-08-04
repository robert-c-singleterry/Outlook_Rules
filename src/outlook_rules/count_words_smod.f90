Submodule ( outlook_rules_data_mod ) count_words_smod
!
  Implicit None
!
Contains
!
  Module Procedure Count_Words
!
     Integer(KIND=ikind) :: i, iletter, cnt
     Character(LEN=1)    :: letter
     Logical             :: debug_flag
!
     If ( Present(debug) ) Then
        debug_flag = debug
     Else
        debug_flag = .false.
     End If
!
     number_words = 1
!
     cnt = 1
     Do i = 1, len_trim(ORD%Line)
!
        letter  = ORD%Line(i:i)
        iletter = ichar(letter)
        If ( ( iletter .ge. 32 )  .and.  ( iletter .le. 126 ) ) Then
           If ( cnt .gt. 2 ) Then
              number_words = number_words + 1
           End If
           cnt = 1
        Else
           cnt = cnt + 1
        End If
!
     End Do
!
     If ( debug_flag ) Then
        Write ( *, '(//,a,i10)' ) 'DEBUG: Number of words: ', ORD%Number_Words
     End If
!
  End    Procedure Count_Words
!
End Submodule count_words_smod
