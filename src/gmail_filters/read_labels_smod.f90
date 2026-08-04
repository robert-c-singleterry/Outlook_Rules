Submodule ( gmail_filters_data_mod ) read_labels_smod
!
  Implicit None
!
Contains
!
  Module Procedure Read_Labels
!
     Integer(KIND=ikind) :: LU, label
!
     Success = .true.
!
     Open ( newunit=LU, file=FILE, status='old' )
!
     GFD%Number_Labels = 0
     Do
        Read ( unit=LU, fmt=*, end=1 )
        GFD%Number_Labels = GFD%Number_Labels + 1
     End Do
!
1    Continue
     Rewind ( unit=LU )
!
     Allocate ( GFD%Labels(GFD%Number_Labels) )
!
     Do label = 1, GFD%Number_Labels
        Read ( unit=LU, fmt='(a)' ) GFD%Labels(label)
     End Do
!
  End    Procedure Read_Labels
!
End Submodule read_labels_smod
