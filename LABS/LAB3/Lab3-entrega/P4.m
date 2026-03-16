f = figure();
g = figure();

parede = 9;
atenuacaoy = -0.8;

out = sim('lab3P4');
ylim = parede + 1;
xlim = 11;
y = out.y;
z = out.z;

figure(f);
axis([0 ylim 0 xlim])
hold on
set(gca,'Xlim',[0 ylim])
plot(y,z,'r-');
ylabel("Posição z [m]");
xlabel("Posição y [m]");
grid on;
hold off

figure(g);
parede = 10;
xlim = 11;
set(gca,'Xlim',[0 ylim])
ylim = parede + 1;
axis([0 ylim 0 xlim])
hold on

for atenuacaoy = [-0.6 -0.8]
    out = sim('lab3P4');
    y = out.y;
    z = out.z;
    figure(g);
    plot(y,z,'r-','color',rand([1 3]));
    hold on
end
ylabel("Posição z [m]");
xlabel("Posição y [m]");
legend("Coeficiente de atrito da parede = 0.6","Coeficiente de atrito da parede = 0.8");
grid on;
hold off
