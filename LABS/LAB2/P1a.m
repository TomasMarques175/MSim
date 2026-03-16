abrirMenu()

function [avanca,y,z,renda_avg,probEstado4] = monopoly(NMC,Njogadas,Ndiscard)
    % inicializar variaveis
    Ncasas = 7; %numero total de estados do jogo
    Aluguer = [10,10,0,15,20,25,35]; %valor do aluguer instantaneo de cada casa
    avanca = zeros(1,Njogadas); %indica o resultado do lancamento da moeda ao ar
    moeda = 0;
    z = zeros(1,Ncasas); % número de vezes que se caiu em cada casa
    %c) renda média
    renda_avg = zeros(1,Ncasas);
    probEstado4 = zeros(1,Njogadas);
    rand('state',0);

    %for que repete o jogo NMC vezes
    for k = 1:NMC
        x = 0; %numero do estado em que a marca do jogador está
        y = zeros(1,Njogadas); %numero de vezes que se caiu em cada casa
        %for que repete cada um dos lançamentos
        for n = 1:Njogadas
            moeda = round(rand(1))+1; % lança a moeda
            avanca(n)= moeda;
            %cadeia de markov
            switch x
                case {0,7}
                    if moeda == 1
                        x=1;
                    else
                        x=2;
                    end
                case {1,2,3,4}
                    x=x+moeda;
                    if x == 4
                        probEstado4(n) = probEstado4(n) + 1;
                    end
                case 5
                    if moeda == 1
                        x=6;
                    else
                        x=3;
                    end
                case 6
                    if moeda == 1
                        x=3;
                    else
                        x=7;
                    end
                otherwise
                    error('error');
            end
            y(n)=x;
            z(x)=z(x)+1;            
            renda_avg(x) = renda_avg(x) + Aluguer(x); 
        end
        hh = waitbar(k/NMC);
    end
    close(hh);
    renda_avg=renda_avg/Njogadas;
end

function mostraGraph1a(avanca,y)
    figure(1);
    hold on
    tiledlayout(2,1);
    nexttile;
    bar(avanca);
    ylabel("Lançamento da Moeda");
    grid on
    set(gca, "TickLabelInterpreter", "latex");
    set(gca, "fontsize", 18);
    nexttile;
    bar(y);
    ylabel("Estado");
    xlabel("Número da jogada");
    grid on
    set(gca, "TickLabelInterpreter", "latex");
    set(gca, "fontsize", 18);
    hold off
end

function mostraGraph1b(z)
    figure(1);
    hold on
    bar(z);
    ylabel("Frequência Relativa");
    grid on
    xlabel("Estados");
    xlim([0.5 7.5]);
    set(gca, "TickLabelInterpreter", "latex");
    set(gca, "fontsize", 18);
    hold off
end

function mostraGraph1c(renda_avg)
    figure(1);
    hold on
    bar(renda_avg);
    xlabel("Estados");
    grid on
    ylabel("Renda Média [€/Jogada]");
    xlim([0.5 7.5]);
    set(gca, "TickLabelInterpreter", "latex");
    set(gca, "fontsize", 18);
    hold off
end

function mostraGraph3(probEstado4,Njogadas)
    figure(1);
    hold on
    bar(probEstado4);
    xlim([0.5 Njogadas+1]);
    ylim([0 0.50]);
    xlabel("Jogada Realizada");
    ylabel("Probabilidade do Estado 4");
    grid on
    set(gca, "TickLabelInterpreter", "latex");
    set(gca, "fontsize", 18);
    hold off
end

function mostraGraph2b(z)
    figure(1);
    hold on
    bar(z);
    ylabel("Frequência Relativa");
    grid on
    xlabel("Estados");
    xlim([0.5 7.5]);
    set(gca, "TickLabelInterpreter", "latex");
    set(gca, "fontsize", 18);
    hold off
end

function abrirMenu()
    opts.Resize = 'on';
    opts.WindowStyle = 'normal';

    choice = menu ('Escolha o exercício:','Pergunta 1','Pergunta 2','Pergunta 3');
    switch choice
        case 1
            choice2 = menu ('Escolha o exercício:','a','b','c');
            switch choice2
                case 1
                    Njogadas = 30; %numero total de jogadas simulado em cada run
                    NMC = 1;
                    [avanca,y,z,renda_avg,probEstado4] = monopoly(NMC,Njogadas,0);
                    mostraGraph1a(avanca,y);
                case 2
                    Njogadas = 10000; %numero total de jogadas simulado em cada run
                    NMC = 10000;
                    [avanca,y,z,renda_avg,probEstado4] = monopoly(NMC,Njogadas,0);
                    z_relativo = z/(NMC*Njogadas);
                    z_relativo
                    mostraGraph1b(z_relativo);
                case 3
                    Njogadas = 1000000; %numero total de jogadas simulado em cada run
                    NMC = 1;
                    [avanca,y,z,renda_avg,probEstado4] = monopoly(NMC,Njogadas,0);                  
                    mostraGraph1c(renda_avg);
            end
        case 2
            choice3 = menu ('Escolha o exercício:','ii','iii');
            switch choice3
                case 1
                    Njogadas = 10000; %numero total de jogadas simulado em cada run
                    z_relativo = zeros(5,7);
                    aux = 1;
                    for k = [1 5 10 50 100 500 1000 5000 10000 5000 100000]
                        [avanca,y,z,renda_avg,probEstado4] = monopoly(k,Njogadas,0);
                        for i = 1:7
                            z_relativo(aux,i) = z(1,i)/(k*Njogadas);
                        end
                        aux = aux + 1;
                    end
                    z_relativo = transpose(z_relativo);
                    mostraGraph2b(z_relativo);
                case 2
            end
        case 3
            Njogadas = 30; %numero total de jogadas simulado em cada run
            NMC = 100000;
            [avanca,y,z,renda_avg,probEstado4] = monopoly(NMC,Njogadas,0);
            probEstado4 = probEstado4/NMC;
            tiledlayout(2,1);
            mostraGraph3(probEstado4,Njogadas);
    end

end