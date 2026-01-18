function pop=crowd_distance(pop,sizepop,nObj)
%% 计算每个个体的拥挤距离
Y=zeros(1,sizepop);
for i=1:sizepop
    for j=1:nObj
   f(i,j)= pop(i).fitness(j);
    end
    pop(i).LD=0;
end

for i=1:nObj
[~,index]=sort(f(:,i));
fmin=min(f(:,i));fmax=max(f(:,i));
pop(index(1)).LD=1e7;pop(index(end)).LD=1e7;
for j=2:sizepop-1
pop(index(j)).LD=pop(index(j)).LD+((f(index(j+1),i)-f(index(j-1),i))/(fmax-fmin));%拥挤距离计算公式
end
end

end