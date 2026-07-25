Submodule ( outlook_rules_data_mod ) create_out_words_smod
!
  Implicit None
!
Contains
!
  Module Procedure Create_Out_Words
!
     Use string_data_mod
!
     Integer(KIND=ikind)        :: word, oword
     Logical                    :: debug_flag
     Type ( String_Data )       :: SD
!
     If ( Present(debug) ) Then
        debug_flag = debug
     Else
        debug_flag = .false.
     End If
!
     ORD%Number_Out_Words = 0
!
     Do word = 1, ORD%Number_Words
        If ( ORD%Junk(word) ) Then
           Cycle
        Else
           ORD%Number_Out_Words = ORD%Number_Out_Words + 1
        End If
     End Do
!
     Allocate ( ORD%Out_Words        (ORD%Number_Out_Words)                 )
     Allocate ( ORD%Out_Words_2_Words(ORD%Number_Out_Words), source=0_ikind )
     Allocate ( ORD%Words_2_Out_Words(ORD%Number_Words    ), source=0_ikind )
!
     oword = 0
     Do word = 1, ORD%Number_Words
        If ( .not. ORD%Junk(word) ) Then
           oword = oword + 1
           ORD%Out_Words(oword)         = ORD%Words(word)
           ORD%Out_Words_2_Words(oword) =  word
           ORD%Words_2_Out_Words( word) = oword
        End If
     End Do
!
     If ( debug_flag ) Then
        Write ( *, '(//,a,i10)' ) 'DEBUG: Number of output words: ', ORD%Number_Out_Words
        Do oword = 1, ORD%Number_Out_Words
           Write ( *, '(3(a,i10),2a)' ) 'DEBUG: ', oword, ' Word Index ', ORD%Out_Words_2_Words(oword), ' Out Word Index ', ORD%Words_2_Out_Words(ORD%Out_Words_2_Words(oword)), ' Output Word ', trim(ORD%Out_Words(oword))
        End Do
        Write ( *, '(//,a,i10)' ) 'DEBUG: Word index for Labels=T'
        Do word = 1, ORD%Number_Words
           If ( ORD%Label(word) ) Then
              Write ( *, '(2(a,i10),2a)' ) 'DEBUG: ', word, ' Out Word Index for Labels=T ', ORD%Words_2_Out_Words(word), ' Word ', trim(ORD%Words(word))
           End If
        End Do
     End If
!
  End    Procedure Create_Out_Words
!
End Submodule create_out_words_smod
