def assert_equal(description, expected)
  if $stdout.tty?
    passed = "\e[32m"
    failed = "\e[31m"
    reset = "\e[0m"
  end

  actual = eval(description)
  color = passed if (expected == actual)
  color = failed if (expected != actual)
  message = "#{color}#{description}: expected #{expected.inspect}, got #{actual.inspect}#{reset}"
  if ARGV.include?('--test')
    puts message
  else
    raise message if (expected != actual)
  end
end

