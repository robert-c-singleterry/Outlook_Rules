Submodule ( gmail_filters_data_mod ) write_filters_smod
!
  Implicit None
!
Contains
!
  Module Procedure Write_Filters
!
     Integer(KIND=ikind)   :: LU, LUR, label, line, id, label_convert, first_index, last_index, first, last
     Character(LEN=1024)   :: cnum
     Character(LEN=102400) :: cline
!
     Success = .true.
!
! Find label factor
!
     Open ( newunit=LUR, file='rejects.out', status='replace' )
!
! Find label factor
!
     label_convert = GFD%Create_Label_Convert ( maxval ( GFD%FSD(:)%Number_From_Subjects ) )
!
! Loop over all labels
!
     Do label = 1, GFD%Number_Labels
!
! Output to the user
!
        Write ( *, '(4a)' ) 'Writing file = ', trim(GFD%Create_File_Name(label,'xml')), ' for folder ', trim(GFD%Labels(label))
!
! Open the xml output file
!
        Open ( newunit=LU, file=GFD%Create_File_Name(label,'xml'), status='replace' )
!
! Write the first constant lines (line=1 to line before {1}
!
        Do line = 1, GFD%Substitute_Lines(1)-1
           Write ( unit=LU, fmt='(a)' ) trim(GFD%Filters(line))
        End Do
!
! Write the {1} - IDs - line
!
        cline=''
        Do id = 1, GFD%FSD(label)%Number_From_Subjects
           Write ( cnum, '(i5)' ) label * label_convert + id
           cline = trim(cline) // trim(cnum)
           If ( id .lt. GFD%FSD(label)%Number_From_Subjects ) Then
              cline = trim(cline) // ','
           End If
        End Do
        line        = GFD%Substitute_Lines(1)
        first_index = index ( GFD%Filters(line), '{' ) - 1
        last_index  = index ( GFD%Filters(line), '}' ) + 1
        first       = 1
        last        = len_trim(GFD%Filters(line))
        cline       = GFD%Filters(line)(first:first_index) // trim(cline) // GFD%Filters(line)(last_index:last)
        Write ( unit=LU, fmt='(a)' ) trim(cline)
!
! Write the second constant lines line after {1} to line before <entry>
!
        Do line = GFD%Substitute_Lines(1)+1, GFD%Entry_Start_Line-1
           Write ( unit=LU, fmt='(a)' ) trim(GFD%Filters(line))
        End Do
!
! Loop over the number of From/Subjects
!
        Do id = 1, GFD%FSD(label)%Number_From_Subjects
!
! Write to rejects if .not. From
!
           If ( GFD%FSD(label)%From(id) ) Then
!
! Write <entry> to {2}-1
!
              Do line = GFD%Entry_Start_Line, GFD%Substitute_Lines(2)-1
                 Write ( unit=LU, fmt='(a)' ) trim(GFD%Filters(line))
              End Do
!
! Write the {2} - id
!
              Write ( cnum, '(i5)' )  label * label_convert + id
              line        = GFD%Substitute_Lines(2)
              first_index = index ( GFD%Filters(line), '{' ) - 1
              last_index  = index ( GFD%Filters(line), '}' ) + 1
              first       = 1
              last        = len_trim(GFD%Filters(line))
              cline       = GFD%Filters(line)(first:first_index) // trim(cnum) // GFD%Filters(line)(last_index:last)
              Write ( unit=LU, fmt='(a)' ) trim(cline)
!
! Write {2}+1 to {3}-1
!
              Do line = GFD%Substitute_Lines(2)+1, GFD%Substitute_Lines(3)-1
                 Write ( unit=LU, fmt='(a)' ) trim(GFD%Filters(line))
              End Do
!
! Write {3}
!
              cnum = 'From'
              line = GFD%Substitute_Lines(3)
              first_index = index ( GFD%Filters(line), '{' ) - 1
              last_index  = index ( GFD%Filters(line), '}' ) + 1
              first       = 1
              last        = index ( GFD%Filters(line), '{', .true. ) - 1
              cline       = GFD%Filters(line)(first:first_index) // trim(cnum) // GFD%Filters(line)(last_index:last)
              last_index  = index ( GFD%Filters(line), '}', .true. ) + 1
              last        = len_trim(GFD%Filters(line))
              cline       = trim(cline) // trim(GFD%FSD(label)%From_Subjects(id)) // GFD%Filters(line)(last_index:last)
              Write ( unit=LU, fmt='(a)' ) trim(cline)
!
! Write {4}
!
              line        = GFD%Substitute_Lines(4)
              first_index = index ( GFD%Filters(line), '{' ) - 1
              last_index  = index ( GFD%Filters(line), '}' ) + 1
              first       = 1
              last        = len_trim(GFD%Filters(line))
              cline       = GFD%Filters(line)(first:first_index) // trim(GFD%Labels(label)) // GFD%Filters(line)(last_index:last)
              Write ( unit=LU, fmt='(a)' ) trim(cline)
!
! Write {4}+1 to </entry>
!
              Do line = GFD%Substitute_Lines(4)+1, GFD%Entry_End_Line
                 Write ( unit=LU, fmt='(a)' ) trim(GFD%Filters(line))
              End Do
!
! Write to rejects
!
           Else
              Write ( unit=LUR, fmt='(4a)' ) 'Label = ', trim(GFD%Labels(label)), ' for Subject = ', trim(GFD%FSD(label)%From_Subjects(id))
           End If
!
! End of loop over the number of From/Subjects
!
        End Do
!
! Write </enrty>+1 to GFD%Number_Filter_Lines
!
        Do line = GFD%Entry_End_Line+1, GFD%Number_Filter_Lines
           Write ( unit=LU, fmt='(a)' ) trim(GFD%Filters(line))
        End Do
!
! Close file
!
        Close ( unit=LU )
!
! End of loop over labels
!
     End Do
!
! Close rejects file
!
     Close ( unit=LUR )
!
  End    Procedure Write_Filters
!
End Submodule write_filters_smod
