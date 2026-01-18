function Pi=make_Pi(pop,sizepop)
%转换局部最优解

for i=1:sizepop
Pi(i,:)=pop(i).Best.Pos;
end

end