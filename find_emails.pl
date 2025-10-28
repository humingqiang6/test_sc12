#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Sample text to search for emails
my $text = 'Contact us at support@example.com or sales@company.org. You can also reach john.doe+newsletter@gmail.com for more information. Invalid emails like @invalid.com or user@.com will not match.';

# Find all email addresses in the text
my @emails = $text =~ /($email_regex)/g;

print "Found " . scalar(@emails) . " email addresses:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# Save found emails to a file
my $output_file = "found_emails_" . int(rand(10000)) . ".txt";
open(my $fh, '>', $output_file) or die "Could not open file '$output_file' $!";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close($fh);

print "\nEmail addresses saved to: $output_file\n";