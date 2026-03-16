Vi = 0;
Yfinal=10;
Ca1 = -0.9;
Ca2 = -0.5;
for ylim = [20 3.5]
    out = sim('lab3P3');
    
    y = out.y;
    z = out.z;
    
    axis([0 Yfinal 0 15])
    hold on
    set(gca,'Xlim',[0 Yfinal])
    plot(y,z,'r-','color',rand([1 3]));
    ylabel("Posição z [m]");
    xlabel("Posição y [m]");
    legend("sem alteração da zona","com alteração na zona");
    grid on;
    hold off
end