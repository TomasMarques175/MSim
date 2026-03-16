Fa = -0.8;
Vi = 0;
Tfinal=15;

Ca1 = [0 -0.5];

tiledlayout(1,2);
nexttile;
for k = Ca1
    Ca = k;
    out = sim('lab3P2');
    
    t = out.t;
    z = out.z;
    
    axis([0 Tfinal 0 15])
    hold on
    set(gca,'Xlim',[0 Tfinal])
    plot(t,z,'r-','color',rand([1 3]));
    ylabel("Posição z(t) [m]");
    xlabel("Tempo [s]");
    legend("Coeficiente de atrito = 0","Coeficiente de atrito = -0.5");
    grid on;
    hold off
end

nexttile;
for k = Ca1
    Ca = k;
    out = sim('lab3P2');
    
    t = out.t;
    v = out.v;
    
    axis([0 Tfinal -15 15])
    hold on
    set(gca,'Xlim',[0 Tfinal])
    plot(t,v,'r-','color',rand([1 3]));
    ylabel("Velocidade v_z(t) [ms^-1]");
    xlabel("Tempo [s]");
    legend("Coeficiente de atrito = 0","Coeficiente de atrito = -0.5");
    grid on;
    hold off
end
