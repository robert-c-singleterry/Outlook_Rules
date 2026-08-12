Submodule ( breakup_xml_data_mod ) get_from_subject_and_value_smod
!
  Implicit None
!
Contains
!
  Module Procedure Get_From_Subject_and_Value
!
     Integer(KIND=ikind) :: FS_start, FS_end, FSV_start, FSV_end
     Character(LEN=1024) :: line
!
     Do
!
        Read ( unit=LU, fmt='(a)' ) line
        If ( index ( trim(line), '<apps:property name=' ) .ne. 0 ) Then
!
           FS_start = index ( trim(line), 'name', .true.  ) + 6
           If ( line(FS_start:FS_start) .eq. 'f' ) Then
              FS_end   = FS_start + 3
           Else
              FS_end   = FS_start + 6
           End If
           BXD%From_Subjects(id) = line ( FS_start : FS_end )
!
           FSV_start = index ( trim(line), 'value', .true.  ) + 7
           FSV_end   = index ( trim(line), '/>',    .false. ) - 2
           BXD%From_Subject_Values(id) = line ( FSV_start : FSV_end )
!
           Exit
!
        Else
           Cycle
        End If
!
     End Do
!
  End    Procedure Get_From_Subject_and_Value
!
End Submodule get_from_subject_and_value_smod
