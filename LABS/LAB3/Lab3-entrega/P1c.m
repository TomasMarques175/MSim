Fa = -0.8;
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
grid on;
hold off