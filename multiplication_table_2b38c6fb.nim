proc padLeft(s: string, width: int): string =
  ## Pads a string with spaces on the left to make it a certain width
  if s.len >= width:
    return s
  else:
    result = ""
    for i in 1..(width - s.len):
      result.add(' ')
    result.add(s)

proc printMultiplicationTable(n: int) =
  ## Prints a multiplication table of size n x n
  # Print the header
  stdout.write("   |")
  for i in 1..n:
    stdout.write(" " & padLeft($i, 4))
  stdout.write("\n")
  
  # Print separator
  stdout.write("---|")
  for i in 1..n:
    stdout.write("----")
  stdout.write("\n")
  
  # Print the table
  for i in 1..n:
    stdout.write(padLeft($i, 3) & "|")
    for j in 1..n:
      stdout.write(" " & padLeft($((i * j)), 4))
    stdout.write("\n")

# Example usage
printMultiplicationTable(10)