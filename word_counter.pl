#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Sample text to analyze - in a real scenario, this could come from a file or input
my $text = "Perl is a powerful programming language. Perl is widely used for text processing and system administration. Many developers love Perl for its flexibility.";

# Create a hash to store word counts
my %word_count;

# Convert text to lowercase and split into words
# Using regex to match word characters (letters, digits, underscore)
$text = lc($text);
my @words = ($text =~ /\b\w+\b/g);

# Count occurrences of each word
foreach my $word (@words) {
    $word_count{$word}++;
}

# Create a temporary file with a random name
my ($fh, $filename) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);
print "Saving word counts to: $filename\n";

# Write the word counts to the file
foreach my $word (sort keys %word_count) {
    print $fh "$word: $word_count{$word}\n";
}

close($fh);

print "Word counting completed and saved to $filename\n";

# Print results to console as well
print "\nWord counts:\n";
foreach my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}