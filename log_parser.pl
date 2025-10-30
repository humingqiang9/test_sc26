#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file> [error_pattern]\n";
    print "Example: $0 /path/to/logfile.txt\n";
    print "         $0 /path/to/logfile.txt \"ERROR|FATAL|CRITICAL\"\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || "ERROR";  # Default to "ERROR" if no pattern provided

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open '$log_file': $!";

my $line_number = 0;
my $error_count = 0;
my @error_lines = ();

print "Parsing log file: $log_file\n";
print "Looking for pattern: $error_pattern\n\n";

while (my $line = <$fh>) {
    $line_number++;
    chomp $line;
    
    # Check if the line matches the error pattern
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, {
            number => $line_number,
            content => $line
        };
        print "Error found at line $line_number: $line\n";
    }
}

close($fh);

print "\nTotal errors found: $error_count\n";

# Generate a random filename for the output
my $output_filename = generate_random_filename();
print "Saving results to: $output_filename\n";

# Write the results to the random-named .pl file
open(my $out_fh, '>', $output_filename) or die "Could not create '$output_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Generated log analysis results\n";
print $out_fh "# Log file analyzed: $log_file\n";
print $out_fh "# Error pattern: $error_pattern\n";
print $out_fh "# Total errors found: $error_count\n\n";

print $out_fh "my \$log_file_analyzed = '$log_file';\n";
print $out_fh "my \$error_pattern_used = '$error_pattern';\n";
print $out_fh "my \$total_errors = $error_count;\n\n";

print $out_fh "# Error details\n";
print $out_fh "my \@errors = (\n";
foreach my $error (@error_lines) {
    print $out_fh "    {\n";
    print $out_fh "        line_number => $error->{number},\n";
    print $out_fh "        content => q{$error->{content}},\n";
    print $out_fh "    },\n";
}
print $out_fh ");\n\n";

print $out_fh "# Function to display errors\n";
print $out_fh "sub display_errors {\n";
print $out_fh "    print \"Log Analysis Results:\\n\";\n";
print $out_fh "    print \"=====================\\n\";\n";
print $out_fh "    print \"Log file: \$log_file_analyzed\\n\";\n";
print $out_fh "    print \"Pattern: \$error_pattern_used\\n\";\n";
print $out_fh "    print \"Total errors: \$total_errors\\n\\n\";\n";
print $out_fh "    foreach my \$error (\@errors) {\n";
print $out_fh "        print \"Line \$error->{line_number}: \$error->{content}\\n\";\n";
print $out_fh "    }\n";
print $out_fh "}\n\n";

print $out_fh "# Call the function if this script is run directly\n";
print $out_fh "if (!caller) {\n";
print $out_fh "    display_errors();\n";
print $out_fh "}\n";

close($out_fh);

print "Results saved to $output_filename\n";
print "\nTo run the generated script: perl $output_filename\n";