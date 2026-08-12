Submodule ( breakup_xml_data_mod ) write_suffix_smod
!
  Implicit None
!
Contains
!
  Module Procedure Write_Suffix
!
     Write ( unit=LU, fmt='(a)' ) "</feed>"
!
     Success = .true.
!
  End    Procedure Write_Suffix
!
End Submodule write_suffix_smod
