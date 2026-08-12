Module breakup_xml_data_mod
!
  Use kind_parameters_mod
!
  Private
  Public Breakup_XML_Data
!
  Integer(KIND=ikind), Parameter :: Line_Length=102400
!
  Type Breakup_XML_Data
     Character(LEN=Line_Length)                     :: line
     Integer(KIND=ikind)                            :: Number_IDs
     Character(LEN=1024), Allocatable, Dimension(:) :: IDs, Times, From_Subjects, From_Subject_Values, Label_Values
  Contains
!
     Procedure, Public  :: Read_File                           ! Calls Read_IDs and Read_Entries
!
     Procedure, Private :: Read_IDs                            ! Calls Get_IDs
     Procedure, Private :: Get_IDs                             ! Number_IDs, IDs
!
     Procedure, Private :: Read_Entries                        ! Calls Get_Time/From_Subject_and_Value/Label_Value
     Procedure, Private :: Get_Time                            ! Times
     Procedure, Private :: Get_From_Subject_and_Value          ! From_Subjects and From_Subjects_Values
     Procedure, Private :: Get_Label_Value                     ! Label_Values
!
     Procedure, Public  :: Write_Files
     Procedure, Private :: Write_IDs
     Procedure, Private :: Write_Last_IDs
     Procedure, Private :: Write_Entry
     Procedure, Private :: Write_Suffix
!
  End type Breakup_XML_Data
!
  Interface
!
     Module Function Read_File ( BXD, FILE ) Result ( Success )
       Implicit None
       Class ( Breakup_XML_Data ), Intent(inout) :: BXD
       Character(LEN=*),           Intent(in)    :: FILE
       Logical                                   :: Success
     End Function Read_File
!
     Module Function Read_IDs ( BXD, LU ) Result ( Success )
       Implicit None
       Class ( Breakup_XML_Data ), Intent(inout) :: BXD
       Integer(KIND=ikind),        Intent(in)    :: LU
       Logical                                   :: Success
     End Function Read_IDs
!
     Module Function Get_IDs ( BXD ) Result ( Success )
       Implicit None
       Class ( Breakup_XML_Data ), Intent(inout) :: BXD
       Logical                                   :: Success
     End Function Get_IDs
!
     Module Function Read_Entries ( BXD, LU ) Result ( Success )
       Implicit None
       Class ( Breakup_XML_Data ), Intent(inout) :: BXD
       Integer(KIND=ikind),        Intent(in)    :: LU
       Logical                                   :: Success
     End Function Read_Entries
!
     Module Function Get_Time ( BXD, LU, id ) Result ( Success )
       Implicit None
       Class ( Breakup_XML_Data ), Intent(inout) :: BXD
       Integer(KIND=ikind),        Intent(in)    :: LU, id
       Logical                                   :: Success
     End Function Get_Time
!
     Module Function Get_From_Subject_and_Value ( BXD, LU, id ) Result ( Success )
       Implicit None
       Class ( Breakup_XML_Data ), Intent(inout) :: BXD
       Integer(KIND=ikind),        Intent(in)    :: LU, id
       Logical                                   :: Success
     End Function Get_From_Subject_and_Value
!
     Module Function Get_Label_Value ( BXD, LU, id ) Result ( Success )
       Implicit None
       Class ( Breakup_XML_Data ), Intent(inout) :: BXD
       Integer(KIND=ikind),        Intent(in)    :: LU, id
       Logical                                   :: Success
     End Function Get_Label_Value
!
     Module Function Write_Files ( BXD, number_per_file ) Result ( Success )
       Implicit None
       Class ( Breakup_XML_Data ), Intent(inout) :: BXD
       Integer(KIND=ikind),        Intent(in)    :: number_per_file
       Logical                                   :: Success
     End Function Write_Files
!
     Module Function Write_IDs ( BXD, LU, number_per_file, offset ) Result ( Success )
       Implicit None
       Class ( Breakup_XML_Data ), Intent(inout) :: BXD
       Integer(KIND=ikind),        Intent(in)    :: LU, number_per_file, offset
       Logical                                   :: Success
     End Function Write_IDs
!
     Module Function Write_Last_IDs ( BXD, LU, start_id, end_id ) Result ( Success )
       Implicit None
       Class ( Breakup_XML_Data ), Intent(inout) :: BXD
       Integer(KIND=ikind),        Intent(in)    :: LU, start_id, end_id
       Logical                                   :: Success
     End Function Write_Last_IDs
!
     Module Function Write_Entry ( BXD, LU, data ) Result ( Success )
       Implicit None
       Class ( Breakup_XML_Data ), Intent(inout) :: BXD
       Integer(KIND=ikind),        Intent(in)    :: LU, data
       Logical                                   :: Success
     End Function Write_Entry
!
     Module Function Write_Suffix ( BXD, LU ) Result ( Success )
       Implicit None
       Class ( Breakup_XML_Data ), Intent(inout) :: BXD
       Integer(KIND=ikind),        Intent(in)    :: LU
       Logical                                   :: Success
     End Function Write_Suffix
!
  End Interface
!
End Module breakup_xml_data_mod
