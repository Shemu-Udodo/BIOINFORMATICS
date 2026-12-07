
print "Enter first sequence: ";
$seq1 = <STDIN>;

print "Enter second sequence: ";
$seq2 = <STDIN>;

chomp($seq1);
chomp($seq2);

print "First sequence: $seq1\n";
print "Second sequence: $seq2\n";

$seq3 = $seq1 . $seq2;

print "Concatenated sequence: $seq3\n";

exit;
