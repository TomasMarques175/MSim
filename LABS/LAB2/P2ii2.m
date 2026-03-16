abrirMenu()

function [avanca,y,z,renda_avg,probEstado4,y_count,x_ultimo] = monopoly(NMC,Njogadas,Ndiscard,statevalues)
    % inicializar variaveis
    Ncasas = 7; %numero total de estados do jogo
    Aluguer = [10,10,0,15,20,25,35]; %valor do aluguer instantaneo de cada casa
    avanca = zeros(1,Njogadas); %indica o resultado do lancamento da moeda ao ar
    moeda = 0;
    z = zeros(1,Ncasas); % número de vezes que se caiu em cada casa
    y_count = zeros(Njogadas-Ndiscard,Ncasas); % número de vezes que caiu numa dada casa numa dada jogada
    %c) renda média
    renda_avg = zeros(1,Ncasas);
    probEstado4 = zeros(1,Njogadas);
    x_ultimo = zeros(1,NMC);
    rand('state',statevalues);
    %for que repete o jogo NMC vezes
    for k = 1:NMC
        x = 0; %numero do estado em que a marca do jogador está
        y = zeros(1,Njogadas-Ndiscard); %numero de vezes que se caiu em cada casa
        %for que repete cada um dos lançamentos
        for n = 1:Njogadas
            moeda = round(rand(1))+1; % lança a moeda
            if n>Ndiscard
                avanca(n)= moeda;
            end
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
            if n>Ndiscard
                y(n-Ndiscard)=x;
                y_count(n-Ndiscard,x)=y_count(n-Ndiscard,x)+1;
                z(x)=z(x)+1;            
                renda_avg(x) = renda_avg(x) + Aluguer(x); 
            end
        end
        %hh = waitbar(k/NMC);
        x_ultimo(k) = x;
    end
    %close(hh);
    renda_avg=renda_avg/(Njogadas-Ndiscard);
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

function mostraGraph2b(z,k,n)
    figure(1);
    hold on
    plot(z, '-');
    aux = zeros(n,1);
    for i = k
        aux(i) = 1/sqrt(i);
    end
    plot(aux, '--');
    grid on
    ylabel("Erro Absoluto");
    xlabel("Número de runs")
    xlim([1 n]);
    set(gca, "TickLabelInterpreter", "latex");
    set(gca, "fontsize", 18);
    hold off
end

function mostraGraph2b2(z,k,n)
    figure(1);
    hold on
    plot(z, '-');
    grid on
    ylabel("Erro Absoluto");
    xlabel("Número de runs")
    xlim([1 n]);
    set(gca, "TickLabelInterpreter", "latex");
    set(gca, "fontsize", 18);
    hold off
end

function mostraGraph2iii(erro,Njogadas,ss)
    figure(1)
    hold on
    bar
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
                    [avanca,y,z,renda_avg,probEstado4] = monopoly(NMC,Njogadas,10,0);
                    mostraGraph1a(avanca,y);
                case 2
                    Njogadas = 10000; %numero total de jogadas simulado em cada run
                    NMC = 10000;
                    [avanca,y,z,renda_avg,probEstado4] = monopoly(NMC,Njogadas,10,0);
                    z_relativo = z/(NMC*Njogadas);
                    z_relativo
                    mostraGraph1b(z_relativo);
                case 3
                    Njogadas = 1000000; %numero total de jogadas simulado em cada run
                    NMC = 1;
                    [avanca,y,z,renda_avg,probEstado4] = monopoly(NMC,Njogadas,10,0);                  
                    mostraGraph1c(renda_avg);
            end
        case 2
            choice3 = menu ('Escolha o exercício:','Matriz Cálculo','ii','iii');
            switch choice3
                case 1
                    X = valoresTeo();
                    display(X);
                case 2
                    N_discard = 10;
                    X = transpose(valoresTeo());
                    Njogadas = 5000; %numero total de jogadas simulado em cada run
                    n=1000; %número de runs testadas
                    m=linspace(1,n,n);
                    e = zeros(n,7);
                    e_media = zeros(n,1);
                    z_probalidade = zeros(n,7);
                    for k = m
                        [avanca,y,z,renda_avg,probEstado4,y_count,x_ultimo] = monopoly(k,Njogadas,N_discard,0);
                        for l = 1:k
                            z_probalidade(k,x_ultimo(l))=z_probalidade(k,x_ultimo(l))+1;
                        end
                        z_probalidade(k,:)=z_probalidade(k,:)/k;
                        e(k,:) = (abs(z_probalidade(k,:)-X))/X;
                        e_media(k) = mean(e(k,:));
                    end
                    tiledlayout(2,1);
                    nexttile;
                    mostraGraph2b(e_media,m,n);
                    nexttile;

                    statevalues = 3;
                    for j = 1:statevalues
                        N_discard = 10;
                        X = transpose(valoresTeo());
                        Njogadas = 5000; %numero total de jogadas simulado em cada run
                        n=1000; %número de runs testadas
                        m=linspace(1,n,n);
                        e = zeros(n,7);
                        e_media = zeros(n,1);
                        z_probalidade = zeros(n,7);
                        for k = m
                            [avanca,y,z,renda_avg,probEstado4,y_count,x_ultimo] = monopoly(k,Njogadas,N_discard,j);
                            for l = 1:k
                                z_probalidade(k,x_ultimo(l))=z_probalidade(k,x_ultimo(l))+1;
                            end
                            z_probalidade(k,:)=z_probalidade(k,:)/k;
                            e(k,:) = (abs(z_probalidade(k,:)-X))/X;
                            e_media(k) = mean(e(k,:));
                        end
                        mostraGraph2b2(e_media,m,n);
                    end
                    legend('seed state = 0','seed state = 1','seed state = 2')

                case 3
                    NMC = 10000; % numero de runs
                    Njogadas = 5000; % numero de jogadas
                    Ppstate = zeros(100,7); % probabilidade por estado a cada n jogada
                    ss = 10; % tamanho da amostra para o cálculo do erro
                    media = 0; % media da amostra em consideracao
                    erro = zeros(Njogadas-ss+1,7);
                    aux=0;
                   [avanca,y,z,renda_avg,probEstado4,y_count] = monopoly(NMC,Njogadas,0);
                    for ii = 1:7
                        for jj = 1:Njogadas
                            Ppstate(jj,ii) = y_count(jj,ii)/NMC;
                        end
                    end
                    for x = 1:7
                        for ii = 1:(Njogadas-ss+1) % 1-91
                            media = 0;
                            aux = 0;
                            for jj = ii:(ii+ss-1)
                                media = media + Ppstate(jj,x);
                            end
                            media = media / ss;
                            for jj = ii:(ii+ss-1)
                                if (abs(media-Ppstate(jj,x)) > aux)
                                    aux = abs(media-Ppstate(jj,x));
                                end
                            end
                            erro(ii,x) = aux * 100;
                        end
                    end
                    mostraGraph2iii(erro,Njogadas,ss);
            end
        case 3
            Njogadas = 30; %numero total de jogadas simulado em cada run
            NMC = 10000;
            [avanca,y,z,renda_avg,probEstado4] = monopoly(NMC,Njogadas,10,0);
            probEstado4 = probEstado4/NMC;
            tiledlayout(2,1);
            nexttile;
            mostraGraph3(probEstado4,Njogadas);
            nexttile;
            NMC = 100000;
            [avanca,y,z,renda_avg,probEstado4] = monopoly(NMC,Njogadas,10,0);
            probEstado4 = probEstado4/NMC;
            mostraGraph3(probEstado4,Njogadas);
    end

end

function X = valoresTeo()
    A=[-1 , 0 , 0 , 0 , 0 , 0 , 0.5;
    0.5 , -1 , 0 , 0 , 0 , 0 , 0.5;
    0.5 , 0.5 , -1 , 0 , 0.5 , 0.5 , 0;
    0 , 0.5 , 0.5 , -1 , 0 , 0 , 0;
    0 , 0 , 0.5 , 0.5 , -1 , 0 , 0;
    0 , 0 , 0 , 0.5 , 0.5 , -1 , 0;
    0 , 0 , 0 , 0 , 0 , 0.5 , -1;
    1 , 1 , 1 , 1 , 1 , 1 , 1];
    B=[0; 0; 0; 0; 0; 0; 0; 1];
    X=linsolve(A,B);
end