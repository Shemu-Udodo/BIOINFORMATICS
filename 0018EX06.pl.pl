
print "Enter the file containing sequence: ";
$filename = <STDIN>;
chomp($filename);

unless (open(FILE, $filename))
{
    die "ERROR: cannot open file\n\n";
}

@tmp = <FILE>;
close(FILE);

$seq = join("", @tmp);
$seq =~ tr/a-z/A-Z/;

print "\nEnter the MOTIF to find: ";
$motif = <STDIN>;
chomp($motif);

$motif =~ tr/a-z/A-Z/;

$count = 0;

while ($seq =~ /$motif/g)
{
    $count++;
}

print "\nTotal occurrences of the motif ($motif) in the sequence = $count\n";

exit;
