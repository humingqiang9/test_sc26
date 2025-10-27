#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Sample text containing email addresses
my $text = <<'END_TEXT';
Contact us at support@example.com for more information.
You can also reach John at john.doe@company.org or
send feedback to feedback@my-website.net.
Additional contacts: admin@test-site.co.uk, user123@gmail.com
END_TEXT

print "Searching for email addresses in the following text:\n";
print "$text\n";
print "Found email addresses:\n";

# Find all email addresses in the text
my @emails = $text =~ /$email_regex/g;

foreach my $email (@emails) {
    print "  - $email\n";
}

# Example of finding emails in a file
print "\nYou can also use this script to search for emails in a file:\n";
print "perl $0 <filename>\n";

if (@ARGV) {
    my $filename = $ARGV[0];
    if (-e $filename) {
        open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";
        my $file_content = do { local $/; <$fh> };
        close($fh);
        
        my @file_emails = $file_content =~ /$email_regex/g;
        print "\nEmails found in $filename:\n";
        foreach my $email (@file_emails) {
            print "  - $email\n";
        }
    } else {
        print "\nFile $filename does not exist.\n";
    }
}