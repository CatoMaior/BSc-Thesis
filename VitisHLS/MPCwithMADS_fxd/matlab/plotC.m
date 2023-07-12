% close all;
f = 50e3;
seqs = [ 
    "vSeq.dat", "v_{out}";
    "iSeq.dat", "i_L";
    "uSeq.dat", "d";
    "LSeq.dat", "L";
    "cSeq.dat", "cost";
];

% location = "../seq/";
location = "../solution1/csim/build/";
dSeq = readtable(strcat(location, seqs(3, 1)),...
        'HeaderLines', 0, 'Delimiter','\n','ReadVariableNames',false).Var1;
time = zeros(1, 2*length(dSeq));
for i=1:length(dSeq)
    time(2*i - 1) = i - 1;
    time(2*i) = time(2*i - 1) + dSeq(i);
end
time = time * 1/f;

figure;

for i = 1:length(seqs) - 1
    seq = readtable(strcat(location, seqs(i, 1)),...
        'HeaderLines', 0, 'Delimiter','\n','ReadVariableNames',false).Var1;
    subplot(4, 1, i);
    if (i ~= 3)
        plot(time, seq(1:end-1));
    else
        stairs(time(1:2:end), seq);
    end
    axis padded;
    title(seqs(i, 2));
end

% figure;
% cseq = readtable(strcat(location, seqs(5, 1)),...
%         'HeaderLines', 0, 'Delimiter','\n','ReadVariableNames',false).Var1;
% violseq = readtable(strcat(location, seqs(5, 1)),...
%         'HeaderLines', 0, 'Delimiter','\n','ReadVariableNames',false).Var2;
% subplot(2, 1, 1);
% plot(time(1:2:end), cseq);
% axis padded;
% title('Cost')
% subplot(2, 1, 2);
% plot(time(1:2:end), violseq);
% axis padded;
% title('Violation');