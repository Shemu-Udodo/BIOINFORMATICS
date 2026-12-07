
print "Enter the nucleotide file containing sequence: ";
$filename = <STDIN>;
chomp($filename);

unless (open(FILE, $filename))
{
    die "ERROR: Cannot open file\n\n";
}

@tmp = <FILE>;
close(FILE);

$nuc = join("", @tmp);

$nuc =~ tr/a-z/A-Z/;

print "\nNucleotide sequence is\n$nuc\n\n";

$A = 0;
$T = 0;
$G = 0;
$C = 0;

for ($i = 0; $i < length($nuc); $i++)
{
    if (substr($nuc, $i, 1) eq "A")
    {
        $A += 1;
    }

    if (substr($nuc, $i, 1) eq "T" || substr($nuc, $i, 1) eq "U")
    {
        $T += 1;
    }

    if (substr($nuc, $i, 1) eq "G")
    {
        $G += 1;
    }

    if (substr($nuc, $i, 1) eq "C")
    {
        $C += 1;
    }
}

$totalAT = $A + $T;
$totalGC = $G + $C;

$ATper = ($totalAT / length($nuc)) * 100;

print "AT% = $ATper\n";

$GCper = ($totalGC / length($nuc)) * 100;

print "GC% = $GCper\n";

if ($totalAT > $totalGC)
{
    print "\nDNA is less stable\n";
}
elsif ($totalAT < $totalGC)
{
    print "\nDNA is more stable\n";
}
else
{
    print "\nAT% and GC% are equal\n";
}

exit;
