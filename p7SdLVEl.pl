#!/usr/bin/perl
# Generated log analysis results
# Log file analyzed: /workspace/sample.log
# Error pattern: CRITICAL
# Total errors found: 1

my $log_file_analyzed = '/workspace/sample.log';
my $error_pattern_used = 'CRITICAL';
my $total_errors = 1;

# Error details
my @errors = (
    {
        line_number => 12,
        content => q{2023-10-01 10:00:15 CRITICAL System failure},
    },
);

# Function to display errors
sub display_errors {
    print "Log Analysis Results:\n";
    print "=====================\n";
    print "Log file: $log_file_analyzed\n";
    print "Pattern: $error_pattern_used\n";
    print "Total errors: $total_errors\n\n";
    foreach my $error (@errors) {
        print "Line $error->{line_number}: $error->{content}\n";
    }
}

# Call the function if this script is run directly
if (!caller) {
    display_errors();
}
