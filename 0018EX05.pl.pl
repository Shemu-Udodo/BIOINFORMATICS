
print "Enter first DNA sequence: ";
$seq1 = <STDIN>;
chomp($seq1);

print "Enter second DNA sequence: ";
$seq2 = <STDIN>;
chomp($seq2);

$DNA = concatenate($seq1, $seq2);

print "Concatenated DNA: $DNA\n";

$rna = dna_to_rna($DNA);

print "RNA sequence: $rna\n";

sub concatenate
{
    $result = $_[0] . $_[1];
    return $result;
}

sub dna_to_rna
{
    $seq = $_[0];
    $seq =~ tr/T/U/;
    return $seq;
}
