#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Please contact us at support\@example.com or sales\@company.org for more information. You can also reach john.doe\@test.net";

# Find all email addresses using regex
my @emails = $text =~ /([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# Save emails to a file with a random name
my $random_name = "email_results_" . int(rand(10000)) . ".txt";
open(my $fh, '>', $random_name) or die "Could not open file '$random_name' $!";
print $fh "Found emails:\n";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close($fh);

print "\nEmails saved to: $random_name\n";