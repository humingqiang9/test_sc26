#!/usr/bin/perl
use strict;
use warnings;

# Function to find email addresses in a string using regex
sub find_emails {
    my ($text) = @_;
    my @emails = $text =~ /[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/g;
    return @emails;
}

# Example usage
my $sample_text = 'Contact us at support@example.com or sales@company.org. You can also reach john.doe+newsletter@gmail.com for more information.';

my @found_emails = find_emails($sample_text);

print "Found emails:\n";
foreach my $email (@found_emails) {
    print "$email\n";
}

# Example of reading from a file and finding emails
print "\nIf you want to search in a file, you can use:\n";
print "open(my \$fh, '<', 'input.txt') or die \"Could not open file\";\n";
print "my \$content = do { local \$/; <\$fh> };\n";
print "my \@file_emails = find_emails(\$content);\n";