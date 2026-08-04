Submodule ( gmail_filters_data_mod ) create_filters_smod
!
  Implicit None
!
Contains
!
  Module Procedure Create_Filters
!
     Success = .true.
!
     If ( .not. GFD%Read_Labels ( Label_File ) ) Then
        Write ( *, '(a)' ) 'Create_Filters: Read_Label failed'
        Success = .false.
        Return
     End If
!
     If ( .not. GFD%Read_Filters ( Filter_File ) ) Then
        Write ( *, '(a)' ) 'Create_Filters: Read_Filter failed'
        Success = .false.
        Return
     End If
!
     If ( .not. GFD%Read_From_Subjects ( ) ) Then
        Write ( *, '(a)' ) 'Create_Filters: Read_From_Subjects failed'
        Success = .false.
        Return
     End If
!
     If ( .not. GFD%Write_Filters ( ) ) Then
        Write ( *, '(a)' ) 'Create_Filters: Write_Filters failed'
        Success = .false.
        Return
     End If
!
  End    Procedure Create_Filters
!
End Submodule create_filters_smod
