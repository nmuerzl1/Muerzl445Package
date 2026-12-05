

# Add unit tests for testing that the length of the output is the same as the input n
test_that('length test', {

  expect_equal(length(FizzBuzz(10)), 10)
})

# additional tests
test_that('Raises negative input errors', {

  expect_error(FizzBuzz(-1))
})

test_that('Raises zero input errors', {

  expect_error(FizzBuzz(0))
})

test_that('Raises infinite input errors', {

  expect_error(FizzBuzz(Inf))
})
