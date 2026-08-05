Submodule ( gmail_filters_data_mod ) read_from_subjects_smod
!
  Implicit None
!
Contains
!
  Module Procedure Read_From_Subjects
!
     Integer(KIND=ikind)         :: LU, label, letter, i
!
! Loop over the number of labels 
!
     Success = .true.
!
!****************************************************************************************************
! Initialize Memory
!****************************************************************************************************
!
     Allocate ( GFD%FSD(GFD%Number_Labels) )
!
! Loop over the number of labels 
!
     Do label = 1, GFD%Number_Labels
!
! Open the file associated with the label
!
        Open ( newunit=LU, file=GFD%Create_File_Name(label,'dat'), status='old' )
!
! Ignore the first line
!
        Read ( unit=LU, fmt='(a)' )
!
! Count the number of lines in the file
!
        GFD%FSD(label)%Number_From_Subjects = 0
        Do
           Read ( unit=LU, fmt='(a)', end=1 )
           GFD%FSD(label)%Number_From_Subjects = GFD%FSD(label)%Number_From_Subjects + 1
        End Do
!
1       Continue
        Close ( unit=LU )
!
        Allocate ( GFD%FSD(label)%From_Subjects(GFD%FSD(label)%Number_From_Subjects)                )
        Allocate ( GFD%FSD(label)%From         (GFD%FSD(label)%Number_From_Subjects), source=.true. )
!
     End Do
!
!****************************************************************************************************
! Read each labels from/subject tag
!****************************************************************************************************
! Loop over all labels
!
     Do label = 1, GFD%Number_Labels
!
! Open the the filer associated with the label
!
        Open ( newunit=LU, file=GFD%Create_File_Name(label,'dat'), status='old' )
!
! Ignore the first line
!
        Read ( unit=LU, fmt='(a)' )
!
! Read the line and determine if from or subject (' ' or '[' )
!  if first character is '!', '&', or ''', then eliminate it
!
        Do i = 1, GFD%FSD(label)%Number_From_Subjects
           Read ( unit=LU, fmt='(a)' ) GFD%FSD(label)%From_Subjects(i)
           If ( index ( trim(GFD%FSD(label)%From_Subjects(i)), char(32) ) .gt. 0 ) Then
              GFD%FSD(label)%From(i) = .false.
           End If
           If ( index ( trim(GFD%FSD(label)%From_Subjects(i)), '[' ) .gt. 0 ) Then
              GFD%FSD(label)%From(i) = .false.
           End If
           If ( index ( trim(GFD%FSD(label)%From_Subjects(i)), '&' ) .eq. 1 ) Then
              GFD%FSD(label)%From_Subjects(i) = GFD%FSD(label)%From_Subjects(i)(2:)
           End If
           If ( index ( trim(GFD%FSD(label)%From_Subjects(i)), '!' ) .eq. 1 ) Then
              GFD%FSD(label)%From_Subjects(i) = GFD%FSD(label)%From_Subjects(i)(2:)
           End If
           If ( index ( trim(GFD%FSD(label)%From_Subjects(i)), char(39) ) .eq. 1 ) Then
              GFD%FSD(label)%From_Subjects(i) = GFD%FSD(label)%From_Subjects(i)(2:)
           End If
        End Do
!
! Close the file
!
        Close ( unit=LU )
!
     End Do
!
  End    Procedure Read_From_Subjects
!
End Submodule read_from_subjects_smod
