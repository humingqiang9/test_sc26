#!/usr/bin/perl
# Generated log analysis results
# Log file analyzed: /workspace/sample.log
# Error pattern: ERROR|CRITICAL|FATAL
# Total errors found: 6

my $log_file_analyzed = '/workspace/sample.log';
my $error_pattern_used = 'ERROR|CRITICAL|FATAL';
my $total_errors = 6;

# Error details
my @errors = (
    {
        line_number => 3,
        content => q{2023-10-01 10:00:06 ERROR Database connection failed},
    },
    {
        line_number => 5,
        content => q{2023-10-01 10:00:08 ERROR Failed to connect to database},
    },
    {
        line_number => 8,
        content => q{2023-10-01 10:00:11 ERROR Invalid user credentials},
    },
    {
        line_number => 10,
        content => q{2023-10-01 10:00:13 ERROR Server timeout},
    },
    {
        line_number => 12,
        content => q{2023-10-01 10:00:15 CRITICAL System failure},
    },
    {
        line_number => 14,
        content => q{2023-10-01 10:00:17 ERROR Failed to initialize module},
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
