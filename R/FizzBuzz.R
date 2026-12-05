#' FizzBuzz.
#'
#' This function takes in an integer number and determines
#' whether the number is divisible by 3, 5, or both.
#'
#' @param n An integer number
#' @return A vector of length n with the numbers 1 to n, but with multiples of 3 replaced by "Fizz", multiples of 5 replaced by "Buzz", and multiples of both 3 and 5 replaced by "Fizz-Buzz".
#' @examples
#' FizzBuzz(15)
#' FizzBuzz(4)
#' @export
FizzBuzz <- function(n)
{
  if(is.infinite(n)){
    stop('input must be a finite number')
  }

  if(n < 1){
    stop('input must be greater than 0')
  }

  output <- 1:n
  return_output <- 1:n

  class(output)
  for(i in output){

    if((output[i] %% 3) == 0 & (output[i] %% 5) == 0) {return_output[i] <- 'Fizz-Buzz'}
    if((output[i] %% 3) == 0 & (output[i] %% 5) != 0) {return_output[i] <- 'Fizz'}
    if((output[i] %% 3) != 0 & (output[i] %% 5) == 0) {return_output[i] <- 'Buzz'}

  }

  return(return_output)
}
