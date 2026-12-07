
@tools = ("blast", "fasta", "clustal omega");

print "Original array: @tools\n";

push(@tools, "EMBOSS");
print "After push: @tools\n";

pop(@tools);
print "After pop: @tools\n";

unshift(@tools, "python");
print "After unshift: @tools\n";

shift(@tools);
print "After shift: @tools\n";

splice(@tools, 1, 0, "perl");
print "After insertion: @tools\n";

exit;
