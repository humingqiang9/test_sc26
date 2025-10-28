#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 日志解析脚本 - 统计错误次数
sub parse_log_file {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        return;
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    # 逐行读取文件
    while (my $line = <$fh>) {
        chomp $line;
        
        # 检查是否包含错误关键词（可扩展更多模式）
        if ($line =~ /ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    # 输出结果
    print "日志文件: $log_file\n";
    print "发现错误数量: $error_count\n";
    
    if (@error_lines) {
        print "\n错误详情:\n";
        for my $i (0 .. $#error_lines) {
            print(($i+1) . ". $error_lines[$i]\n");
        }
    }
    
    return $error_count;
}

# 生成随机文件名的函数
sub generate_random_filename {
    my $prefix = shift || "script";
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    
    for (1..8) {
        $random_string .= $chars[rand @chars];
    }
    
    return "${prefix}_${random_string}.pl";
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    print "示例: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_count = parse_log_file($log_file);

# 生成随机命名的脚本文件
my $random_script_name = generate_random_filename("log_stats");

# 创建包含统计结果的随机命名脚本
open(my $out_fh, '>', $random_script_name) or die "无法创建文件 '$random_script_name': $!";

my $content = << "EOF";
#!/usr/bin/perl
# 随机生成的错误统计脚本
# 生成时间: @{[localtime()]}
# 原始日志文件: $log_file
# 错误总数: $error_count

use strict;
use warnings;

sub get_error_count {
    return $error_count;
}

# 主程序
print "从日志文件 '$log_file' 中统计到 $error_count 个错误\\n";

# 如果需要进一步处理，可以在这里添加代码
# 例如：发送告警、生成报告等

1;
EOF

print $out_fh $content;
close($out_fh);

print "\n统计结果已保存到随机命名的脚本文件: $random_script_name\n";
print "该脚本包含原始日志的错误统计信息。\n";