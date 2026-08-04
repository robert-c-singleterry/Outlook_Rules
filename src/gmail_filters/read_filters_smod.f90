Submodule ( gmail_filters_data_mod ) read_filters_smod
!
  Implicit None
!
Contains
!
  Module Procedure Read_Filters
!
     Use string_data_mod
!
     Integer(KIND=ikind)  :: LU, line, letter, substitute
     Type ( String_Data ) :: SD
!
     Success = .true.
!
     Open ( newunit=LU, file=FILE, status='old' )
!
     GFD%Number_Filter_Lines = 0
     Do
        Read ( unit=LU, fmt=*, end=1 )
        GFD%Number_Filter_Lines = GFD%Number_Filter_Lines + 1
     End Do
!
1    Continue
     Rewind ( unit=LU )
!
     Allocate ( GFD%Filters(GFD%Number_Filter_Lines) )
     Allocate ( GFD%Substitute_Lines(Filter_Substitute) )
!
     substitute = 1
!
A:   Do line = 1, GFD%Number_Filter_Lines
!
        Read ( unit=LU, fmt='(a)' ) GFD%Filters(line)
!
B:      Do letter = 1, len_trim(GFD%Filters(line))
!
           If ( GFD%Filters(line)(letter:letter) .eq. '<' ) Then
              If ( SD%String_Compare ( GFD%Filters(line)(letter:letter+6), '<entry>' ) ) Then
                 GFD%Entry_Start_Line = line
                 Exit B
              End If
              If ( SD%String_Compare ( GFD%Filters(line)(letter:letter+7), '</entry>' ) ) Then
                 GFD%Entry_End_Line = line
                 Exit B
              End If
           End If
!
           If ( GFD%Filters(line)(letter:letter) .eq. '{' ) Then
              GFD%Substitute_Lines(substitute) = line
              substitute = substitute + 1
              Exit B
           End If
!
        End Do B
!
     End Do A
!
  End    Procedure Read_Filters
!
End Submodule read_filters_smod
