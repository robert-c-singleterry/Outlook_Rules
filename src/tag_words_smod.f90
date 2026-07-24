Submodule ( outlook_rules_data_mod ) tag_words_smod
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
              Write ( *, '(a,i10,a,2a)' ) 'DEBUG ', word, ' Flag Word ', trim(ORD%Words(word))
           End If
        End Do
     End If
!
  End    Procedure Tag_Junk_Words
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
! Set the first folder
!
     word = 1
     Do
        If ( .not. ORD%Junk(word) ) Then
           ORD%Label(word) = .true.
           If ( debug_flag ) Then
              Write ( *, '(/,2a)' ) 'DEBUG: Start folder name ', trim(ORD%Words(word))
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
           ORD%Label(word) = .true.
           If ( debug_flag ) Then
              Write ( *, '(/,2a)' ) 'DEBUG: Starting folder name ', trim(ORD%Words(word))
           End If
        Else
           word = word + 1
           If ( word .gt. ORD%Number_Words ) Exit
        End If
!
     End Do
!
  End    Procedure Tag_Label_Words
!
End Submodule tag_words_smod
