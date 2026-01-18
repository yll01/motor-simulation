function Plotfitness(pop,rep)
    % 非支配解
    rep_fitness=[rep.fitness;];
    plot(rep_fitness(1,:),rep_fitness(2,:),'r*');
    xlabel('目标1');
    ylabel('目标2');
    grid on;
    hold off;

end

