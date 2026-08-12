Submodule ( breakup_xml_data_mod ) read_entries_smod
!
  Implicit None
!
Contains
!
  Module Procedure Read_Entries
!
     Integer(KIND=ikind) :: id, entry
     Character(LEN=1024) :: line
!
     Allocate ( BXD%Times               ( BXD%Number_IDs ) )
     Allocate ( BXD%From_Subjects       ( BXD%Number_IDs ) )
     Allocate ( BXD%From_Subject_Values ( BXD%Number_IDs ) )
     Allocate ( BXD%Label_Values        ( BXD%Number_IDs ) )
!
!
A:   Do id = 1, BXD%Number_IDs
!
B:      Do
!
           Read ( unit=LU, fmt='(a)' ) line
!
           If ( index ( line, '<entry>' ) .ne. 0 ) Then
!
              If ( .not. BXD%Get_Time ( LU, id ) ) Then
                 Write ( *, '(a,i10)' ) 'Read_Entries: getting the time value failed for id = ', id
                 Success = .false.
                 Return
              End If
!
              If ( .not. BXD%Get_From_Subject_and_Value ( LU, id ) ) Then
                 Write ( *, '(a,i10)' ) 'Read_Entries: getting the From/Subject and value failed for id = ', id
                 Success = .false.
                 Return
              End If
!
              If ( .not. BXD%Get_Label_Value ( LU, id ) ) Then
                 Write ( *, '(a,i10)' ) 'Read_Entries: getting the label value failed for id = ', id
                 Success = .false.
                 Return
              End If
!
              Write ( *, '(a,i10,8a)' ) 'Read_Entries: ', id, ' Time = ',        trim(BXD%Times(id)), &
                                                              ' From_Subject: ',      BXD%From_Subjects      (id) (1: 7), &
                                                              ' Value: ',             BXD%From_Subject_Values(id) (1:40), &
                                                              ' Label_Value: ',       BXD%Label_Values       (id) (1:40)
!
              Exit B
!
           Else If ( index ( line, '</entry>' ) .ne. 0 ) Then
!
              Cycle B
!
           End If
!
        End Do B
!
     End Do A
!
     Success = .true.
!
  End    Procedure Read_Entries
!
End Submodule read_entries_smod
