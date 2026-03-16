tiledlayout(1,2);
nexttile;
for Fa1 = 0.2:0.2:1.0
    Fa = (-1)*Fa1;
    Vi = 0;
    out = sim('lab3P1');
    t = out.t;
    z = out.z;
    Tfinal=20;
    axis([0 Tfinal 0 15])
    hold on
    set(gca,'Xlim',[0 Tfinal])
    plot(t,z,'r-','color',rand([1 3]));
    ylabel("Posição z(t) [m]");
    xlabel("Tempo [s]");
    legend("α = 0.2","α = 0.4","α = 0.6","α = 0.8","α = 1");
    grid on;
    hold off
end

nexttile;
for Vi = -10:10:10
    Fa = -0.8;
    out = sim('lab3P1');
    t = out.t;
    z = out.z;
    Tfinal=20;
    axis([0 Tfinal 0 20])
    hold on
    set(gca,'Xlim',[0 Tfinal])
    plot(t,z,'r-','color',rand([1 3]));
    ylabel("Posição z(t) [m]");
    xlabel("Tempo [s]");
    vi = sym("V_i");
    legend("v_i = -10","v_i = 0", "v_i = 10");
    grid on;
    hold off
end