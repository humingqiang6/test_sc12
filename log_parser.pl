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
    return "random_$random_string.pl";
}

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        die "Log file '$log_file' does not exist!\n";
    }
    
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
    my $error_count = 0;
    my $warning_count = 0;
    my $info_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Count different types of log entries
        if ($line =~ /error|ERROR|Error/i) {
            $error_count++;
            push @error_lines, $line;
        } elsif ($line =~ /warning|WARNING|Warning/i) {
            $warning_count++;
        } elsif ($line =~ /info|INFO|Info/i) {
            $info_count++;
        }
    }
    
    close($fh);
    
    return ($error_count, $warning_count, $info_count, \@error_lines);
}

# Function to save results to a random named file
sub save_results {
    my ($error_count, $warning_count, $info_count, $error_lines, $log_file) = @_;
    
    my $random_filename = generate_random_filename();
    
    open(my $out_fh, '>', $random_filename) or die "Cannot create output file '$random_filename': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "# Log Analysis Results\n";
    print $out_fh "# Generated from log file: $log_file\n";
    print $out_fh "# Date: " . localtime() . "\n\n";
    
    print $out_fh "# Summary Statistics\n";
    print $out_fh "my \$error_count = $error_count;\n";
    print $out_fh "my \$warning_count = $warning_count;\n";
    print $out_fh "my \$info_count = $info_count;\n\n";
    
    print $out_fh "# Error details\n";
    print $out_fh "my \@error_lines = (\n";
    foreach my $error_line (@$error_lines) {
        # Escape quotes and backslashes for Perl string
        my $escaped_line = $error_line;
        $escaped_line =~ s/\\/\\\\/g;
        $escaped_line =~ s/"/\\"/g;
        print $out_fh "    \"$escaped_line\",\n";
    }
    print $out_fh ");\n\n";
    
    print $out_fh "# Print summary\n";
    print $out_fh "print \"Total Errors: \$error_count\\n\";\n";
    print $out_fh "print \"Total Warnings: \$warning_count\\n\";\n";
    print $out_fh "print \"Total Info: \$info_count\\n\";\n";
    print $out_fh "print \"Detailed error lines saved in this file\\n\";\n";
    
    close($out_fh);
    
    print "Results saved to: $random_filename\n";
    return $random_filename;
}

# Main execution
sub main {
    if (@ARGV < 1) {
        print "Usage: $0 <log_file_path> [options]\n";
        print "Example: $0 /path/to/logfile.log\n";
        exit 1;
    }
    
    my $log_file = $ARGV[0];
    
    print "Parsing log file: $log_file\n";
    
    my ($error_count, $warning_count, $info_count, $error_lines) = parse_log_file($log_file);
    
    print "Analysis complete:\n";
    print "  Errors: $error_count\n";
    print "  Warnings: $warning_count\n";
    print "  Info: $info_count\n";
    print "  Total error lines found: " . scalar(@$error_lines) . "\n\n";
    
    my $output_file = save_results($error_count, $warning_count, $info_count, $error_lines, $log_file);
    
    print "\nSuccessfully created analysis file: $output_file\n";
}

main() if __FILE__ eq $0;