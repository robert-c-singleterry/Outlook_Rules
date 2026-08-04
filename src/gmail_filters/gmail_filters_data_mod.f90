Module gmail_filters_data_mod
!
  Use kind_parameters_mod
!
  Implicit None
!
  Private
  Public :: GMAIL_Filters_Data
!
  Integer, Parameter :: Label_Length=1024, Filter_Line_Length=1024, From_Subject_Line_Length=1024, File_Substitute=4, Filter_Substitute=4
  Character(LEN=1), Dimension(File_Substitute) :: Subt = [ '_', '#', ','     , '%' ], &
                                                  Look = [ ' ', '&', char(39), '/' ]
!
  Type From_Subject_data
     Integer(KIND=ikind)                                                :: Number_From_Subjects
     Character(LEN=From_Subject_Line_Length), Allocatable, Dimension(:) :: From_Subjects
     Logical,                                 Allocatable, Dimension(:) :: From
  End type From_Subject_data
!
!
  Type GMAIL_Filters_Data
     Private
     Integer(KIND=ikind)                                          :: Number_Labels, Number_Filter_Lines
     Integer(KIND=ikind)                                          :: Entry_Start_Line, Entry_End_Line
     Integer(KIND=ikind),               Allocatable, Dimension(:) :: Substitute_Lines
     Character(LEN=Label_Length),       Allocatable, Dimension(:) :: Labels
     Character(LEN=Filter_Line_Length), Allocatable, Dimension(:) :: Filters
     Type ( From_Subject_Data ),        Allocatable, Dimension(:) :: FSD
  Contains
     Procedure, Public  :: Create_Filters
     Procedure, Private :: Read_Labels, Read_Filters, Create_File_Name, Read_From_Subjects, Create_Label_Convert, Write_Filters
  End Type GMAIL_Filters_Data
!
  Interface
!
     Module Function Create_Filters ( GFD, Label_File, Filter_File ) Result ( Success )
       Implicit None
       Class ( GMAIL_Filters_Data ), Intent (inout) :: GFD
       Character(LEN=*),             Intent (in)    :: Label_File, Filter_File
       Logical                                      :: Success
     End Function Create_Filters
!
     Module Function Read_Labels ( GFD, FILE ) Result ( Success )
       Implicit None
       Class ( GMAIL_Filters_Data ), Intent (inout) :: GFD
       Character(LEN=*),             Intent (in)    :: FILE
       Logical                                      :: Success
     End Function Read_Labels
!
     Module Function Read_Filters ( GFD, FILE ) Result ( Success )
       Implicit None
       Class ( GMAIL_Filters_Data ), Intent (inout) :: GFD
       Character(LEN=*),             Intent (in)    :: FILE
       Logical                                      :: Success
     End Function Read_Filters
!
     Module Function Create_File_Name ( GFD, label, ext ) Result ( FILE )
       Implicit None
       Class ( GMAIL_Filters_Data ), Intent (inout) :: GFD
       Integer(KIND=ikind),          Intent (in)    :: label
       Character(LEN=3),             Intent (in)    :: ext
       Character(LEN=Label_Length)                  :: FILE
     End Function Create_File_Name
!
     Module Function Read_From_Subjects ( GFD ) Result ( Success )
       Implicit None
       Class ( GMAIL_Filters_Data ), Intent (inout) :: GFD
       Logical                                      :: Success
     End Function Read_From_Subjects
!
     Module Function Create_Label_Convert ( GFD, N ) Result ( ans )
       Implicit None
       Class ( GMAIL_Filters_Data ), Intent (inout) :: GFD
       Integer(KIND=ikind),          Intent (in)    :: N
       Integer(KIND=ikind)                          :: ans
     End Function Create_Label_Convert
!
     Module Function Write_Filters ( GFD ) Result ( Success )
       Implicit None
       Class ( GMAIL_Filters_Data ), Intent (inout) :: GFD
       Logical                                      :: Success
     End Function Write_Filters
!
  End Interface
!
End Module gmail_filters_data_mod
