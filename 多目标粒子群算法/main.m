% 基于PSO算法的多目标函数寻优
clc;
clear all;
close all
rand('state',1)
randn('state',1)
warning off
%% 参数设置
nObj=2;   % 2个目标
popmin=[0 0 0 0 0 0 0 0 0 0 0 0 0 0];
popmax=[0.06 0.06 0.06 0.14 0.08 0.14 0.08 0.12 0.08 0.08 0.08 0.06 0.06 0.06 ];%变量范围设定
nVar=length(popmin);   %变量个数
Vmax = popmax*0.8;       % 粒子最大速度
Vmin = -Vmax;      % 粒子最小速度
c1 = 1.4995;%学习因子  
c2 = 1.4995;
maxiter = 100;   % 迭代次数
sizepop = 50;  % 种群数量
wmax=0.9;          %惯性权重最大值
wmin=0.2;          %惯性权重最小值
% 初始化种群
x.Pos=[];            % 未知量的解
x.V=[];    % 粒子速度
x.fitness=[];         % 粒子适应度值
x.LD=[];         % 粒子的拥挤距离
x.Best.Pos=[];        % 最优解
x.Best.fitness=[];    % 最优解对应的适应度值--目标函数值
x.IsDominated=[];        % 是否非支配解，支配解=1, 非支配解=0
pop=repmat(x,sizepop,1); % 初始化的种群
clear x
for i=1:sizepop
    for j=1:nVar
    pop(i).Pos(j)= popmin(j)+(popmax(j)-popmin(j))*rand;
    pop(i).V(j)= Vmin(j)+(Vmax(j)-Vmin(j))*rand;
    end
    % 适应度函数
    pop(i).fitness = fun(pop(i).Pos);
    % 种群个体最优
    pop(i).Best.Pos=pop(i).Pos;
    % 种群最优适应度值
    pop(i).Best.fitness=pop(i).fitness;
end

% 确定种群之间是否存在支配解
pop=JudgePopDomination(pop);
% 初始化精英解集
rep=pop(~[pop.IsDominated]);

%% PSO算法的多目标函数寻优主程序
for i=1:maxiter
    disp(['当前迭代次数：'  num2str(i)])
% 计算拥挤距离
rep=crowd_distance(rep,length(rep),nObj);
Pg_pool=make_Pg(rep,length(rep));

w = wmax-(wmax-wmin)*i/maxiter;%惯性权重自适应递减
Pi=make_Pi(pop,sizepop);%转换局部最优解的格式
for j=1:sizepop
% % 粒子位置更新
Pg=Pg_pool(fix(1+(size(Pg_pool,1)-1)*rand),:);
% 粒子速度更新
pop(j).V = w*pop(j).V +c1*rand(1,nVar).*(pop(j).Best.Pos-pop(j).Pos)+c2*rand(1,nVar).*(Pg-pop(j).Pos);
        for k=1:nVar
            if pop(j).V(k)<Vmin(k)
                pop(j).V(k)=Vmin(k);
            end 
           if pop(j).V(k)>Vmax(k)
                pop(j).V(k)=Vmax(k);
            end 
        end 

        % 粒子位置更新
        pop(j).Pos = pop(j).Pos + pop(j).V;
        % 粒子取值范围约束
        for k=1:nVar
            if pop(j).Pos(k)<popmin(k)
                pop(j).Pos(k)=popmin(k);
            end 
           if pop(j).Pos(k)>popmax(k)
                pop(j).Pos(k)=popmax(k);
            end 
        end
        
        % 适应度函数值
        pop(j).fitness = fun(pop(j).Pos);
 
        % 是否受支配（更新局部最优解）
        if Domination(pop(j),pop(j).Best)
            pop(j).Best.Pos=pop(j).Pos;
            pop(j).Best.fitness=pop(j).fitness;
        else
            if rand<0.2%小几率更新被支配的解
                pop(j).Best.Pos=pop(j).Pos;
                pop(j).Best.fitness=pop(j).fitness;
            end
        end
    end
                %更新精英解集
       rep =[rep; pop];
       rep=JudgePopDomination(rep);
       rep=rep(~[rep.IsDominated]);
   
    if length(rep)>sizepop
    rep=delete_rep(rep,length(rep),sizepop);%根据邻近距离删除多余的非支配解
    end
    figure(1);
    Plotfitness(pop,rep);
    pause(0.01);
end
%删除重复解
rep = uniqueRep(rep);
%% 绘制最终pareto解
figure(1);
Plotfitness(pop,rep);























