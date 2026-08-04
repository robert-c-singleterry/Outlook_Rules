Program outlook_rules
!
  Use kind_parameters_mod
  Use command_line_argument_data_mod
!
  Use outlook_rules_data_mod
!
  Implicit None
!
  Integer(KIND=ikind)         :: LU
  Character(LEN=1024)         :: FILE = 'Data/outlook_rules.rwz'
  Logical                     :: debug = .true., write = .true.
  Type ( Outlook_Rules_Data ) :: ORD
!
  Open ( newunit=LU, file=FILE, status='old' )
  If ( .not. ORD%Create_Single_String ( LU, debug ) ) Then
     Error Stop "Create_Single_String failed"
  End If
  Close ( unit=LU )
!
  If ( .not. ORD%Create_Words ( debug ) ) Then
     Error Stop "Create_Words failed"
  End If
!
  If ( .not. ORD%Create_Ignore_Words ( debug ) ) Then
     Error Stop "Create_Ignore_Words failed"
  End If
!
  If ( .not. ORD%Tag_Junk_Words ( debug ) ) Then
     Error Stop "Tag_Junk_Words failed"
  End If
!
  If ( .not. ORD%Tag_Label_Words ( debug ) ) Then
     Error Stop "Tag_Label_Words failed"
  End If
!
  If ( .not. ORD%Create_Out_Words ( debug ) ) Then
     Error Stop "Create_Out_Words failed"
  End If
!
  If ( .not. ORD%Tag_Out_Words ( debug ) ) Then
     Error Stop "Tag_Out_Words failed"
  End If
!
  If ( .not. ORD%Write_Folders ( debug, write ) ) Then
     Error Stop "Write_Folders failed"
  End If
!
End Program outlook_rules
