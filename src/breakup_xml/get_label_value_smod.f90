Submodule ( breakup_xml_data_mod ) get_label_value_smod
!
  Implicit None
!
Contains
!
  Module Procedure Get_Label_Value
!
     Integer(KIND=ikind) :: label_start, label_end
     Character(LEN=1024) :: line
!
     Do
!
        Read ( unit=LU, fmt='(a)' ) line
        If ( index ( trim(line), '<apps:property name=' ) .ne. 0 ) Then
           label_start = index ( trim(line), 'value', .true.  ) + 7
           label_end   = index ( trim(line), '/>',    .false. ) - 2
           BXD%Label_Values(id) = line ( label_start : label_end )
           Exit
        Else
           Cycle
        End If
!
     End Do
!
  End    Procedure Get_Label_Value
!
End Submodule get_label_value_smod
