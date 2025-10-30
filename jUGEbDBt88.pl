#!/usr/bin/perl
# Generated file with error statistics
# Log file: /workspace/sample.log
# Total errors: 6

my $error_count = 6;
my @error_messages = (
    "2023-01-01 10:00:05 ERROR Database connection failed",
    "2023-01-01 10:00:15 ERROR Invalid user credentials",
    "2023-01-01 10:00:25 ERROR Database connection failed",
    "2023-01-01 10:00:35 ERROR File not found",
    "2023-01-01 10:00:40 ERROR Database timeout",
    "2023-01-01 10:00:50 ERROR Database connection failed",
);

# Print error statistics
print "Total errors: $error_count\n";
foreach my $msg (@error_messages) {
    print "$msg\n";
}
