function rep1=delete_rep(rep,N,sizepop)
%根据邻近距离删除多余的非支配解
rep=crowd_distance(rep,length(rep),length(rep(1).fitness));
for i=1:N
LD(i)=rep(i).LD;
end
[~,index]=sort(LD,'descend');
index=index(1:sizepop);
for i=1:sizepop
rep1(i,1)=rep(index(i));
end
end