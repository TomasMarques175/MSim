Vi = 0;
Fa = 0.8;
sim('lab3P1');
t = out.t;
z = out.z;
figure
Tfinal=20;
axis([0 Tfinal 0 25])
hold on
curve=animatedline;
set(gca,'Xlim',[0 Tfinal])
ylabel("Posição z(t) [m]");
xlabel("Tempo [s]");
for ii=1:length(t)
 addpoints(curve,t(ii),z(ii));
 drawnow
 pause(0.01)
end
grid on;
hold off