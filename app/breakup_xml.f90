Program breakup_xml
!
  Use kind_parameters_mod
  Use command_line_argument_data_mod
!
  Use breakup_xml_data_mod
!
  Implicit None
!
  Integer(KIND=ikind)                 :: Number_per_File
  Character(LEN=1024)                 :: FILE, CNF
!
  Type ( Breakup_XML_Data )           :: BXD
  Type ( Command_Line_Argument_Data ) :: CLAD
!
  If ( CLAD%Command_Line_Argument ( 1, FILE ) ) Then
     Write ( *, '(a)' ) 'First Argument read failed'
     Write ( *, '(a)' ) '   % breakup_xml <input file name> <number per output file>'
     Error Stop "Program Aborted"
  Else
     If ( CLAD%get_LEN() .eq. 0 ) Then
        Write ( *, '(a)' ) 'First Argument of zero length'
        Write ( *, '(a)' ) '   % breakup_xml <input file name> <number per output file>'
        Error Stop "Program Aborted"
     End If
  End If
!
  If ( CLAD%Command_Line_Argument ( 2, CNF ) ) Then
     Write ( *, '(a)' ) 'Second argument read failed'
     Write ( *, '(a)' ) '   % breakup_xml <input file name> <number per output file>'
     Error Stop "Program Aborted"
  Else
     If ( CLAD%get_LEN() .eq. 0 ) Then
        Write ( *, '(a)' ) 'Second Argument of zero length'
        Write ( *, '(a)' ) '   % breakup_xml <input file name> <number per output file>'
        Error Stop "Program Aborted"
     Else
        Read ( CNF, '(i10)' ) Number_per_File
     End If
  End If
!
  Write ( *, '(2a)'     ) 'Reading file ', trim(FILE)
  Write ( *, '(a,i4,a)' ) 'Writing files with ', Number_per_File, ' per file'
!
  If ( .not. BXD%Read_File ( FILE ) ) Then
     Write ( *, '(a)' ) 'Read_File failed'
     Error Stop "Program Aborted"
  End If
!
  If ( .not. BXD%Write_Files ( Number_per_File ) ) Then
     Write ( *, '(a)' ) 'Write_File failed'
     Error Stop "Program Aborted"
  End If
!
End Program breakup_xml
