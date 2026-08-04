Submodule ( outlook_rules_data_mod ) create_words_smod
!
  Implicit None
!
Contains
!
  Module Procedure Create_Words
!
     Integer(KIND=ikind)  :: i, word, cnt, iletter, iword, pos, ignore
     Character(LEN=1)     :: letter
     Logical              :: debug_flag
!
     If ( Present(debug) ) Then
        debug_flag = debug
     Else
        debug_flag = .false.
     End If
!
     Success = .true.
!
! Count the words to include Ignore words
!
     ORD%Number_Words = ORD%Count_Words ( )
!
! Allocate memory
!
     Allocate ( ORD%Words(ORD%Number_Words) )
     ORD%Words = ''
!
! Set constants and loop over all characters
!
     iword = 0
     cnt = 1
     Do i = 1, len_trim(ORD%Line)
!
! Set the letter and the ASCII code of the letter
!
        letter = ORD%Line(i:i)
        iletter = ichar(letter)
!
! If an ASCII character, attach letter to current word
!
        If ( ( iletter .ge. 32 )  .and.  ( iletter .le. 126 ) ) Then
           If ( cnt .gt. 2 ) Then
              pos = 1
              iword = iword + 1
           End If
           ORD%Words(iword)(pos:pos) = letter
           pos = pos + 1
           cnt = 1
!
! Not an ASCII character
!
        Else
           cnt = cnt + 1
        End If
!
! End of loop
!
     End Do
!
! Write out debug to exclude Ignore words
!
     If ( debug_flag ) Then
        Write ( *, '(//,a,i10)' ) 'DEBUG: Number of words ', ORD%Number_Words
        Do iword = 1, ORD%Number_Words
           Write ( *, '(a,i10,2a)' ) 'DEBUG: ', iword, ' Word ', trim(ORD%Words(iword))
        End Do
     End If
!
  End    Procedure Create_Words
!
End Submodule create_words_smod
