Program gmail_filters
!
  Use kind_parameters_mod
  Use command_line_argument_data_mod
!
  Use gmail_filters_data_mod
!
  Implicit None
!
  Character(LEN=1024)         :: Label_File  = 'Data/labels.dat'
  Character(LEN=1024)         :: Filter_File = 'Data/filter.dat'
  Type ( GMAIL_Filters_Data ) :: GFD
!
  If ( .not. GFD%Create_Filters ( Label_File, Filter_File ) ) Then
     Error Stop "Create_Filters failed"
  End If
!
End Program gmail_filters
