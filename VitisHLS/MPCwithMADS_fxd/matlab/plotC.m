close all;
seqs = [ 
    "cSeq.dat", "cost";
    "iSeq.dat", "i_L";
    "LSeq.dat", "L";
    "uSeq.dat", "u";
    "vSeq.dat", "v";
];

for i = 1:length(seqs)
    seqFile = readtable(strcat('../seq/', seqs(i, 1)),...
        'HeaderLines', 0, 'Delimiter','\t','ReadVariableNames',false);
    seq = seqFile.Var1;
    figure;
    plot(seq);
    title(seqs(i, 2));
end