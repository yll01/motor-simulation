function rep = uniqueRep(rep)
% 删除重复解
fitnessFA = [];
fitnessFA = [rep.fitness];  % 适应度值
flag = [];
for i=1:size(fitnessFA,2)-1
    for j=i+1:size(fitnessFA,2)
        if fitnessFA(1,j)==fitnessFA(1,i) && fitnessFA(2,i)==fitnessFA(2,j)
            flag = [flag,j];
        end
    end
end
flag = unique(flag);
rep(flag) = [];





