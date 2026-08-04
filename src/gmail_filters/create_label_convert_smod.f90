Submodule ( gmail_filters_data_mod ) create_label_convert_smod
!
  Implicit None
!
Contains
!
  Module Procedure Create_Label_Convert
     ans = int ( 10.0_rkind ** floor(log10(real(N)) + 1) )
  End    Procedure Create_Label_Convert
!
End Submodule create_label_convert_smod
