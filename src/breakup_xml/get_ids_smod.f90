Submodule ( breakup_xml_data_mod ) get_ids_smod
!
  Implicit None
!
Contains
!
  Module Procedure Get_IDs
!
     Integer(KIND=ikind) :: i, id, z, id_start, id_end
!
     Success = .true.
!
     z = index ( trim(BXD%line), 'filters:' ) + 8
     If ( z .eq. 8 ) Then
        Write ( *, '(a)' ) 'Get_IDs: -filters:- is not found in BXD%line'
        Success = .false.
     End If
!
     BXD%Number_IDs = count ( [ (BXD%line(i:i), i=z,len_trim(BXD%line)) ] .eq. ',' ) + 1
!
     Write ( *, '(a,i10)' ) 'Get_IDs: Number_IDs = ', BXD%Number_IDs
!
     Allocate ( BXD%IDs(BXD%Number_IDs) )
!
     id_start = z
     Do id = 1, BXD%Number_IDs-1
!
        id_end = index ( BXD%line ( id_start : len_trim(BXD%line) ), ',' ) - 1 + id_start - 1
        BXD%IDs(id) = BXD%line ( id_start : id_end )
!
        Write ( *, '(a,i10,3a,i10,1x,i10)' ) 'Get_IDs: ', id, ' ID = ', trim(BXD%IDs(id)), ' start/end = ', id_start, id_end
!
        id_start = id_end + 2
!
     End Do
!
     id = BXD%Number_IDs
     id_end = index ( trim(BXD%line), '</id>' ) - 1
     BXD%IDs(id) = BXD%line ( id_start : id_end )
!
     Write ( *, '(a,i10,3a,i10,1x,i10)' ) 'Get_IDs: ', id, ' ID = ', trim(BXD%IDs(id)), ' start/end = ', id_start, id_end
!
  End    Procedure Get_IDs
!
End Submodule get_ids_smod
