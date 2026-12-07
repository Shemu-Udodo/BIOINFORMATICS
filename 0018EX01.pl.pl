@tools=("blast","fasta","clustal omega");
print"Original array:@tools\n";
$len=(@tools);
print"Array length:$len\n";
@reversed=reverse(@tools);
print"Reversed array:@reversed\n";