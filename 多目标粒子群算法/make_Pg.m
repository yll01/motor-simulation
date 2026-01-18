function Pg_pool=make_Pg(pop,sizepop)
%根据邻近距离选择全局最优解
for i=1:sizepop
LD(i)=pop(i).LD;
end
[~,index]=sort(LD,'descend');
N=ceil(0.1*sizepop);%选择邻近距离最大的前10%的个体
index=index(1:N);
for i=1:N
Pg_pool(i,:)=pop(index(i)).Pos;
end
end