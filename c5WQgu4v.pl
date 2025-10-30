#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Main script
my $log_file = $ARGV[0];
if (!$log_file) {
    print "Usage: $0 <log_file>\n";
    exit 1;
}

# Check if log file exists
if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Count errors in log file
my %error_counts;
my $total_lines = 0;
my $error_lines = 0;

open(my $fh, '<', $log_file) or die "Cannot open '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    $total_lines++;
    
    # Look for common error patterns (case-insensitive)
    if ($line =~ /error|exception|fatal|critical|warning|fail|critical/i) {
        $error_lines++;
        
        # Extract the error type
        if ($line =~ /(error|exception|fatal|critical|warning|fail)/i) {
            my $error_type = lc($1);
            $error_counts{$error_type}++;
        } else {
            $error_counts{"other"}++;
        }
    }
}

close($fh);

# Print results
print "Log file analysis for: $log_file\n";
print "Total lines: $total_lines\n";
print "Error lines: $error_lines\n";
print "\nError type breakdown:\n";
foreach my $error_type (sort keys %error_counts) {
    print "$error_type: $error_counts{$error_type}\n";
}

# Generate a random filename for the output script
my $random_filename = generate_random_filename();
print "\nSaving this script to: $random_filename\n";

# Get the current script content and write it to the random file
my $script_path = __FILE__;
open(my $input_fh, '<', $script_path) or die "Cannot open script file: $!";
open(my $output_fh, '>', $random_filename) or die "Cannot create output file: $!";

while (my $line = <$input_fh>) {
    print $output_fh $line;
}

close($input_fh);
close($output_fh);

print "Script successfully saved to $random_filename\n";