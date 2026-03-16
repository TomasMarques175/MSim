intervalo = 6;
n = 20;
dose = 3;
h = 1;
K12 = 0.3*3600;
K21 = 0.2455*3600;
K10 = 0.0643*3600;
V1 = 3110;
V2 = V1;
delta = 1000;
x = zeros(n,1)+dose;    
t = zeros(n*intervalo,1);
d = upsample(x, intervalo);

im = tiledlayout(1,2);
% PK
% Inicializar as concentracoes
c1 = zeros(n*intervalo,1);
c2 = zeros(n*intervalo,1);
nexttile
% Método de Euler
for k = 1:(n*intervalo-1)
    t(k+1)=k*h;
%     n=1;
%     if k > (n*intervalo-1)/2
%         n=2;
%     end
    c1(k+1) = c1(k)+ h*f1(c1(k),c2(k),d(k),K12,K21,K10,V1,V2,delta);
    c2(k+1) = c2(k)+h*f2(c1(k),c2(k),d(k),K12,K21,K10,V1,V2,delta);
end

mostraGraf(t,c1,c2,d,intervalo*n-1)


%%%%%%%%%%%%%
R = zeros(n*intervalo,1);
for k = 1:n*intervalo-1
    if c2(k) < 1.09571614680110
        R(k+1) = R(k) + h*(0.1/c2(k));
    elseif (c2(k) == 0) 
        R(k+1) = R(k);
    elseif (c2(k) >= 1.09571614680110)
        R(k+1) = R(k);
    end
end
plot(R)
%%%%%%%%%%%%

%PD
c50 = 7.1903;
sizec = size(c2);
u = zeros(sizec(1),1);
  
for k = 1:(sizec-2)
    u(k) = Hill(c2(k), c50, u(k), R(k));
end

u2 = zeros(sizec(1),1);
  
for k = 1:(sizec-2)
    u2(k) = Hill2(c2(k), c50, u2(k));
end

%Volume ao longo do tempo
V0 = 1;
a = 0.09;
b = 1;
Kt = 10;
V = zeros(n*intervalo,1);
V(1) = 1;
for k = 1:n*intervalo-1
    t(k+1)=k*h;
    V(k+1)=V(k)+(a*V(k)*(1-(V(k)/Kt))-b*u(k)*V(k));
end
nexttile
mostraGraf2(V,t,u,u2,d,intervalo*n-2);

% Calcular concentracoes de cada compartimento
function c1 = f1(c1,c2,d,K12,K21,K10,V1,V2,delta)
    c1 = c1*(1/V1*(-K12-K10))+c2*(1/V1*K21)+1/V1*delta*d;
end

function c2 = f2(c1,c2,d,K12,K21,K10,V1,V2,delta)
    c2 = c1*(1/V2*K12)-c2*(1/V2*K21);
end

function u = Hill(c2, c50, u, R)
      u = c2/(c50 +c2)*1/(1+R);
end

function u2 = Hill2(c2, c50, u)
      u2 = c2/(c50 +c2);
end

function mostraGraf(t,c1,c2,d,limite)
    figure(1);
    hold on
    title('Concentrações e Doses ao longo do tempo');
    yyaxis left
    plot(t,c1,'r-','color',"#0072BD");
    plot(t,c2,'r-','color',"#D95319");
    ylabel('Concentrações [mg/Kg]');
    yyaxis right
    ylabel('Dose [mg]');
    plot(t,d,'r-','color',"#EDB120");
    xlim([0 limite]);
    xlabel('Tempo [dias]');

    legend('c1','c2','d')
    
    hold off
end
function mostraGraf2(V,t,u,u2,d,limite)
    
    figure(1);
    hold on
    title('Volume do Tumor e Efeito do fármaco ao longo do tempo');
    yyaxis left
    plot(t,u,'r-','color',rand([1 3]));
    plot(t,u2,'r-','color',rand([1 3]));
    ylabel('Efeito');
    yyaxis right
    plot(t,V);
    ylabel('Volume do Tumor [mm^3]');
    rand([1 3])

    xlim([0 limite-1]);
    xlabel('Tempo [dias]');
    legend('efeito com resistência','efeito sem resistência','Volume do tumor')

    hold off
end