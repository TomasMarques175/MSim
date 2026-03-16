intervalo = 6;
n = 20;
dose = 3;
h = 1;
[d,c1,c2,time] = init(intervalo,n,dose);
for k = 1:(n*intervalo-1)
    time(k+1)=k*h;
    c1(k+1) = c1(k)+ h*f1(c1(k),c2(k),d(k));
    c2(k+1) = c2(k)+h*f2(c1(k),c2(k));
end

c50 = 7.1903;
sizec = size(c2);
u = zeros(sizec(1),1);
  
for k = 1:(sizec-2)
    u(k) = Hill(c2(k), c50, u(k));
end

% gráficos
t = tiledlayout(2,2);

nexttile
mostraGraf1(time,u,intervalo*n-1)

nexttile
mostraGraf2(c2,u)

nexttile
mostraGraf3(d,u)

c = logspace(-2,4,1000);
sizec = size(c);
u = zeros(sizec(2),1);
for k = 1:sizec(2)
    u(k) = Hill(c(k), c50, u(k));
end
nexttile
mostraGraf4(c,u)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%inicializacao(intervalo)
%
%Argumentos: 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function [d,c1,c2,time,h] = init(intervalo,n,dose)
x = zeros(n,1)+dose;    
d = upsample(x, intervalo);
c1 = zeros(n*intervalo,1);
c2 = zeros(n*intervalo,1);
time = zeros(n*intervalo,1);
end

function [K12,K21,K10,V1,V2,delta] = constantes()
    %valores numericos
    K12 = 0.3*3600;
    K21 = 0.2455*3600;
    K10 = 0.0643*3600;
    V1 = 3110;
    V2 = V1;
    delta = 1000;
end

function c1 = f1(c1,c2,d)
    [K12,K21,K10,V1,V2,delta] = constantes();
    c1 = c1*(1/V1*(-K12-K10))+c2*(1/V1*K21)+1/V1*delta*d;
end

function c2 = f2(c1,c2,d)
    [K12,K21,K10,V1,V2,delta] = constantes();
    c2 = c1*(1/V2*K12)-c2*(1/V2*K21);
end

function u = Hill(c2, c50, u)
      u = c2/(c50 +c2);
end

function mostraGraf1(t,u,limite)
    plot(t,u,'r-','color',"#ff3300");
    xlim([0 limite]);
    ylabel('Concentrações [mg/Kg]');
    xlabel('Tempo [dias]'); 
    title('Concentração ao longo do tempo');
end

function mostraGraf2(c2,u)
    plot(c2,u,'r-','color',"#ff3300");
    ylabel('Concentrações [mg/Kg]');
    xlabel('Tempo [dias]'); 
    title('Concentração ao longo do tempo');
end

function mostraGraf3(d,u)
    plot(d,u,'.', 'markersize', 10,'color',"#ff3300");
    ylabel('Concentrações [mg/Kg]');
    xlabel('Tempo [dias]'); 
    title('Concentração ao longo do tempo');
end

function mostraGraf4(c,u)
    semilogx(c,u,'color',"#ff3300");
    xlabel('Concentração [kg/dia]');
    ylabel('Efeito');
    title('Efeito por Concentração');
end

