intervalo = 6;
n = 20;
dose = 3;
h = 1;
for j =1:10
    dose = dose +10;
    [d,c1,c2,t] = init(intervalo,n,dose);
    for k = 1:(n*intervalo-1)
        t(k+1)=k*h;
        c1(k+1) = c1(k)+ h*f1(c1(k),c2(k),d(k));
        c2(k+1) = c2(k)+h*f2(c1(k),c2(k));
    end
    mostraGraf(t,c1,c2,d,intervalo*n-1, j)
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%inicializacao(intervalo)
%
%Argumentos: 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function [d,c1,c2,t,h] = init(intervalo,n,dose)
x = zeros(n,1)+dose;    
d = upsample(x, intervalo);
c1 = zeros(n*intervalo,1);
c2 = zeros(n*intervalo,1);
t = zeros(n*intervalo,1);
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

function mostraGraf(t,c1,c2,d,limite, i)
    
    figure(1);
    hold on
    title('Concentração ao longo do tempo');
    yyaxis left
    %plot(t,c1,'r-','color',"#0072BD");
    plot(t,c2,'r-','color',rand([1 3]));
    rand([1 3])
    ylabel('Concentrações [mg/Kg]');
    yyaxis right
    %ylabel('Dose [mg]');
    %plot(t,d,'r-','color',"#EDB120");
    xlim([0 limite]);
    xlabel('Tempo [dias]');

    legend('dose = 3','dose = 13','dose = 23','dose = 33','dose = 43','dose = 53','dose = 63','dose = 73', 'dose = 83', 'dose = 93') 
    hold off
end