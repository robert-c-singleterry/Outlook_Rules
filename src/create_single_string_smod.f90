Submodule ( outlook_rules_data_mod ) create_single_string_smod
!
  Implicit None
!
Contains
!
  Module Procedure Create_Single_String
!
     Integer(KIND=ikind)            :: start_line, end_line, iletter, let, i
     Character(LEN=1)               :: letter
     Character(LEN=Read_Length)     :: Read_Line
     Logical                        :: debug_flag
!
     If ( Present(debug) ) Then
        debug_flag = debug
     Else
        debug_flag = .false.
     End If
!
     Success = .true.
!
     ORD%Line = ''
!
     If ( debug_flag ) Then
        Write ( *, '(//,a)' ) 'DEBUG: Creating a single string'
     End If
!
     Do
!
        Read ( unit=LU, fmt='(a)', end=1 ) Read_Line
        If ( len_trim(Read_Line) .eq. Read_Length ) Then
           Write (*,'(a,i10)') 'Read_Length is not large enough at ', Read_Length
           Error Stop "Program abort in Create_Single_String"
        End If
!
        start_line = len_trim(ORD%Line) + 1
        end_line   = len_trim(Read_Line) + start_line + 2
!
        If ( end_line .gt. String_Length ) Then
           Write (*,'(a,i10)') 'String_Length is not large enough at ', String_Length
           Error Stop "Program abort in Create_Single_String"
        End If
!
        ORD%Line(start_line:end_line) = Read_Line(1:len_trim(Read_Line)) // char(0) // char(0) // char(0)
!
        If ( debug_flag ) Then
           Write ( *, '(3(a,i10))' ) 'DEBUG: Storing ', len_trim(Read_Line), ' in ORD%Line from ', start_line, ' to ', end_line
        End If
!
     End Do
!
1    Continue
!
     let = 0
     Do i = 1, len_trim(ORD%Line)
!
        letter = ORD%Line(i:i)
        iletter = ichar(letter)
!
        If ( ( iletter .ge. 32 )  .and.  ( iletter .le. 126 ) ) Then
           let = let + 1
           ORD%ASCII_Line(let:let) = letter
        End If
!        
     End Do
     ORD%Number_ASCII_Letters = let
!
     If ( debug_flag ) Then
        Write ( *, '(/,a,i10)' ) 'DEBUG: Number of ASCII Characters ', ORD%Number_ASCII_Letters
        Write ( *, '(100a1)' ) ( ORD%ASCII_Line(let:let), let=1,ORD%Number_ASCII_Letters )
     End If
!
  End Procedure Create_Single_String
!
End Submodule create_single_string_smod
