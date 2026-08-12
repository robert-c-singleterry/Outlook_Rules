Submodule ( breakup_xml_data_mod ) read_ids_smod
!
  Implicit None
!
Contains
!
  Module Procedure Read_IDs
!
     Read ( unit=LU, fmt='(a)' ) BXD%line
     If ( (index(trim(BXD%line),'<id>')) .eq. 0 ) Then
        Write (*,'(a)') 'Read_IDs: line is not the <id> line'
        Success = .false.
        Return
     End If
     If ( (index(trim(BXD%line),'</id>')) .eq. 0 ) Then
        Write (*,'(a,i10)') 'Read_IDs: line does not contain the </id> marker and is not long enough at ', Line_Length
        Success = .false.
        Return
     End If
!
     If ( .not. BXD%Get_IDs () ) Then
        Write (*,'(a,i10)') 'Read_IDs: Get_IDs failed'
        Success = .false.
     Else
        Write ( *, '(a,i10)' ) 'Read_IDs: The number of IDs is ', BXD%Number_IDs
        Success = .true.
     End If
!
     Return
!
1    Continue
!
     Write ( *, '(a)' ) 'Read_IDs: File was empty'
     Success = .false.
!
  End    Procedure Read_IDs
!
End Submodule read_ids_smod
