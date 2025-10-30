#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV != 1) {
    print "Usage: $0 <log_file>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "Cannot open file '$log_file': $!";

# 统计错误次数
my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    # 检查是否包含ERROR
    if ($line =~ /\bERROR\b/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# 显示结果
print "Total errors found: $error_count\n";
print "\nError details:\n";
foreach my $error_line (@error_lines) {
    print "$error_line\n";
}

# 创建随机命名的输出文件
my $random_name = generate_random_name();
my $output_file = "${random_name}.pl";

# 将结果保存到随机命名的.pl文件中
open(my $out_fh, '>', $output_file) or die "Cannot create output file '$output_file': $!";
print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Generated file with error statistics\n";
print $out_fh "# Log file: $log_file\n";
print $out_fh "# Total errors: $error_count\n\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \@error_messages = (\n";
foreach my $error_msg (@error_lines) {
    print $out_fh "    \"" . escape_string($error_msg) . "\",\n";
}
print $out_fh ");\n\n";
print $out_fh "# Print error statistics\n";
print $out_fh "print \"Total errors: \$error_count\\n\";\n";
print $out_fh "foreach my \$msg (\@error_messages) {\n";
print $out_fh "    print \"\$msg\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "\nResults saved to: $output_file\n";

# 生成随机文件名的函数
sub generate_random_name {
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $name = '';
    for (1..10) {
        $name .= $chars[rand @chars];
    }
    return $name;
}

# 转义字符串中的特殊字符
sub escape_string {
    my $str = shift;
    $str =~ s/\\/\\\\/g;  # 转义反斜杠
    $str =~ s/"/\\"/g;    # 转义双引号
    return $str;
}