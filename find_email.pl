#!/usr/bin/perl
use strict;
use warnings;
use feature 'say';

# Sample text containing an email
my $text = "Please contact us at support\@example.com for more information.";

# Regular expression to find email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Find all email addresses in the text
my @emails = $text =~ /($email_regex)/g;

# Print found emails
if (@emails) {
    say "Found emails: ";
    foreach my $email (@emails) {
        say "- $email";
    }
} else {
    say "No emails found.";
}