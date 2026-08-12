Submodule ( breakup_xml_data_mod ) get_time_smod
!
  Implicit None
!
Contains
!
  Module Procedure Get_Time
!
     Integer(KIND=ikind) :: time_start, time_end
     Character(LEN=1024) :: line
!
     Do
!
        Read ( unit=LU, fmt='(a)' ) line
        If ( index ( trim(line), '<updated>' ) .ne. 0 ) Then
           time_start = index ( trim(line), '2' )
           time_end   = index ( trim(line), 'Z' )
           BXD%Times(id) = line ( time_start : time_end )
           Success = .true.
           Exit
        Else
           Success = .false.
           Cycle
        End If
!
     End Do
!
  End    Procedure Get_Time
!
End Submodule get_time_smod
