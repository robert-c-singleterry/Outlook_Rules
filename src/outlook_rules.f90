module outlook_rules
  implicit none
  private

  public :: say_hello
contains
  subroutine say_hello
    print *, "Hello, outlook_rules!"
  end subroutine say_hello
end module outlook_rules
