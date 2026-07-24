Module outlook_rules_data_mod
!
  Use kind_parameters_mod
!
  Implicit None
!
  Private
  Public :: Outlook_Rules_Data
!
  Integer, Parameter :: Word_Length=1024, Read_Length = 10240, String_Length=1024000
!
!====================================================================================================
!====================================================================================================
! Data Type
!====================================================================================================
!====================================================================================================
!
  Type Outlook_Rules_Data
!
     Private
!
     Character(LEN=String_Length)                          :: Line, ASCII_Line
!
     Integer                                               :: Number_Words, Number_ASCII_Letters, Number_Junk_Words, Number_Out_Words
     Character(LEN=Word_Length), Allocatable, Dimension(:) :: Words, Junk_Words, Out_Words
     Logical,                    Allocatable, Dimension(:) :: Junk, Label
!
  Contains
!
     Procedure, Public  :: Create_Single_String
     Procedure, Public  :: Create_Words
     Procedure, Public  :: Tag_Junk_Words
     Procedure, Public  :: Tag_Label_Words
     Procedure, Public  :: Create_Out_Words
     Procedure, Public  :: Write_Folders
!
     Procedure, Private :: Count_Words
     Procedure, Private :: Create_Junk_Words
!
  End type Outlook_Rules_Data
!
!====================================================================================================
!====================================================================================================
! Interfaces
!====================================================================================================
!====================================================================================================
!
  Interface
!
!****************************************************************************************************
! Public
!****************************************************************************************************
!
     Module Function Create_Single_String ( ORD, LU, debug ) Result ( Success )
       Implicit None
       Class ( Outlook_Rules_Data ), Intent(out)   :: ORD
       Integer(KIND=ikind),          Intent(in)    :: LU
       Logical, Optional                           :: debug
       Logical                                     :: Success
     End Function Create_Single_String
!
     Module Function Create_Words ( ORD, debug ) Result ( Success )
       Implicit None
       Class ( Outlook_Rules_Data ), Intent(inout) :: ORD
       Logical, Optional                           :: debug
       Logical                                     :: Success
     End Function Create_Words
!
     Module Function Tag_Junk_Words ( ORD, debug ) Result ( Success )
       Implicit None
       Class ( Outlook_Rules_Data ), Intent(inout) :: ORD
       Logical, Optional                           :: debug
       Logical                                     :: Success
     End Function Tag_Junk_Words
!
     Module Function Tag_Label_Words ( ORD, debug ) Result ( Success )
       Implicit None
       Class ( Outlook_Rules_Data ), Intent(inout) :: ORD
       Logical, Optional                           :: debug
       Logical                                     :: Success
     End Function Tag_Label_Words
!
     Module Function Create_Out_Words ( ORD, debug ) Result ( Success )
       Implicit None
       Class ( Outlook_Rules_Data ), Intent(inout) :: ORD
       Logical, Optional                           :: debug
       Logical                                     :: Success
     End Function Create_Out_Words
!
     Module Function Write_Folders ( ORD, debug ) Result ( Success )
       Implicit None
       Class ( Outlook_Rules_Data ), Intent(inout) :: ORD
       Logical, Optional                           :: debug
       Logical                                     :: Success
     End Function Write_Folders
!
!****************************************************************************************************
! Private
!****************************************************************************************************
!
     Module Function Count_Words ( ORD, debug ) Result ( Number_Words )
       Implicit None
       Class ( Outlook_Rules_Data ), Intent(in) :: ORD
       Logical, Optional                        :: debug
       Integer(KIND=ikind)                      :: Number_Words
     End Function Count_Words
!
     Module Function Create_Junk_Words ( ORD, debug ) Result ( Success )
       Implicit None
       Class ( Outlook_Rules_Data ), Intent(inout) :: ORD
       Logical, Optional                           :: debug
       Logical                                     :: Success
     End Function Create_Junk_Words
!
  End Interface
!
!====================================================================================================
!====================================================================================================
! Junk words
!    Ignore all 1 character strings
!    Substitutions for multi-character strings are going to be needed for '(sub for !) and " (sub for $)
!====================================================================================================
!====================================================================================================
!
  Integer(KIND=ikind),        Parameter                               :: Number_Junk_Words=15
  Character(LEN=Word_Length), Parameter, Dimension(Number_Junk_Words) ::                                    &
       Junk_Words = [                                                                                       &
                      'z!'                                                                                , &  !   1
                      'CRuleElement'                                                                      , &  !   2
                      '#C:\Windows\media\Windows Notify.wav'                                              , &  !   3
                      '4uv'                                                                               , &  !   4
                      'MlOv'                                                                              , &  !   5
                      '+*V'                                                                               , &  !   6
                      'pstprx.dll'                                                                        , &  !   7
                      '/uPD'                                                                              , &  !   8
                      '}$IH'                                                                              , &  !   9
                      'O#*'                                                                               , &  !  10
                      '4vu'                                                                               , &  !  11
                      'P:'                                                                                , &  !  12
                      'Y%D'                                                                               , &  !  13
                      'ks'                                                                                , &  !  14
                      'C:\Users\Robert\AppData\Local\Microsoft\Outlook\robert.c.singleterry@gmail.com.ost'  &  !  15
                    ]
!
  Character(LEN=Word_Length), Parameter                               ::                                    &
       Label_Word = 'C:\Users\Robert\AppData\Local\Microsoft\Outlook\robert.c.singleterry@gmail.com.ost'
!
  Integer(KIND=ikind),        Parameter                               :: Number_Ignore_Words=4
  Character(LEN=Word_Length), Parameter, Dimension(Number_Ignore_Words) ::                                  &
       Ignore_Words = [                                                                                     &
                        'Progress report for Malikai S.'                                                  , &  !  1
                        ')Detailed attendance report for Malikai S.'                                      , &  !  2
                        '-Progress Report From Smithfield Middle School'                                  , &  !  3
                        '+Progress Report From Smithfield High School'                                      &  !  4
                      ]
!
End Module outlook_rules_data_mod
