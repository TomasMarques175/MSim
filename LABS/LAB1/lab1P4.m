for intervalo = 1:100
    n = 20;
    dose = 3;
    h = 1;
    [d,c1,c2,t] = init(intervalo,n,dose);
    for k = 1:(n*intervalo-1)
        t(k+1)=k*h;
        c1(k+1) = c1(k) + h*f1(c1(k),c2(k),d(k));
        c2(k+1) = c2(k) + h*f2(c1(k),c2(k));
    end
    
    c50 = 7.1903;
    sizec = size(c2);
    u = zeros(sizec(1),1);
    
    for k = 1:(sizec-1)
        u(k) = Hill(c2(k), c50, u(k));
    end
    
    v1 = zeros(sizec(1),1);
    v1(1) = 1;
    for k = 1:(n*intervalo-1)
        v1(k+1) = v1(k) + h*fv(v1(k),u(k));
    end

    if intervalo*n > 25 && v1(25) > 0.9
        disp(v1(25))
        disp(intervalo)
        break
    end
      
    mostraGraf(t,c1,c2,d,v1,intervalo*n-1)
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

function [a, Kt, b] = constantes2()
    %valores numericos
    a = 0.09;
    Kt = 10;
    b = 1;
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

function v1 = fv(v1, u)
    [a, Kt, b] = constantes2();
    v1 = v1*a*(1-v1/Kt)-b*u*v1;
end

function mostraGraf(t,c1,c2,d,v1,limite)
    figure(1);
    hold on
    title('Concentração ao longo do tempo');
    yyaxis left
    plot(t,c1,'r-','color',"#0072BD");
    plot(t,c2,'r-','color',"#D95319");
    plot(t,v1,'r-','color',"#ff3300");
    ylabel('Concentrações [mg/Kg]');
    yyaxis right
    ylabel('Dose [mg]');
    plot(t,d,'r-','color',"#EDB120");
    xlim([0 limite]);
    xlabel('Tempo [dias]');

    legend('c1','c2','d')
    
    hold off
end