
print "Enter DNA sequence: ";
$DNA = <STDIN>;
chomp($DNA);

$rev = reverse($DNA);
$rev =~ tr/ATCGatcg/TAGCtagc/;

print "Reverse complement: $rev\n";

$rna = $DNA;
$rna =~ tr/Tt/Uu/;

print "RNA sequence: $rna\n";
