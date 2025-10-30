#!/usr/bin/perl
# Log Analysis Results
# Generated from log file: /workspace/sample.log
# Date: Thu Oct 30 05:55:09 2025

# Summary Statistics
my $error_count = 5;
my $warning_count = 3;
my $info_count = 5;

# Error details
my @error_lines = (
    "2023-06-15 10:05:23 ERROR Database connection failed",
    "2023-06-15 10:12:33 ERROR Invalid credentials provided",
    "2023-06-15 10:18:21 ERROR File not found: /tmp/data.txt",
    "2023-06-15 10:25:30 ERROR Timeout occurred",
    "2023-06-15 10:35:12 ERROR Permission denied",
);

# Print summary
print "Total Errors: $error_count\n";
print "Total Warnings: $warning_count\n";
print "Total Info: $info_count\n";
print "Detailed error lines saved in this file\n";
