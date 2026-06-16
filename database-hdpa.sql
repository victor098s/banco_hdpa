create table cliente (
id_cliente serial primary key,
email varchar(100) not null,
senha varchar(50) not null
);


create table temas (
id_tema serial primary key,
nome varchar(50) not null
);

select * from temas;

create table vestibulares (
id_v serial primary key,
nome varchar(50) not null
);

select * from vestibulares;


create table relevancia(
id_r serial primary key,
relevancia_grau varchar(50) not null
);


select * from relevancia;


create table topicos (
id_t serial primary key,
nome_topico varchar(50) not null,
tema int references temas(id_tema)
);

select * from topicos;

create table alternativas(
id_alternativa serial primary key,
enunciado varchar(250) not null,
validacao char(1) not null,
comentario varchar(1000) not null
);

select * from alternativas;

create table questoes (
id_q serial primary key,
topicos int references topicos(id_t),
enunciado varchar(500) not null,
alternativas int references alternativas(id_alternativa),
vestibulares int references vestibulares(id_v),
ano int not null,
relevancia int references relevancia(id_r),
texto varchar(10000) not null,
link_font varchar(200) not null
);

--inserts vestibulares --

insert into vestibulares(nome) values 
('Unicamp'),
('Enem'),
('Fuvest'),
('Unesp'),
('PUC');


--inserts relevancia--

insert into relevancia(relevancia_grau) values 
('Baixo'),
('Médio'),
('Alto');


--inserts temas --

insert into temas (nome) values 
('Literatura'),
('Gramática');


--insert topicos --


insert into topicos (nome_topico, tema) values 
('Modernismo (A terceira fase)', 1),
('Literatura contemporânea', 1),
('Barroco', 1),
('Arcadismo', 1),
('Vanguardas europeias', 1),
('Figuras de linguagem(Sintaxe)', 2),
('Intertextualidade', 2),
('Regência', 2),
('Colocação pronominal', 2),
('Pontação (conjunção e pronomes)', 2);

---------------------------------------------------

-------ARRUDAA----------------
-- ENEM 2021

insert into alternativas(enunciado, validacao, comentario) values
('a) à menção a enfermidades que indicam falta de cuidado pessoal.', 'N', ''),
('b) à referência a profissões já extintas que caracterizam a vida no campo.', 'N', ''),
('c) aos nomes de personagens que acentuam aspectos de sua personalidade.', 'N', ''),
('d) ao emprego de ditados populares que resgatam memórias e saberes coletivos.', 'S', 'd é correta porque o texto utiliza expressões populares e ditados regionais, elementos importantes para a preservação da cultura oral brasileira e da memória coletiva.'),
('e) às descrições de costumes regionais que desmistificam crenças e superstições.', 'N', '');

INSERT INTO questoes
(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font)
VALUES
(
    1,
    'Esse texto tem importância singular como patrimônio linguístico para a preservação da cultura nacional devido',
    1,
    2,
    2021,
    1,
    'A volta do marido pródigo (Médio)

— Bom dia, seu Marrinha! Como passou de ontem?
— Bem. Já sabe, não é? Só ganha meio dia. [...]

Lá além, Generoso cotuca Tercino:

— [...] Vai em festa, dorme que-horas, e, quando chega, ainda é todo enfeitado e salamistrão!...

— Que é que hei de fazer, seu Marrinha... Amanheci com uma nevralgia... Fiquei com cisma de apanhar friagem...

— Hum...

— Mas o senhor vai ver como eu toco o meu serviço e ainda faço este povo trabalhar...

[...]

Pintão suou para desprender um pedrouço, e teve de pular para trás, para que a laje lhe não esmagasse um pé. Pragueja:

— Quem não tem brio engorda!

— É... Esse sujeito só é isso, e mais isso... — opina Sidu.

— Também, tudo pra ele sai bom, e no fim dá certo... — diz Correia, suspirando e retomando o enxadão. — Pra uns, as vacas morrem ... pra outros até boi pega a parir...

Seu Marra já concordou:

— Está bem, seu Laio, por hoje, como foi por doença, eu aponto o dia todo. Que é a última vez!... E agora, deixa de conversa fiada e vai pegando a ferramental',
    'https://app.estuda.com/questoes/?id=6085416'
),
(
    1,
    'Esse texto tem importância singular como patrimônio linguístico para a preservação da cultura nacional devido',
    2,
    2,
    2021,
    1,
    '',
    'https://app.estuda.com/questoes/?id=6085416'
),
(
    1,
    'Esse texto tem importância singular como patrimônio linguístico para a preservação da cultura nacional devido',
    3,
    2,
    2021,
    1,
    '',
    'https://app.estuda.com/questoes/?id=6085416'
),
(
    1,
    'Esse texto tem importância singular como patrimônio linguístico para a preservação da cultura nacional devido',
    4,
    2,
    2021,
    1,
    '',
    'https://app.estuda.com/questoes/?id=6085416'
),
(
    1,
    'Esse texto tem importância singular como patrimônio linguístico para a preservação da cultura nacional devido',
    5,
    2,
    2021,
    1,
    '',
    'https://app.estuda.com/questoes/?id=6085416'
);
---------------------------------------------------

-- PUC Campinas 2019

insert into alternativas(enunciado, validacao, comentario) values
('a) o peso da realidade climática de ampla região nordestina combina-se com a exploração econômica para determinarem o presente sofrido e o futuro incerto dos retirantes.', 'S', 'a é correta porque tanto em Morte e Vida Severina quanto em Vidas Secas a seca e a exploração social determinam a dura realidade vivida pelos retirantes nordestinos.'),
('b) a narrativa central é conduzida de modo a estimular no leitor a sensação de transitoriedade de um drama familiar que poderá e deverá alcançar alguma solução.', 'N', ''),
('c) a usura patronal é analisada detalhadamente, de modo a ressaltar o processo econômico de que se servem os proprietários de terra para nela manter submissos seus assalariados.', 'N', ''),
('d) a retirada é analisada não a partir de sua significação social, mas na perspectiva íntima de cada uma das personagens envolvidas em seus dramas domésticos.', 'N', ''),
('e) os elementos culturais da região pouco se deixam notar, pelo fato de que a ênfase da análise recai sobre as relações interpessoais vividas no cotidiano das personagens.', 'N', '');

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values
(1, 'Em ambos,', 6, 5, 2019, 2,'

Leia os trechos abaixo da obra de Guimarães Rosa, “
A hora e vez de Augusto Matraga”, e responda às questões 3 e 4.
 E o camarada Quim sabia disso, tanto que foi se encostando de
medo que ele entrou. Tinha poeira até na boca. Tossiu.
 Levanta e veste a roupa, meu patrão Nhô augusto, que eu tenho
uma novidade meia ruim, p’ra lhe contar.
E tremeu mais, porque Nhô Augusto se erguia de um pulo num
átimo se vestia. Só depois de de meter na cintura o revólver, foi que
interpolou, dente em dente:
- Fala tudo!
Quim Recadeiro gaguejou suas palavras poucas, e ainda pôde
acrescentar:
- ...Eu podia ter arresistido, mas era negócio de honra, com
sangue só p’ra o dono, e pensei que o senhor podia não gostar...
- Fez na regra, e feito! Chama os meus homens!
Dali a pouco, porém, tornava o Quim, com nova desolação: os 
bate-paus não vinham... Não queriam ficar mais com Nhô Augusto... O
Major Consilva tinha ajustado, um e mais um, os quatro, para seus
capangas, pagando bem.
(...)
O cavalo de Nhô Augusto obedeceu para adiante; as ferraduras
tiniram e deram fogo no lajedo; e o cavaleiro, em pé nos estribos,
trouxe a taca no ar, querendo a figura do velho. Mas o Major piscou,
apenas, e encolheu a cabeça, porque mais não era preciso, e os
capangas pulavam de cada beirada, e eram só pernas e braços.
- Frecha,;povo! Desmancha!

', 'https://app.estuda.com/questoes/?id=6475122'),
(1, 'Em ambos,', 7, 5, 2019, 2,'', 'https://app.estuda.com/questoes/?id=6475122'),
(1, 'Em ambos,', 8, 5, 2019, 2,'', 'https://app.estuda.com/questoes/?id=6475122'),
(1, 'Em ambos,', 9, 5, 2019, 2,'', 'https://app.estuda.com/questoes/?id=6475122'),
(1, 'Em ambos,', 10, 5, 2019, 2,'', 'https://app.estuda.com/questoes/?id=6475122');

---------------------------------------------------
---------------------------------------------------


-- FUVEST 2024

insert into alternativas(enunciado, validacao, comentario) values
('a) a falta de acuidade visual não lhe permite distinguir as épocas.', 'N', ''),
('b) o desamor ao pai o faz romper com a infância cedo demais.', 'N', ''),
('c) o aprendizado da morte embaralha os planos da memória.', 'S', 'c é correta porque o sofrimento de Miguilim diante da morte altera sua percepção do tempo e mistura lembranças antigas e recentes.'),
('d) a sensação de vazio o leva a se sentir seguro no presente.', 'N', ''),
('e) os dias vividos no Mutum mostram-se cada vez mais curtos.', 'N', '');

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values
(1, 'Conforme sugere o trecho, o sofrimento perturba a noção que Miguilim tinha do tempo, porque', 11, 3, 2024, 2,
'
Todos os dias que depois vieram, eram tempo de doer. Miguilim tinha sido arrancado de uma porção de coisas, e estava no mesmo lugar. Quando chegava o poder de chorar, era até bom – enquanto estava chorando, parecia que a alma toda se sacudia, misturando ao vivo todas as lembranças, as mais novas e as muito antigas. Mas, no mais das horas, ele estava cansado. Cansado e como que assustado. Sufocado. Ele não era ele mesmo. Diante dele, as pessoas, as coisas, perdiam o peso de ser. Os lugares, o Mutum – se esvaziavam, numa ligeireza, vagarosos. E Miguilim mesmo se achava diferente de todos. Ao vago, dava a mesma ideia de uma vez, em que, muito pequeno, tinha dormido de dia, fora de seu costume – quando acordou, sentiu o existir do mundo em hora estranha, e perguntou assustado: – Uai, Mãe, hoje já é amanhã?!
',

'https://app.estuda.com/questoes/?id=10527624'),
(1, 'Conforme sugere o trecho, o sofrimento perturba a noção que Miguilim tinha do tempo, porque', 12, 3, 2024, 2, '', 'https://app.estuda.com/questoes/?id=10527624'),
(1, 'Conforme sugere o trecho, o sofrimento perturba a noção que Miguilim tinha do tempo, porque', 13, 3, 2024, 2, '','https://app.estuda.com/questoes/?id=10527624'),
(1, 'Conforme sugere o trecho, o sofrimento perturba a noção que Miguilim tinha do tempo, porque', 14, 3, 2024, 2, '','https://app.estuda.com/questoes/?id=10527624'),
(1, 'Conforme sugere o trecho, o sofrimento perturba a noção que Miguilim tinha do tempo, porque', 15, 3, 2024, 2, '','https://app.estuda.com/questoes/?id=10527624');

---------------------------------------------------


-- UNESP 2023

insert into alternativas(enunciado, validacao, comentario) values
('a) Guimarães Rosa.', 'S', 'a é correta porque a linguagem de Mia Couto apresenta forte experimentalismo linguístico, neologismos e oralidade, características também marcantes na obra de Guimarães Rosa.'),
('b) Graciliano Ramos.', 'N', ''),
('c) Machado de Assis.', 'N', ''),
('d) Euclides da Cunha.', 'N', ''),
('e) Aluísio de Azevedo.', 'N', '');

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values
(1, 'A linguagem poética, o emprego de neologismos e as marcas de oralidade, que podem ser identificados no texto de Mia Couto, caracterizam também a prosa do seguinte escritor brasileiro:', 16, 4, 2023, 2,

'  Aconteceu, certa vez, uma menina a quem o coração batia só de quando em enquantos. A mãe sabia que o sangue estava parado pelo roxo dos lábios, palidez nas unhas. Se o coração estancava por demasia de tempo a menina começava a esfriar e se cansava muito. A mãe, então, se afligia: roía o dedo e deixava a unha intacta. Até que o peito da filha voltava a dar sinal:
   — Mãe, venha ouvir: está a bater!
A mãe acorria, debruçando a orelha sobre o peito estreito que soletrava pulsação. E pareciam, as duas, presenciando pingo de água em pleno deserto. Depois, o sangue dela voltava a calar, resina empurrando a arrastosa vida.
   Até que, certa noite, a mulher ganhou para o susto. Foi quando ela escutou os pássaros. Sentou na cama: não eram só piares, chilreinações. Eram rumores de asas, brancos drapejos de plumas. A mãe se ergueu, pé descalço pelo corredor. Foi ao quarto da menina e joelhou-se junto ao leito. Sentiu a transpiração, reconheceu o seu próprio cheiro. Quando lhe ia tocar na fronte a menina despertou:]
   — Mãe, que bom, me acordou! Eu estava sonhar pássaros.
   A mãe sortiu-se de medo, aconchegou o lençol como se protegesse a filha de uma maldição. Ao tocar no lençol uma pena se desprendeu e subiu, levinha, volteando pelo ar. A menina suspirou e a pluma, algodão em asa, de novo se ergueu, rodopiando por alturas do tecto. A mãe tentou apanhar a errante plumagem. Em vão, a pena saiu voando pela janela. A senhora ficou espreitando a noite, na ilusão de escutar a voz de um pássaro. Depois, retirou-se, adentrando-se na solidão do seu quarto. Dos pássaros selou-se o segredo, só entre as duas.[...]
    Com o tempo, porém, cada vez menos o coração se fazia frequente. Quase deixou de dar sinais à vida. Até que essa imobilidade se prolongou por consecutivas demoras. A menina falecera? Não se vislumbravam sinais dessa derradeiragem. Pois ela seguia praticando vivências, brincando, sempre cansadinha, resfriorenta. Uma só diferença se contava.
Já à noite a mãe não escutava os piares.
    — Agora não sonha, filha?
    — Ai mãe, está tão escuro no meu sonho!
Só então a mãe arrepiou decisão e foi à cidade:
    — Doutor, lhe respeito a permissão: queria saber a saúde de minha única. É seu peito... nunca mais deu sinal.
    O médico corrigiu os óculos como se entendesse rectificar a própria visão. Clareou a voz, para melhor se autorizar. E disse:
    — Senhora, vou dizer: a sua menina já morreu.
    — Morta, a minha menina? Mas, assim...?
    — Esta é a sua maneira de estar morta.
    A senhora escutou, mãos juntas, na educação do colo. Anuindo com o queixo, ia esbugolhando o médico. Todo seu corpo dizia sim, mas ela, dentro do seu centro, duvidava. Pode-se morrer assim com tanta leveza, que nem se nota a retirada da vida? E o médico, lhe amparando, já na porta:
    — Não se entristonhe, a morte é o fim sem finalidade.
    A mãe regressou à casa e encontrou a filha entoando danças, cantarolando canções que nem existem. Se chegou a ela, tocou-lhe como se a miúda inexistisse. A sua pele não desprendia calor.
    — Então, minha querida não escutou nada?
    Ela negou. A mãe percorreu o quarto, vasculhou recantos. Buscava uma pena, o sinal de um pássaro. Mas nada não encontrou. E assim, ficou sendo, então e adiante.
    Cada vez mais fria, a moça brinca, se aquece na torreira do sol. Quando acorda, manhã alta, encontra flores que a mãe depositou ao pé da cama. Ao fim da tarde, as duas, mãe e filha, passeiam pela praça e os velhos descobrem a cabeça em sinal de respeito.
    E o caso se vai seguindo, estória sem história. Uma única, silenciosa, sombra se instalou: de noite, a mãe deixou de dormir. Horas a fio a sua cabeça anda em serviço de escutar, a ver se regressam as vozearias das aves.

',
'https://app.estuda.com/questoes/?id=8490840'),
(1, 'A linguagem poética, o emprego de neologismos e as marcas de oralidade, que podem ser identificados no texto de Mia Couto, caracterizam também a prosa do seguinte escritor brasileiro:', 17, 4, 2023, 2, '','https://app.estuda.com/questoes/?id=8490840'),
(1, 'A linguagem poética, o emprego de neologismos e as marcas de oralidade, que podem ser identificados no texto de Mia Couto, caracterizam também a prosa do seguinte escritor brasileiro:', 18, 4, 2023, 2, '','https://app.estuda.com/questoes/?id=8490840'),
(1, 'A linguagem poética, o emprego de neologismos e as marcas de oralidade, que podem ser identificados no texto de Mia Couto, caracterizam também a prosa do seguinte escritor brasileiro:', 19, 4, 2023, 2, '','https://app.estuda.com/questoes/?id=8490840'),
(1, 'A linguagem poética, o emprego de neologismos e as marcas de oralidade, que podem ser identificados no texto de Mia Couto, caracterizam também a prosa do seguinte escritor brasileiro:', 20, 4, 2023, 2, '','https://app.estuda.com/questoes/?id=8490840');

---------------------------------------------------

-- UNICAMP 2022

insert into alternativas(enunciado, validacao, comentario) values
('a) aceita pela protagonista, mas sua trajetória lhe ensina que o corpo feminino é, no fim das contas, perdição.', 'N', ''),
('b) abandonada pela personagem principal, uma vez que seu marido não se encanta com seus novos ardis.', 'N', ''),
('c) frustrada, pois Rami, ao conhecer suas rivais, percebe que não possui todos os atributos desejáveis.', 'N', ''),
('d) confrontada com a experiência pessoal de Rami e de suas rivais, transformando-as de modo significativo.', 'S', 'd é correta porque as experiências vividas pelas personagens modificam profundamente suas visões sobre o corpo, o casamento e a condição feminina.'),
('e) invalidada, pois a protagonista descobre que o amor independe completamente das relações de poder.', 'N', '');

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values
(1, 'Tendo em vista as várias peripécias vividas por Rami, essa lição é', 21, 1, 2022, 2, 
'
Tudo na vida é mortal, tudo se apaga. Se a tua chama se apaga é em ti que está a falta. Faz o que te digo e magia nenhuma te derrubará nesta vida. Tu és feitiço por excelência e não deves procurar mais magia nenhuma. Corpo de mulher é magia. Força. Fraqueza. Salvação. Perdição. O universo inteiro cabe nas curvas de uma mulher.
',
'https://app.estuda.com/questoes/?id=000000'),
(1, 'Tendo em vista as várias peripécias vividas por Rami, essa lição é', 22, 1, 2022, 2, '','https://app.estuda.com/questoes/?id=000000'),
(1, 'Tendo em vista as várias peripécias vividas por Rami, essa lição é', 23, 1, 2022, 2, '','https://app.estuda.com/questoes/?id=000000'),
(1, 'Tendo em vista as várias peripécias vividas por Rami, essa lição é', 24, 1, 2022, 2, '','https://app.estuda.com/questoes/?id=000000'),
(1, 'Tendo em vista as várias peripécias vividas por Rami, essa lição é', 25, 1, 2022, 2, '','https://app.estuda.com/questoes/?id=000000');

---------------------------------------------------
-- LITERATURA CONTEMPORÂNEA
---------------------------------------------------

-- UNESP 2026

insert into alternativas(enunciado, validacao, comentario) values
('a) desumano do mundo.', 'N', ''),
('b) insondável da vida.', 'N', ''),
('c) irreversível do tempo.', 'S', 'c é correta porque o poema enfatiza constantemente a passagem irreversível do tempo. Expressões como “Mais tarde será tarde” e a referência a Kronos reforçam a impossibilidade de retorno ao passado.'),
('d) enigmático do mundo.', 'N', ''),
('e) imprevisível do tempo.', 'N', '');

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values
(2, 'Logo na estrofe inicial do poema, o eu lírico ressalta o caráter', 26, 4, 2026, 2, 
'
Não creias, Lídia, que nenhum estio1
Por nós perdido possa regressar
                    Oferecendo a flor
                    Que adiamos colher.
 
Cada dia te é dado uma só vez
E no redondo círculo da noite
                    Não existe piedade
                    Para aquele que hesita.

Mais tarde será tarde e já é tarde.
O tempo apaga tudo menos esse
                    Longo indelével rasto2
                    Que o não-vivido deixa.

Não creias na demora em que te medes.
Jamais se detém Kronos3 cujo passo
                    Vai sempre mais à frente
                    Do que o teu próprio passo.

',
'https://app.estuda.com/questoes/?id=15207874'),
(2, 'Logo na estrofe inicial do poema, o eu lírico ressalta o caráter', 27, 4, 2026, 2, '','https://app.estuda.com/questoes/?id=15207874'),
(2, 'Logo na estrofe inicial do poema, o eu lírico ressalta o caráter', 28, 4, 2026, 2, '','https://app.estuda.com/questoes/?id=15207874'),
(2, 'Logo na estrofe inicial do poema, o eu lírico ressalta o caráter', 29, 4, 2026, 2, '','https://app.estuda.com/questoes/?id=15207874'),
(2, 'Logo na estrofe inicial do poema, o eu lírico ressalta o caráter', 30, 4, 2026, 2, '','https://app.estuda.com/questoes/?id=15207874');

---------------------------------------------------

-- FUVEST 2025

insert into alternativas(enunciado, validacao, comentario) values
('a) uma construção histórica proporcionada pela ação humanitária dos colonizadores europeus.', 'N', ''),
('b) um resultado natural da luta dos povos do continente contra a dominação estrangeira.', 'N', ''),
('c) uma região historicamente afetada por graves problemas demográficos e sanitários.', 'N', ''),
('d) um continente definido a partir de critérios políticos e geográficos determinantes.', 'N', ''),
('e) um mosaico composto por relações econômicas, políticas e culturais instáveis.', 'S', 'e é correta porque Mia Couto destaca a diversidade cultural, política e histórica do continente africano.');

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values
(2, 'Ao relatar e comentar o episódio, o escritor moçambicano Mia Couto apresenta a África como', 31, 3, 2025, 3, 
'
 “Aconteceu num debate, num país europeu. Da assistência alguém me lançou a seguinte pergunta:
    - Para si, o que é ser africano?
    Falava-se, inevitavelmente, de identidade versus globalização. Respondi com uma pergunta:
    - E para si, o que é ser europeu?
    O homem gaguejou. Não sabia responder. Mas o interessante é que, para ele, a questão da identidade se colocava naturalmente para os africanos. Não para os europeus. Ele nunca tinha colocado a questão no espelho.
 
Recordo o episódio porque me parece que ele toca uma questão central: quando se fala de África, de qual África estamos falando? Terá o continente africano uma essência facilmente capturável? Haverá uma substância exótica que os caçadores de identidades possam recolher como sendo a alma africana?”

',
'https://app.estuda.com/questoes/?id=14290264'),
(2, 'Ao relatar e comentar o episódio, o escritor moçambicano Mia Couto apresenta a África como', 32, 3, 2025, 3, '','https://app.estuda.com/questoes/?id=14290264'),
(2, 'Ao relatar e comentar o episódio, o escritor moçambicano Mia Couto apresenta a África como', 33, 3, 2025, 3, '','https://app.estuda.com/questoes/?id=14290264'),
(2, 'Ao relatar e comentar o episódio, o escritor moçambicano Mia Couto apresenta a África como', 34, 3, 2025, 3, '','https://app.estuda.com/questoes/?id=14290264'),
(2, 'Ao relatar e comentar o episódio, o escritor moçambicano Mia Couto apresenta a África como', 35, 3, 2025, 3, '','https://app.estuda.com/questoes/?id=14290264');

---------------------------------------------------

-- UNICAMP 2020

insert into alternativas(enunciado, validacao, comentario) values
('a) polifônico, pois, ao considerar todos os pontos de vista das personagens, relativiza a visão de mundo e respeita a privacidade delas.', 'N', ''),
('b) observador, pois dissimula sua avaliação política da realidade ao se mostrar empático ao mundo das personagens.', 'N', ''),
('c) protagonista, pois, ao fazer parte da própria narrativa, assemelha-se às demais personagens e não pode duvidar dos protocolos necessários para contar a história de Portugal.', 'N', ''),
('d) onisciente, pois simula ser tolerante com a pluralidade de vozes narrativas, mas é a singularidade de seu modo de narrar que produz a coesão e a autonomia da narração.', 'S', 'd é correta porque o narrador possui conhecimento abrangente sobre personagens e acontecimentos, além de interferir constantemente no texto com reflexões metanarrativas. Saramago constrói um narrador muito presente, irônico e reflexivo, característica marcante de sua escrita contemporânea.'),
('e) neutro, pois limita-se a registrar os fatos sem interferir na narrativa.', 'N', '');

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values
(2, 'Com base nesse excerto e relacionando-o ao conjunto do romance, é correto afirmar que o narrador é', 36, 1, 2020, 3,
'
Ao descrever a rotina do protagonista Raimundo Silva, o narrador da História do Cerco de Lisboa afirma que só restaram fragmentos dos sonhos noturnos, “imagens insensatas aonde a luz não chega, indevassáveis até para os narradores, que as pessoas mal informadas acreditam terem todos os direitos e disporem de todas as chaves.”
',
'https://app.estuda.com/questoes/?id=1442502'),
(2, 'Com base nesse excerto e relacionando-o ao conjunto do romance, é correto afirmar que o narrador é', 37, 1, 2020, 3, '','https://app.estuda.com/questoes/?id=1442502'),
(2, 'Com base nesse excerto e relacionando-o ao conjunto do romance, é correto afirmar que o narrador é', 38, 1, 2020, 3, '','https://app.estuda.com/questoes/?id=1442502'),
(2, 'Com base nesse excerto e relacionando-o ao conjunto do romance, é correto afirmar que o narrador é', 39, 1, 2020, 3, '','https://app.estuda.com/questoes/?id=1442502'),
(2, 'Com base nesse excerto e relacionando-o ao conjunto do romance, é correto afirmar que o narrador é', 40, 1, 2020, 3, '','https://app.estuda.com/questoes/?id=1442502');

---------------------------------------------------

-- ENEM 2ª Aplicação - Dia 1 (Azul) 2025

insert into alternativas(enunciado, validacao, comentario) values
('a) reflexão sobre o ato de escrever.', 'S', 'a é correta porque o texto possui forte caráter metalinguístico: a autora utiliza a linguagem para refletir sobre o próprio ato de escrever. Clarice transforma a insegurança e o mistério da criação literária em tema central da crônica. O ENEM explora aqui a função metalinguística da linguagem e a autorreflexão típica da literatura contemporânea.'),
('b) preferência pela forma de escrita tradicional.', 'N', ''),
('c) angústia decorrente do empobrecimento da escrita.', 'N', ''),
('d) insatisfação com o resultado final da sua produção escrita.', 'N', ''),
('e) resistência a impressões surgidas ao acaso no processo de escrita.', 'N', '');

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values
(2, 'Nessa crônica, os questionamentos da autora evidenciam uma', 41, 2, 2025, 2, 
'

   Quando não estou escrevendo, eu simplesmente não sei como se escreve. E se não soasse infantil e falsa a pergunta das mais sinceras, eu escolheria um amigo escritor e lhe perguntaria: como é que se escreve? Por que, realmente, como é que se escreve? que é que se diz? e como dizer? e como é que se começa? e que é que se faz com o papel em branco nos defrontando tranquilo? Sei que a resposta, por mais que intrigue, é a única: escrevendo. Sou a pessoa que mais se surpreende ao escrever. Porque, fora das horas em que escrevo, não sei absolutamente escrever. Será que escrever não é um ofício? Não há aprendizagem, então? O que é? Só me considerarei escritora no dia em que eu disser: sei como se escreve.

',
'https://app.estuda.com/questoes/?id=15388195'),
(2, 'Nessa crônica, os questionamentos da autora evidenciam uma', 42, 2, 2025, 2, '','https://app.estuda.com/questoes/?id=15388195'),
(2, 'Nessa crônica, os questionamentos da autora evidenciam uma', 43, 2, 2025, 2, '','https://app.estuda.com/questoes/?id=15388195'),
(2, 'Nessa crônica, os questionamentos da autora evidenciam uma', 44, 2, 2025, 2, '','https://app.estuda.com/questoes/?id=15388195'),
(2, 'Nessa crônica, os questionamentos da autora evidenciam uma', 45, 2, 2025, 2, '','https://app.estuda.com/questoes/?id=15388195');




--VICTOR----
--Barroco---------------------------------------------------------------------------------------------------------------------

-- *1Unesp 2023-1-- 

insert into alternativas(enunciado, validacao, comentario) values 
('a) nostálgico.', 'N', ''),

('b) satírico.', 'S', 'b é correta porque o poema utiliza ironia, crítica social e linguagem mordaz para denunciar problemas da sociedade colonial.
O Barroco brasileiro possui forte tendência satírica em Gregório de Matos, especialmente quando critica a hipocrisia social e política da Bahia.
As demais alternativas não correspondem ao objetivo principal do soneto.'),

('c) metalinguístico.', 'N', ''),

('d) místico', 'N', ''),

('e) encomiástico.', 'N', '');


---Insert da Questão --

--*1 Unsep 2023-1 FACIL --

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values
(3, 'O soneto de Gregório de Matos constitui um exemplo da sua poesia de teor', 46, 4, 2023, 1,
'
Leia o soneto “Descreve o que era naquele tempo a cidade da Bahia”, do poeta Gregório de Matos (1636-1696), para responder à questão.
 
A cada canto um grande conselheiro,
Que nos quer governar cabana e vinha;
Não sabem governar sua cozinha,
E podem governar o mundo inteiro.
 
Em cada porta um bem frequente olheiro,
Que a vida do vizinho e da vizinha
Pesquisa, escuta, espreita e esquadrinha,
Para o levar à praça e ao terreiro.
 
Muitos mulatos desavergonhados,
Trazidos sob os pés os homens nobres¹,
Posta nas palmas toda a picardia,
 
Estupendas usuras nos mercados,
Todos os que não furtam muito pobres:
E eis aqui a cidade da Bahia.

',
'https://app.estuda.com/questoes/?id=8490840'),
(3, 'O soneto de Gregório de Matos constitui um exemplo da sua poesia de teor', 47, 4, 2023, 1,'','https://app.estuda.com/questoes/?id=8490840'),
(3, 'O soneto de Gregório de Matos constitui um exemplo da sua poesia de teor', 48, 4, 2023, 1,'', 'https://app.estuda.com/questoes/?id=8490840'),
(3, 'O soneto de Gregório de Matos constitui um exemplo da sua poesia de teor', 49, 4, 2023, 1,'', 'https://app.estuda.com/questoes/?id=8490840');


-- *2 PUC Campinas 2022 -- 

insert into alternativas(enunciado, validacao, comentario) values 
('a) a falta de uma fé superior, que leva o homem a cultuar divindades toscas de toda ordem. ', 'N', ''),

('b) nossa condição de mortais, criados por Deus mas não habilitados a argui-lo por meio das razões humanas.', 'S', 'b é correta porque expressa uma característica central do Barroco religioso: a submissão do homem diante de Deus.
Padre Antônio Vieira utiliza metáforas bíblicas para reforçar a pequenez humana perante a vontade divina.
A questão exige interpretação filosófica e religiosa típica dos sermões barrocos.'),

('c) a imortalidade da alma, que não deve ser questionada mediante o argumento de que a nossa matéria desvanece.', 'N', ''),

('d) a ousadia de se duvidar da Providência Divina quando se imagina que somos nós os artífices de nossa vida.', 'N', ''),

('e) nossa impiedade religiosa quando cremos que há em nossas emoções a intensidade que faltaria ao plano do divino.', 'N', '');



--*2 PUC Campinas 2022 Médio  --

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values
(3, 'Nesse excerto religioso, de cunho barroco, Padre Vieira vale-se da condição do homem e da sua criação pelo barro para pregar aos fiéis sobre', 50, 5, 2022, 2,

'
Considere este excerto de um sermão do Padre Antônio Vieira, datado de 1640:
    Querer argumentar com Deus, e convencê-Lo com razões, não só dificultoso assunto parece, mas empresa declaradamente impossível [...]. Porventura o barro que está na roda, e entre as mãos do oficial, põe-se às razões com ele e diz-lhe “por que me fazes assim?” Pois se tu és barro, homem mortal, [...] como te atreves a argumentar com a Sabedoria Divina?

'
,
'https://app.estuda.com/questoes/?id=7223970'),
(3, 'Nesse excerto religioso, de cunho barroco, Padre Vieira vale-se da condição do homem e da sua criação pelo barro para pregar aos fiéis sobre', 51, 5, 2022, 2,'', 'https://app.estuda.com/questoes/?id=7223970'),
(3, 'Nesse excerto religioso, de cunho barroco, Padre Vieira vale-se da condição do homem e da sua criação pelo barro para pregar aos fiéis sobre', 52, 5, 2022, 2,'', 'https://app.estuda.com/questoes/?id=7223970'),
(3, 'Nesse excerto religioso, de cunho barroco, Padre Vieira vale-se da condição do homem e da sua criação pelo barro para pregar aos fiéis sobre', 53, 5, 2022, 2,'', 'https://app.estuda.com/questoes/?id=7223970');


-- *3 FUVEST 2014-- 

insert into alternativas(enunciado, validacao, comentario) values 
('a) a Igreja Católica defendia os escravos dos excessos cometidos pelos seus senhores e os incitava a se revoltar.', 'N', ''),

('b) as formas de escravidão nos engenhos eram mais brandas do que em outros setores econômicos, pois ali vigorava uma ética religiosa inspirada na Bíblia.', 'N', ''),

('c) a Igreja Católica apoiava, com a maioria de seus membros, a escravidão dos africanos, tratando, portanto, de justificá-la com base na Bíblia.', 'S', 'c é correta porque o sermão não condena a escravidão em si, mas busca dar sentido religioso ao sofrimento dos escravizados.
Essa postura era comum em parte da Igreja Católica no período colonial.
A Fuvest cobra aqui interpretação histórica associada à literatura barroca e ao contexto social do Brasil colonial.'),

('d) clérigos, como P. Vieira, se mostravam indecisos quanto às atitudes que deveriam tomar em relação à escravidão negra, pois a própria igreja se mantinha neutra na questão.', 'N', ''),

('e) havia formas de discriminação religiosa que se sobrepunham às formas de discriminação religiosa que se sobrepunham às formas de discriminação racial, sendo estas, assim, pouco significativas.', 'N', '');


--*3 Fuvest 2014 Médio  --

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values
(3, 'A partir da leitura do texto acima, escrito pelo padre jesuíta Antônio Vieira em 1633, pode-se afirmar, corretamente, que, nas terras portuguesas da América', 54, 3, 2014, 3,

'
Não há trabalho nem gênero de vida no mundo mais parecido à cruz e à paixão de Cristo, que o vosso em um destes engenhos [...]. A paixão de Cristo parte foi de noite. sem dormir, parte foi de dia sem descansar, e tals são as vossas noites e os vossos dias. Cristo em tudo maltratado, e vós maltratados em tudo. Os ferros, as prisões, os açoites, as chagas, os nomes afrontosos, de tudo isto se compõe a vossa imitação, que, se for acompanhada de paciência, também terá merecimento e martíria[...]. De todos os mistérios da vida, morte e ressueição de Cristo, os que pertencem por condição aos pretos, e como por herança, são as mias dolorosas.
'
,
'https://app.estuda.com/questoes/?id=100690'),
(3, 'A partir da leitura do texto acima, escrito pelo padre jesuíta Antônio Vieira em 1633, pode-se afirmar, corretamente, que, nas terras portuguesas da América', 55, 3, 2014, 3,'', 'https://app.estuda.com/questoes/?id=100690'),
(3, 'A partir da leitura do texto acima, escrito pelo padre jesuíta Antônio Vieira em 1633, pode-se afirmar, corretamente, que, nas terras portuguesas da América', 56, 3, 2014, 3,'', 'https://app.estuda.com/questoes/?id=100690'),
(3, 'A partir da leitura do texto acima, escrito pelo padre jesuíta Antônio Vieira em 1633, pode-se afirmar, corretamente, que, nas terras portuguesas da América', 57, 3, 2014, 3,'', 'https://app.estuda.com/questoes/?id=100690');

-- *4 ENEM 2014-- 

insert into alternativas(enunciado, validacao, comentario) values 
('a) visão cética sobre as relações sociais.', 'N', ''),

('b) preocupação com a identidade brasileira.', 'N', ''),

('c) crítica velada à forma de governo vigente.', 'S', 'c é correta porque o poema utiliza referências bíblicas para fazer uma crítica política indireta, característica muito comum no Barroco.
O autor emprega metáforas religiosas para comentar acontecimentos sociais e políticos do seu tempo.
O ENEM buscou avaliar a relação entre linguagem barroca e crítica social.'),

('d) reflexão sobre os dogmas do cristianismo.', 'N', ''),

('e) questionamento das práticas pagãs na Bahia.', 'N', '');


---Insert da Questão --

--*4 ENEM 2014 Médio  --

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values
(3, 'Com uma elaboração de linguagem e uma visão de mundo que apresentam princípios barrocos, o soneto de Gregório de Matos apresenta temática expressa por', 58, 2, 2014, 2,

'
Quando Deus redimiu da tirania
Da mão do Faraó endurecido
O Povo Hebreu amado, e esclarecido,
Páscoa ficou da redenção do dia.
 
Páscoa de flores, dia de alegria
Àquele povo foi tão afligido
O dia, em que por Deus foi redimido;
Ergo sois vós, Senhor, Deus da Bahia.
 
Pois mandado pela alta Majestade
Nos remiu de tão triste cativeiro,
Nos livrou de tão vil calamidade.
 
Quem pode ser senão um verdadeiro
Deus, que veio estirpar desta cidade
O Faraó do povo brasileiro.

',

'https://app.estuda.com/questoes/?id=80786'),
(3, 'Com uma elaboração de linguagem e uma visão de mundo que apresentam princípios barrocos, o soneto de Gregório de Matos apresenta temática expressa por', 59, 2, 2014, 2,'', 'https://app.estuda.com/questoes/?id=80786'),
(3, 'Com uma elaboração de linguagem e uma visão de mundo que apresentam princípios barrocos, o soneto de Gregório de Matos apresenta temática expressa por', 60, 2, 2014, 2,'','https://app.estuda.com/questoes/?id=80786'),
(3, 'Com uma elaboração de linguagem e uma visão de mundo que apresentam princípios barrocos, o soneto de Gregório de Matos apresenta temática expressa por', 61, 2, 2014, 2,'', 'https://app.estuda.com/questoes/?id=80786');

-- *5 UNICAMP 2011-- 

insert into alternativas(enunciado, validacao, comentario) values 
('a) renascentista, pois criava na colônia uma arte sacra própria do catolicismo reformado, resgatando os ideais clássicos, segundo os padrões do Concílio de Trento.', 'N', ''),

('b) barroca, já que seguia os preceitos da Contrarreforma. Era financiada e encomendada pelas confrarias e criada pelos artífices locais.', 'S', 'b é correta porque resume perfeitamente as características do Barroco no Brasil colonial: arte religiosa,
influência da Contrarreforma e forte participação das confrarias religiosas no financiamento artístico.
A questão mistura história da arte e contexto histórico-religioso, algo muito comum na Unicamp.'),

('c) escolástica, porque seguia as proposições do Concílio de Trento. Os artífices locais, financiados pela Igreja, apenas reproduziam as obras de arte sacra europeias.', 'N', ''),

('d) popular, por ser criada por artífices locais, que incluíam escravos, libertos, mulatos e brancos pobres que se colocavam sob a proteção das confrarias.', 'N', '');

---Insert da Questão --

--*5 UNICAMP 2011 Médio  --

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values
(3, 'Considerando as informações do enunciado, a arte colonial mineira pode ser definida como', 62, 1, 2011, 2, 

'
A arte colonial mineira seguia as proposições do Concílio de Trento (1545-1553), dando visibilidade ao catolicismo reformado. O artífice deveria representar passagens sacras. Não era, portanto, plenamente livre na definição dos traços e temas das obras. Sua função era criar, segundo os padrões da Igreja, as peças encomendadas pelas confrarias, grandes mecenas das artes em Minas Gerais. 
'

,'https://app.estuda.com/questoes/?id=43434'),
(3, 'Considerando as informações do enunciado, a arte colonial mineira pode ser definida como', 63, 1, 2011, 2,'','https://app.estuda.com/questoes/?id=43434'),
(3, 'Considerando as informações do enunciado, a arte colonial mineira pode ser definida como', 64, 1, 2011, 2,'', 'https://app.estuda.com/questoes/?id=43434'),
(3, 'Considerando as informações do enunciado, a arte colonial mineira pode ser definida como', 65, 1, 2011, 2, '','https://app.estuda.com/questoes/?id=43434');

--===============================================================================================================================================================--



--Arcadismo --=================================================================================================================================================--



-- *6 PUC Campinas 2017 Médio -- 

insert into alternativas(enunciado, validacao, comentario) values 
('a) classicista de Claro enigma explora a metafísica da criação.', 'N', ''),

('b) arcádico Tomás Antônio Gonzaga se apresenta a sua amada em Marília de Dirceu.', 'S', 'b é correta porque os versos pertencem claramente ao Arcadismo, movimento que valorizava simplicidade, equilíbrio e idealização amorosa.
Gonzaga utiliza pseudônimos pastoris e cria um ambiente bucólico típico da estética árcade.
As outras opções misturam autores e escolas literárias incompatíveis com as características do poema.'),

('c) barroco Gregório de Matos exalta a vida rústica e simples do campo.', 'N', ''),

('d) simbolista Cruz e Souza expressa o privilégio de seu status social.', 'N', ''),

('e) neoclássico Olavo Bilac lamenta a condição da gente sem letras.', 'N', '');

---Insert da Questão --

--*6 PUC Campinas 2017 Médio  --

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values
(4, 'São versos nos quais o poeta', 66, 5, 2017, 2,

'
Os enciclopedistas constituíram uma pequena elite de letrados e de técnicos, ligados à vida material como elementos de ponta do progresso econômico e também estreitamente vinculados ao aparato estatal, o qual se esforçaram por tornar melhor e mais racional. (...) Por toda a parte na Europa das Luzes, encontramos esta pretensão e esta vontade [dos filósofos] de pôr-se à testa e na direção da sociedade.

',

'https://app.estuda.com/questoes/?id=155870'),
(4, 'São versos nos quais o poeta', 67, 5, 2017, 2,'', 'https://app.estuda.com/questoes/?id=155870'),
(4, 'São versos nos quais o poeta', 68, 5, 2017, 2,'', 'https://app.estuda.com/questoes/?id=155870'),
(4, 'São versos nos quais o poeta', 69, 5, 2017, 2,'','https://app.estuda.com/questoes/?id=155870');


-- *7 UNSEP 2016/2 facil -- 

insert into alternativas(enunciado, validacao, comentario) values 
('a) Arcadismo.', 'S', 'a é correta porque o Arcadismo defendia exatamente esse retorno à natureza e à simplicidade da vida campestre.
O movimento foi influenciado pelo Iluminismo e pelos modelos clássicos greco-romanos.
A questão cobra reconhecimento das características teóricas do movimento literário.'),

('b) Simbolismo.', 'N', ''),

('c) Romantismo.', 'N', ''),

('d) Barroco.', 'N', ''),

('e) Naturalismo.', 'N', '');


-- *7 UNSEP 2016/2 facil -- 

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values
(4, 'O comentário do crítico Massaud Moisés refere-se ao seguinte movimento literário:', 70, 4, 2016, 1, 

'
Os autores deste movimento pregavam a simplicidade, quer nos temas de suas composições, quer como sistema de vida: aplaudindo os que, na Antiguidade e na Renascença, fugiam ao burburinho citadino para se isolar nas vilas, pregavam a “áurea mediocridade”, a dourada mediania existencial, transcorrida sem sobressaltos, sem paixões ou desejos. Regressar à Natureza, fundir-se nela, contemplar-lhe a quietude permanente, buscar as verdades que lhe são imanentes – em suma, perseguir a naturalidade como filosofia de vida.
'

,'https://app.estuda.com/questoes/?id=138825'),
(4, 'O comentário do crítico Massaud Moisés refere-se ao seguinte movimento literário:', 71, 4, 2016, 1,'', 'https://app.estuda.com/questoes/?id=138825'),
(4, 'O comentário do crítico Massaud Moisés refere-se ao seguinte movimento literário:', 72, 4, 2016, 1,'', 'https://app.estuda.com/questoes/?id=138825'),
(4, 'O comentário do crítico Massaud Moisés refere-se ao seguinte movimento literário:', 73, 4, 2016, 1,'', 'https://app.estuda.com/questoes/?id=138825');

-- *8 FUVEST 2025/2 dificil -- 

insert into alternativas(enunciado, validacao, comentario) values 
('a) No poema de Cecília Meireles, a referência tem por objetivo destacar o animal mítico, enquanto na lira de Gonzaga o substantivo se refere a um animal real.', 'N', 'a é correta porque o Arcadismo defendia exatamente esse retorno à natureza e à simplicidade da vida campestre.
O movimento foi influenciado pelo Iluminismo e pelos modelos clássicos greco-romanos.
A questão cobra reconhecimento das características teóricas do movimento literário.'),

('b) No poema de Gonzaga, a referência ao animal mitológico serve para aludir às características heroicas de Glauceste, enquanto, no poema de Cecília Meireles, Pégaso alude à criação poética.', 'N', ''),

('c) Por pretender um tom épico, Cecília Meireles usa o animal mitológico para distinguir a condição heroica do poeta, enquanto Gonzaga se refere às suas diferenças com Glauceste.', 'N', ''),

('d) No poema de Cecília Meireles, a metáfora do cavalo alado indica a evasão da realidade, típica dos poetas árdecos, enquanto, no poema de Gonzaga, a referência ao animal serve para aludir às suas próprias características heroicas.',
'S', 'd é correta porque interpreta adequadamente o valor simbólico do cavalo mitológico nos dois textos.
A Fuvest exige leitura comparativa e conhecimento de intertextualidade.
O candidato precisava compreender tanto o contexto do Arcadismo quanto a releitura moderna feita por Cecília Meireles.'),

('e) A referência ao cavalo alado provoca um efeito de estranhamento no leitor, tendo em vista as características específicas de cada obra poética.', 'N', '');


-- *8 FUVEST 2025/2 dificil -- 

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values
(4, 'Considerando o substantivo Pégaso, presente nos dois excertos, é correto afirmar:', 74, 3, 2025, 3,

'
Leia os trechos das obras Marília de Dirceu e Romanceiro da Inconfidência:

Lira VII (Parte II)
"Meu prezado Glauceste,
Se fazes o conceito
Que, bem que réu, abrigo
A cândida Virtude no meu peito;
Se julgas, digo, que mereço ainda
Da tua mão socorro;
Ah! Vem dar-mo agora,
Agora, sim, que morro!

Não quero que, montado
No Pégaso fogoso,
Venhas com dura lança
Ao monstro infame traspassar, raivoso.
Deixa que viva a pérfida calúnia,
E forje o meu tormento:
Com menos, meu Glauceste,
Com menos me contento."

',

'https://app.estuda.com/questoes/?id=14290256'),
(4, 'Considerando o substantivo Pégaso, presente nos dois excertos, é correto afirmar:', 75, 3, 2025, 3,'', 'https://app.estuda.com/questoes/?id=14290256'),
(4, 'Considerando o substantivo Pégaso, presente nos dois excertos, é correto afirmar:', 76, 3, 2025, 3,'', 'https://app.estuda.com/questoes/?id=14290256'),
(4, 'Considerando o substantivo Pégaso, presente nos dois excertos, é correto afirmar:', 77, 3, 2025, 3,'', 'https://app.estuda.com/questoes/?id=14290256');

-- *9 ENEM 2016 medio -- 

insert into alternativas(enunciado, validacao, comentario) values 
('a) angústia provocada pela sensação de solidão.', 'N', ''),

('b) resignação diante das mudanças do meio ambiente.', 'N', ''),

('c) dúvida existencial em face do espaço desconhecido.', 'N', ''),

('d) intenção de recriar o passado por meio da paisagem.', 'N', 'd é correta porque interpreta adequadamente o valor simbólico do cavalo mitológico nos dois textos.
A Fuvest exige leitura comparativa e conhecimento de intertextualidade.
O candidato precisava compreender tanto o contexto do Arcadismo quanto a releitura moderna feita por Cecília Meireles.'),

('e) empatia entre os sofrimentos do eu e a agonia da terra.', 'S', 'e é correta porque o poema estabelece uma relação entre estado emocional e ambiente natural.
Embora o Arcadismo costume valorizar equilíbrio e serenidade, Cláudio Manuel da Costa apresenta aqui um tom mais melancólico, aproximando a paisagem do sofrimento humano.
O ENEM explorou a interpretação subjetiva da relação homem-natureza.');


-- *9 ENEM 2016 medio -- 

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values
(4, 'No soneto de Cláudio Manuel da Costa, a contemplação da paisagem permite ao eu lírico uma reflexão em que  transparece uma', 78, 2, 2016, 2,
'
Soneto VII
 Onde estou? Este sítio desconheço:
Quem fez tão diferente aquele prado?
Tudo outra natureza tem tomado;
E em contemplá-lo tímido esmoreço.
 
Uma fonte aqui houve; eu não me esqueço
De estar a ela um dia reclinado:
Ali em vale um monte está mudado: 
Quanto pode dos anos o progresso!
 
Árvores aqui vi tão florescentes,
Que faziam perpétua a primavera:
Nem troncos vejo agora decadentes.
Eu me engano: a região esta não era;
Mas que venho a estranhar, se estão presentes
Meus males, com que tudo degenera!

',
'https://app.estuda.com/questoes/?id=125336'),
(4, 'No soneto de Cláudio Manuel da Costa, a contemplação da paisagem permite ao eu lírico uma reflexão em que  transparece uma', 79, 2, 2016, 2,'', 'https://app.estuda.com/questoes/?id=125336'),
(4, 'No soneto de Cláudio Manuel da Costa, a contemplação da paisagem permite ao eu lírico uma reflexão em que  transparece uma', 80, 2, 2016, 2,'', 'https://app.estuda.com/questoes/?id=125336'),
(4, 'No soneto de Cláudio Manuel da Costa, a contemplação da paisagem permite ao eu lírico uma reflexão em que  transparece uma', 81, 2, 2016, 2,'', 'https://app.estuda.com/questoes/?id=125336');


----ISABELLA----

--inesrts questoes -------------

--UNESP Conhecimentos Gerais 2025/1  --
insert into alternativas(enunciado, validacao, comentario) values 
('A) "detonava” (2o parágrafo).', 'S', 'A é correta porque o verbo foi empregado metaforicamente para intensificar a ideia de crítica agressiva feita por André Breton no manifesto surrealista. As demais opções aparecem em sentido literal dentro do contexto do artigo. A questão avalia interpretação semântica e linguagem figurada.'),
('B) “Augurou” (3o parágrafo).', 'N', ''),
('C) “logrou” (3o parágrafo).', 'N', ''),
('D) “proclamava” (2o parágrafo).', 'N', ''),
('E) “pareça” (1o parágrafo).', 'N', '');

--PUC-Campinas Direito 2018 --
insert into alternativas(enunciado, validacao, comentario) values 
('A) futurismo, movimento artístico e literário surgido na Itália, marcado pela publicação do Manifesto Futurista de Filippo Marinetti, que anunciava uma nova ordem após a destruição massiva provocada pela guerra.', 'N', ''),
('B) surrealismo, vanguarda que despontou na França, bastante influenciada pela psicanálise, que teve como um de seus principais expoentes André Breton e valorizava os impulsos do inconsciente ante a crise da racionalidade provocada pela guerra. ', 'S', 'b é correta porque descreve precisamente os fundamentos históricos e artísticos do Surrealismo. André Breton foi o principal teórico do movimento, e a valorização do inconsciente é uma de suas marcas centrais. As outras alternativas apresentam erros históricos ou confundem características de diferentes vanguardas.'),
('C) expressionismo, movimento artístico que aflorou na Alemanha, liderado por Pablo Picasso, voltado à denúncia realista do terrível quadro social provocado pela derrota desse país na guerra.', 'N', ''),
('D) impressionismo, gênero pictórico que emergiu nos Países Baixos e na França, marcado pela subjetividade, pela melancolia e pela angústia suscitados nos indivíduos traumatizados pela guerra.', 'N', ''),
('E) fauvismo, corrente artística cujo nome deriva de “fauve”, fera em francês, que tinha por objetivo retratar o mundo bárbaro, não civilizado, porém exótico e capaz de apresentar novos paradigmas de modernidade à Europa arrasada após a guerra.', 'N', '');

--PUC-Campinas Direito 2015 --
insert into alternativas(enunciado, validacao, comentario) values 
('A) da poesia condoreira e da lírica simbolista.', 'N', ''),
('B) da Antropofagia de Oswald de Andrade e da poesia concreta de Augusto de Campos.', 'S', 'b é correta porque os dois movimentos exerceram papel de vanguarda na literatura brasileira, propondo renovação estética radical. O Modernismo de Oswald de Andrade rompeu com padrões culturais europeus, enquanto a poesia concreta revolucionou a estrutura visual e verbal do poema. A questão exige entendimento do conceito de “vanguarda” como ruptura estética.'),
('C) da sátira de Gregório de Matos e da lírica intimista de Álvares de Azevedo.', 'N', ''),
('D) do romantismo de Gonçalves de Magalhães e de poetas da geração de 45', 'N', ''),
('E) do parnasianismo de Olavo Bilac e do saudosismo de Casimiro de Abreu.', 'N', '');


--UNESP Conhecimentos Gerais 2025/1 --
insert into alternativas(enunciado, validacao, comentario) values 
('A) “A língua sem arcaísmos, sem erudição.” (4o parágrafo)', 'N', ''),
('B) “O quadro histórico, uma aberração.” (5o parágrafo) ', 'S', 'b é correta porque ocorre a supressão de um verbo facilmente identificável pelo contexto. O trecho completo seria “O quadro histórico era uma aberração”. A questão explora a diferença entre frases nominais e figuras de sintaxe, especialmente a zeugma.'),
('C) “Os casebres de açafrão e de ocre nos verdes da Favela, sob o azul cabralino, são fatos estéticos.” (1o parágrafo)', 'N', ''),
('D) “O vatapá, o ouro e a dança.” (2o parágrafo)', 'N', ''),
('E) “A reação contra o assunto invasor, diverso da finalidade.” (5o parágrafo)', 'N', '');

--PUC-Campinas Demais Cursos 2022 --
insert into alternativas(enunciado, validacao, comentario) values 
('A) Os anos seguintes à proclamação da Independência (1º parágrafo) ', 'N', ''),
('B) capaz de gerir a pátria recém-emancipada (1º parágrafo)', 'N', ''),
('C) em oposição à portuguesa (1º parágrafo) ', 'C', 'c é correta porque a expressão elimina um termo já mencionado anteriormente, evitando repetição. A elipse é muito usada para tornar o texto mais fluido e coeso. A questão exige atenção à estrutura sintática e à recuperação contextual dos termos omitidos.'),
('D) Os debates transcorreram de forma apaixonada (2º parágrafo) ', 'N', ''),
('E) o país precisava de uma consciência jurídica (1º parágrafo) ', 'N', '');

--ENEM 2° Dia (Amarela) 2013 --
insert into alternativas(enunciado, validacao, comentario) values 
('A) "[...] a palavra gripe nos chegou após uma série de contágios entre línguas."', 'N', ''),
('B) "Partiu da Itália em 1743 a epidemia de gripe [...]".', 'N', ''),
('C) "O primeiro era um termo derivado do latim medieval influentia, que significava \"influência dos astros sobre os homens\" "."', 'N', ''),
('D) "O segundo era apenas a forma nominal do verbo gripper [...]".', 'N', ''),
('E) "Supõe-se que fizesse referência ao modo violento como o vírus se apossa do organismo infectado."', 'S', 'E é correta porque a compreensão do sujeito depende da retomada contextual. O ENEM cobra aqui mecanismos de coesão textual, especialmente a elipse como recurso para evitar repetições e manter a continuidade do texto.');

--FUVEST (USP) 2013  --
insert into alternativas(enunciado, validacao, comentario) values 
('A) Os prefixos das palavras “imposição” e “imparcial” têm o mesmo sentido.', 'N', ''),
('B) As palavras “postulado” e “crença” foram usadas no texto como sinônimas.', 'N', ''),
('C) A norma-padrão condena o uso de “essa”, no trecho “essa opinião”, pois, nesse caso, o correto seria usar “esta”.', 'N', ''),
('D) A vírgula empregada no trecho “e a difusão desses conhecimentos, a mais completa” indica que, aí, ocorre a elipse de um verbo.', 'S', 'd é correta porque identifica precisamente a elipse verbal marcada pela vírgula. A Fuvest costuma cobrar análise sintática detalhada e compreensão refinada da norma-padrão. As demais alternativas apresentam interpretações incorretas de semântica, coesão ou gramática.'),
('E) O pronome sublinhado em “que os tornem” tem como referente o substantivo “termos”.', 'N', '');


--inserts questoes--

--UNESP Conhecimentos Gerais 2025/1 --

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values 
(5, 'Está empregado em sentido figurado o seguinte verbo sublinhado no artigo:', 82, 4, 2025, 1,
'
Para responder à questão, leia um trecho do artigo “Quantos jovens sabem que o adjetivo ‘surreal’ deriva de um movimento centenário?”, do escritor e jornalista Sérgio Augusto, publicado em 25.02.2024.
    Quantos de nossos jovens saberão que o adjetivo “surreal”, por eles usado a torto e a direito para qualificar qual quer coisa que lhes pareça absurda, deriva de um dos movimentos de vanguarda mais controversos e influentes do século passado? Tão do século passado, que está fazendo 100 anos. O surrealismo, fruto de uma época quase tão conturbada quanto a nossa e também assolada por uma pandemia (a gripe espanhola), nasceu oficialmente em 1924, impulsionado pelo manifesto de André Breton.
    Nesse manifesto, Breton detonava o equilíbrio, o realismo (“hostil a todo impulso de liberação intelectual e moral” e refúgio dos medíocres), proclamava a prevalência absoluta do sonho, do inconsciente, do instinto e do desejo, pregava a renovação de todos os valores filosóficos, morais, políticos e científicos, preconizando uma nova maneira radical de ver as artes, o mundo – e a vida.
    “Não é o medo da loucura que nos vai obrigar a hastear a meio pau a bandeira da imaginação”, ameaçava Breton numa das melhores imprecações do manifesto, visceralmente antimilitarista (a Grande Guerra terminara seis anos antes) e anticlerical. Porém, esperançoso. Augurou que um dia a poesia decretasse o fim do dinheiro, utopia que a poesia não logrou, nem o Pix deverá consumar.


',
'https://app.estuda.com/questoes/?id=14468816'),
(5, 'Está empregado em sentido figurado o seguinte verbo sublinhado no artigo:', 83, 4, 2025, 1,'', 'https://app.estuda.com/questoes/?id=14468816'),
(5, 'Está empregado em sentido figurado o seguinte verbo sublinhado no artigo:', 84, 4, 2025, 1,'', 'https://app.estuda.com/questoes/?id=14468816'),
(5, 'Está empregado em sentido figurado o seguinte verbo sublinhado no artigo:', 85, 4, 2025, 1,'', 'https://app.estuda.com/questoes/?id=14468816'),
(5, 'Está empregado em sentido figurado o seguinte verbo sublinhado no artigo:', 86, 4, 2025, 1,'', 'https://app.estuda.com/questoes/?id=14468816');


--PUC-Campinas Direito 2018 --
insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values 
(5, 'Dentre as vanguardas artísticas europeias que emergiram no entreguerras, destaca-se o ', 87, 5, 2018, 2,
'
Passadas tantas décadas, estamos de novo preocupados com a modernidade de 22. Os fragmentos futuristas de Miramar e a rapsódia de Macunaíma 
são apontados sempre como altos modelos de vanguarda literária. Mas e o que veio depois? Nas melhores obras de autores como Guimarães Rosa, 
Clarice Lispector, Dalton Trevisan, João Cabral de Melo Neto, Ariano Suassuna, já se desfaz aquela mistura ideológica e datada de mitologia 
e tecnicismo que o movimento de 22 começou a propor e algumas vanguardas de 60 repetiram, até virarem em esquema e norma. Saber descobrir o 
sentido ora especular, ora resistente dessa literatura moderna sem modernismo é uma das tarefas prioritárias da crítica brasileira. 
', 

'https://app.estuda.com/questoes/?id=155769'),
(5, 'Dentre as vanguardas artísticas europeias que emergiram no entreguerras, destaca-se o ', 88, 5, 2018, 2,'', 'https://app.estuda.com/questoes/?id=155769'),
(5, 'Dentre as vanguardas artísticas europeias que emergiram no entreguerras, destaca-se o ', 89, 5, 2018, 2,'', 'https://app.estuda.com/questoes/?id=155769'),
(5, 'Dentre as vanguardas artísticas europeias que emergiram no entreguerras, destaca-se o ', 90, 5, 2018, 2,'', 'https://app.estuda.com/questoes/?id=155769'),
(5, 'Dentre as vanguardas artísticas europeias que emergiram no entreguerras, destaca-se o ', 91, 5, 2018, 2,'', 'https://app.estuda.com/questoes/?id=155769');


--PUC-Campinas Direito 2015 --
insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values 
(5, 'A denominação vanguarda, tal como definida no texto, aplica-se a movimentos artísticos tão distintos quanto separados no tempo histórico. É o que se pode comprovar examinando as obras representativas', 92, 5, 2015, 2,
'
O termo vanguarda designava originalmente a posição dos guerreiros que iam à frente, nas batalhas. Mais tarde, já no campo da arte, passou a identificar a posição de criadores que, preocupados com uma completa inovação estética,
buscavam adiantar-se ao seu tempo e propunham, quando não impunham, novos paradigmas para a linguagem artística. No Brasil do século XX há que se destacar o papel de vanguarda cultural e artística do movimento modernista de 22, por
sua vez inspirado por vanguardas europeias, e a radical atuação vanguardista dos poetas concretos, cujos manifestos datam da década de 50 − década em que a economia e a política nacional também buscaram modernizar-se.
', 

'https://app.estuda.com/questoes/?id=155769'),
(5, 'A denominação vanguarda, tal como definida no texto, aplica-se a movimentos artísticos tão distintos quanto separados no tempo histórico. É o que se pode comprovar examinando as obras representativas', 93, 5, 2015, 2,'', 'https://app.estuda.com/questoes/?id=155769'),
(5, 'A denominação vanguarda, tal como definida no texto, aplica-se a movimentos artísticos tão distintos quanto separados no tempo histórico. É o que se pode comprovar examinando as obras representativas', 94, 5, 2015, 2,'', 'https://app.estuda.com/questoes/?id=155769'),
(5, 'A denominação vanguarda, tal como definida no texto, aplica-se a movimentos artísticos tão distintos quanto separados no tempo histórico. É o que se pode comprovar examinando as obras representativas', 95, 5, 2015, 2,'', 'https://app.estuda.com/questoes/?id=155769'),
(5, 'A denominação vanguarda, tal como definida no texto, aplica-se a movimentos artísticos tão distintos quanto separados no tempo histórico. É o que se pode comprovar examinando as obras representativas', 96, 5, 2015, 2,'', 'https://app.estuda.com/questoes/?id=155769');


--UNESP Conhecimentos Gerais 2025/1 --
insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values 
(6, 'Emprega-se vírgula para assinalar a supressão de um verbo no seguinte trecho:', 97, 4 , 2025, 2, 
'Para responder à questão, leia um trecho do Manifesto da Poesia Pau-Brasil, de Oswald de Andrade, publicado há exatos 100 anos, em 1924.
     A poesia existe nos fatos. Os casebres de açafrão e de ocre nos verdes da Favela, sob o azul cabralino, são fatos estéticos.
    O Carnaval no Rio é o acontecimento religioso da raça. Pau-Brasil. Wagner submerge ante os cordões de Botafogo. Bárbaro e nosso. A formação étnica rica. Riqueza vegetal. O minério. A cozinha. O vatapá, o ouro e a dança. [...]
    A nunca exportação de poesia. A poesia anda oculta nos cipós maliciosos da sabedoria. Nas lianas1 da saudade universitária. [...]
    A língua sem arcaísmos, sem erudição. Natural e neoló gica. A contribuição milionária de todos os erros. Como falamos. Como somos. [...]
    A reação contra o assunto invasor, diverso da finalidade. A peça de tese era um arranjo monstruoso. O romance de ideias, uma mistura. O quadro histórico, uma aberração. A escultura eloquente, um pavor sem sentido.

',

'https://app.estuda.com/questoes/?id=14468800'),
(6, 'Emprega-se vírgula para assinalar a supressão de um verbo no seguinte trecho:', 98, 4 , 2025, 2,'', 'https://app.estuda.com/questoes/?id=14468800'),
(6, 'Emprega-se vírgula para assinalar a supressão de um verbo no seguinte trecho:', 99, 4 , 2025, 2,'', 'https://app.estuda.com/questoes/?id=14468800'),
(6, 'Emprega-se vírgula para assinalar a supressão de um verbo no seguinte trecho:', 100, 4 , 2025, 2,'', 'https://app.estuda.com/questoes/?id=14468800'),
(6, 'Emprega-se vírgula para assinalar a supressão de um verbo no seguinte trecho:', 101, 4 , 2025, 2,'', 'https://app.estuda.com/questoes/?id=14468800');


--PUC-Campinas Demais Cursos 2022 --
insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values 
(6, 'O autor recorreu à elipse – omissão de uma palavra que se subentende – no seguinte trecho:', 102, 5, 2022, 2,
'Para responder a questão, baseie-se no texto abaixo.
    Os anos seguintes à proclamação da Independência, em 7 de setembro de 1822, foram marcados por agitações políticas e intensas negociações sobre a criação da nação brasileira e a definição de um perfil de Estado nacional. Era preciso investir na formação de uma elite intelectual capaz de gerir a pátria recém-emancipada, instituindo-lhe uma identidade própria, em oposição à portuguesa. Mais do que novas leis, o país precisava de uma consciência jurídica, que deveria emanar de cursos estabelecidos em território nacional. Foram esses, entre outros, os argumentos que deram o tom das discussões políticas que culminaram nas duas primeiras faculdades de direito do Brasil, em agosto de 1827, em São Paulo e Recife. “A criação de escolas de direito nas regiões Sul e Norte, como se dizia à época, pretendia integrar as diferentes regiões do país, fortalecendo a unidade territorial”, explica a advogada e historiadora Ana Paula Araújo de Holanda, da Universidade de Fortaleza, Ceará.
     A proposta de criação de um curso de direito foi apresentada em 1823. Tratava-se de um pedido de brasileiros matriculados na Universidade de Coimbra, em Portugal, onde a maioria dos que pretendiam seguir nas profissões jurídicas estudava. O projeto, apresentado pelo advogado Fernandes Pinheiro, foi encaminhado para debate na Assembleia, e logo iniciaram-se as divergências sobre a localização dos cursos. Os debates transcorreram de forma apaixonada. “Os parlamentares advogavam em favor de suas províncias de origem, já que desses cursos sairia a elite política do país”, comenta a advogada e historiadora Bistra Stefanova Apostolova, da Faculdade de Direito da Universidade de Brasília. O projeto aprovado na Assembleia Geral, no entanto, não rompeu totalmente com a tradição jurídica portuguesa. Houve desencontros entre as intenções dos parlamentares e a prática, segundo Bistra. Adotaram-se provisoriamente os Estatutos da Universidade de Coimbra.
    Ambas as faculdades tornaram-se importantes polos inspiradores das artes literárias e poéticas nacionais, contribuindo para a construção da identidade nacional. As instituições também foram importantes para os principais movimentos cívicos, literários e políticos que se seguiram ao longo das décadas no país, como os que levaram à proclamação da República, em 1889, e à Abolição, um ano antes.

', 
'https://app.estuda.com/questoes/?id=7216392 '),
(6, 'O autor recorreu à elipse – omissão de uma palavra que se subentende – no seguinte trecho:', 103, 5, 2022, 2,'', 'https://app.estuda.com/questoes/?id=7216392 '),
(6, 'O autor recorreu à elipse – omissão de uma palavra que se subentende – no seguinte trecho:', 104, 5, 2022, 2,'', 'https://app.estuda.com/questoes/?id=7216392 '),
(6, 'O autor recorreu à elipse – omissão de uma palavra que se subentende – no seguinte trecho:', 105, 5, 2022, 2,'', 'https://app.estuda.com/questoes/?id=7216392 '),
(6, 'O autor recorreu à elipse – omissão de uma palavra que se subentende – no seguinte trecho:', 106, 5, 2022, 2,'', 'https://app.estuda.com/questoes/?id=7216392 ');


--ENEM 2° Dia (Amarela) 2013 --
insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values 
(6, 'O fragmento do texto em que há coesão por elipse do sujeito é:', 107, 2, 2013, 2,
'Gripado, penso entre espirros em como a palavra gripe nos chegou após uma série de contágios entre línguas. Partiu da Itália 
em 1743 a epidemia de gripe que disseminou pela Europa, além do vírus propriamente dito, dois vocábulos virais: o italiano influenza e o 
francês grippe. O primeiro era um termo derivado do latim medieval influentia, que significava “influência dos astros sobre os homens”. 
O segundo era apenas a forma nominal do verbo gripper, isto é, “agarrar”. Supõe-se que fizesse referência ao modo violento como o vírus
se apossa do organismo infectado.

', 'https://app.estuda.com/questoes/?id=75983'),
(6, 'O fragmento do texto em que há coesão por elipse do sujeito é:', 108, 2, 2013, 2,'', 'https://app.estuda.com/questoes/?id=75983'),
(6, 'O fragmento do texto em que há coesão por elipse do sujeito é:', 109, 2, 2013, 2,'', 'https://app.estuda.com/questoes/?id=75983'),
(6, 'O fragmento do texto em que há coesão por elipse do sujeito é:', 110, 2, 2013, 2,'', 'https://app.estuda.com/questoes/?id=75983'),
(6, 'O fragmento do texto em que há coesão por elipse do sujeito é:', 111, 2, 2013, 2,'', 'https://app.estuda.com/questoes/?id=75983');


--FUVEST (USP) 2013 --
insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values 
(6, 'Dos seguintes comentários linguísticos sobre diferentes trechos do texto, o único correto é:', 112, 3, 2013, 3,
'A essência da teoria democrática é a supressão de qualquer imposição de classe, fundada no postulado ou na crença de que os
conflitos e problemas humanos — econômicos, políticos, ou sociais — são solucionáveis pela educação, isto é, pela cooperação 
voluntária, mobilizada pela opinião pública esclarecida. Está claro que essa opinião pública terá de ser formada à luz dos melhores 
conhecimentos existentes e, assim, a pesquisa científica nos campos das ciências naturais e das chamadas ciências sociais deverá se 
fazer a mais ampla, a mais vigorosa, a mais livre, e a difusão desses conhecimentos, a mais completa, a mais imparcial e em termos que 
os tornem acessíveis a todos.

', 'https://app.estuda.com/questoes/?id=44255'),
(6, 'Dos seguintes comentários linguísticos sobre diferentes trechos do texto, o único correto é:', 113, 3, 2013, 3,'', 'https://app.estuda.com/questoes/?id=44255'),
(6, 'Dos seguintes comentários linguísticos sobre diferentes trechos do texto, o único correto é:', 114, 3, 2013, 3,'', 'https://app.estuda.com/questoes/?id=44255'),
(6, 'Dos seguintes comentários linguísticos sobre diferentes trechos do texto, o único correto é:', 115, 3, 2013, 3,'', 'https://app.estuda.com/questoes/?id=44255'),
(6, 'Dos seguintes comentários linguísticos sobre diferentes trechos do texto, o único correto é:', 116, 3, 2013, 3,'', 'https://app.estuda.com/questoes/?id=44255');




--ENEM 1ª Aplicação - 2° Dia 2016 --

insert into alternativas(enunciado, validacao, comentario) values 
('a) ressaltar a importância da intertextualidade.', 'N', ''),
('b) propor leituras diferentes das previsíveis.', 'N', ''),
('c) apresentar o ponto de vista da autora.', 'N', ''),
('d) discorrer sobre o ato de leitura.', 'S', 'd é correta porque o foco do texto é o próprio ato de ler.
A autora analisa a leitura como processo de interpretação e construção de significado, característica típica da função metalinguística da linguagem.
As outras alternativas aparecem no texto, mas não explicam diretamente a presença da metalinguagem.'),
('e) focar a participação do leitor.', 'N', '');

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values 
(7, 'Nesse texto, a autora apresenta reflexões sobre o processo de produção de sentidos, valendo-se da metalinguagem. Essa função da linguagem torna-se evidente pelo fato de o texto', 117, 2, 2016, 1,'
Ler não é decifrar, como num jogo de adivinhações, o sentido de um texto. É, a partir do texto, ser capaz de atribuir-lhe significado, conseguir relacioná-lo a todos os outros textos significativos para cada um, reconhecer nele o tipo de leitura que o seu autor pretendia e, dono da própria vontade, entregar-se a essa leitura, ou rebelar-se contra ela, propondo uma outra não prevista.
', 
'https://app.estuda.com/questoes/?id=125327'),
(7, 'Nesse texto, a autora apresenta reflexões sobre o processo de produção de sentidos, valendo-se da metalinguagem. Essa função da linguagem torna-se evidente pelo fato de o texto', 118, 2, 2016, 1,'', 'https://app.estuda.com/questoes/?id=125327'),
(7, 'Nesse texto, a autora apresenta reflexões sobre o processo de produção de sentidos, valendo-se da metalinguagem. Essa função da linguagem torna-se evidente pelo fato de o texto', 119, 2, 2016, 1,'', 'https://app.estuda.com/questoes/?id=125327'),
(7, 'Nesse texto, a autora apresenta reflexões sobre o processo de produção de sentidos, valendo-se da metalinguagem. Essa função da linguagem torna-se evidente pelo fato de o texto', 120, 2, 2016, 1,'', 'https://app.estuda.com/questoes/?id=125327'),
(7, 'Nesse texto, a autora apresenta reflexões sobre o processo de produção de sentidos, valendo-se da metalinguagem. Essa função da linguagem torna-se evidente pelo fato de o texto', 121, 2, 2016, 1,'', 'https://app.estuda.com/questoes/?id=125327');

--ENEM 2014 --

insert into alternativas(enunciado, validacao, comentario) values 
('a) estratégia para manutenção do senso comum.', 'N', ''),
('b) prioridade em sanar a incompreensão.', 'N',''),
('c) necessidade de publicidade das informações.', 'N',''),
('d) forma de construção colaborativa de conhecimento.', 'S', 'd é correta porque o texto destaca a participação coletiva na construção do hipertexto.
A ideia principal é que o conhecimento deixa de ser individual e passa a ser produzido colaborativamente em redes interligadas.
O ENEM cobra aqui interpretação de texto associada à cultura digital e às tecnologias da informação.'),
('e) urgência em se estabelecer o diálogo entre pessoas.', 'N', '');

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values 
(7, 'Constata-se que, nessa relação, há uma', 122, 2, 2014, 2,'
    O papel do hipertexto é exatamente o de reunir, não apenas os textos, mas também as redes de associações, anotações e comentários às quais eles são vinculados pelas pessoas. Ao mesmo tempo, a construção do senso comum encontra-se exposta e como que materializada: a elaboração coletiva de um hipertexto.
    Trabalhar, viver, conversar fraternalmente com outros seres, cruzar um pouco por sua história, isto significa, entre outras coisas, construir uma bagagem de referências e associações comuns, uma rede hipertextual unificada, um texto compartilhado, capaz de diminuir os riscos de incompreensão.
', 'https://app.estuda.com/questoes/?id=6954875'),
(7, 'Constata-se que, nessa relação, há uma', 123, 2, 2014, 2, '','https://app.estuda.com/questoes/?id=6954875'),
(7, 'Constata-se que, nessa relação, há uma', 124, 2, 2014, 2,'', 'https://app.estuda.com/questoes/?id=6954875'),
(7, 'Constata-se que, nessa relação, há uma', 125, 2, 2014, 2,'', 'https://app.estuda.com/questoes/?id=6954875'),
(7, 'Constata-se que, nessa relação, há uma', 126, 2, 2014, 2,'', 'https://app.estuda.com/questoes/?id=6954875');


--Thiago--


--ENEM 1ª Aplicação - 2° Dia 2016 --

insert into alternativas(enunciado, validacao, comentario) values 
('a) ressaltar a importância da intertextualidade.', 'N', ''),
('b) propor leituras diferentes das previsíveis.', 'N', ''),
('c) apresentar o ponto de vista da autora.', 'N', ''),
('d) discorrer sobre o ato de leitura.', 'S', 'd é correta porque o foco do texto é o próprio ato de ler.
A autora analisa a leitura como processo de interpretação e construção de significado, característica típica da função metalinguística da linguagem.
As outras alternativas aparecem no texto, mas não explicam diretamente a presença da metalinguagem.'),
('e) focar a participação do leitor.', 'N', '');

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values 
(7, 'Nesse texto, a autora apresenta reflexões sobre o processo de produção de sentidos, valendo-se da metalinguagem. Essa função da linguagem torna-se evidente pelo fato de o texto', 117, 2, 2016, 1,'
Ler não é decifrar, como num jogo de adivinhações, o sentido de um texto. É, a partir do texto, ser capaz de atribuir-lhe significado, conseguir relacioná-lo a todos os outros textos significativos para cada um, reconhecer nele o tipo de leitura que o seu autor pretendia e, dono da própria vontade, entregar-se a essa leitura, ou rebelar-se contra ela, propondo uma outra não prevista.
', 
'https://app.estuda.com/questoes/?id=125327'),
(7, 'Nesse texto, a autora apresenta reflexões sobre o processo de produção de sentidos, valendo-se da metalinguagem. Essa função da linguagem torna-se evidente pelo fato de o texto', 118, 2, 2016, 1,'', 'https://app.estuda.com/questoes/?id=125327'),
(7, 'Nesse texto, a autora apresenta reflexões sobre o processo de produção de sentidos, valendo-se da metalinguagem. Essa função da linguagem torna-se evidente pelo fato de o texto', 119, 2, 2016, 1,'', 'https://app.estuda.com/questoes/?id=125327'),
(7, 'Nesse texto, a autora apresenta reflexões sobre o processo de produção de sentidos, valendo-se da metalinguagem. Essa função da linguagem torna-se evidente pelo fato de o texto', 120, 2, 2016, 1,'', 'https://app.estuda.com/questoes/?id=125327'),
(7, 'Nesse texto, a autora apresenta reflexões sobre o processo de produção de sentidos, valendo-se da metalinguagem. Essa função da linguagem torna-se evidente pelo fato de o texto', 121, 2, 2016, 1,'', 'https://app.estuda.com/questoes/?id=125327');


--ENEM 2014 --

insert into alternativas(enunciado, validacao, comentario) values 
('a) estratégia para manutenção do senso comum.', 'N', ''),
('b) prioridade em sanar a incompreensão.', 'N',''),
('c) necessidade de publicidade das informações.', 'N',''),
('d) forma de construção colaborativa de conhecimento.', 'S', 'd é correta porque o texto destaca a participação coletiva na construção do hipertexto.
A ideia principal é que o conhecimento deixa de ser individual e passa a ser produzido colaborativamente em redes interligadas.
O ENEM cobra aqui interpretação de texto associada à cultura digital e às tecnologias da informação.'),
('e) urgência em se estabelecer o diálogo entre pessoas.', 'N', '');

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values 
(7, 'Constata-se que, nessa relação, há uma', 122, 2, 2014, 2,'
    O papel do hipertexto é exatamente o de reunir, não apenas os textos, mas também as redes de associações, anotações e comentários às quais eles são vinculados pelas pessoas. Ao mesmo tempo, a construção do senso comum encontra-se exposta e como que materializada: a elaboração coletiva de um hipertexto.
    Trabalhar, viver, conversar fraternalmente com outros seres, cruzar um pouco por sua história, isto significa, entre outras coisas, construir uma bagagem de referências e associações comuns, uma rede hipertextual unificada, um texto compartilhado, capaz de diminuir os riscos de incompreensão.
', 'https://app.estuda.com/questoes/?id=6954875'),
(7, 'Constata-se que, nessa relação, há uma', 123, 2, 2014, 2, '','https://app.estuda.com/questoes/?id=6954875'),
(7, 'Constata-se que, nessa relação, há uma', 124, 2, 2014, 2,'', 'https://app.estuda.com/questoes/?id=6954875'),
(7, 'Constata-se que, nessa relação, há uma', 125, 2, 2014, 2,'', 'https://app.estuda.com/questoes/?id=6954875'),
(7, 'Constata-se que, nessa relação, há uma', 126, 2, 2014, 2,'', 'https://app.estuda.com/questoes/?id=6954875');

--ENEM 1ª Aplicação - 2° Dia 2016 --


insert into alternativas(enunciado, validacao, comentario) values 
('a) contraste entre o local de nascimento e a escolha pelo gênero samba.', 'S', 'a é correta porque o principal recurso argumentativo usado pelo autor é o contraste inesperado entre a origem cultural do artista e o gênero musical que ele escolheu.
Esse contraste reforça a originalidade e a qualidade de Túlio Piva como sambista.
O ENEM explora aqui estratégias argumentativas em textos de crítica cultural.'),
('b)  exemplo de temáticas gaúchas abordadas nas letras de sambas.', 'N',''),
('c) alusão a gêneros musicais brasileiros e argentinos.', 'N',''),
('d) comparação entre sambistas de diferentes regiões..', 'N', ''),
('e) aproximação entre a cultura brasileira e a argentina.', 'N', '');

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values 
(7, 'O texto é um trecho da crítica musical sobre a obra de Túlio Piva. Para enfatizar a qualidade do artista, usou-se como recurso argumentativo o(a)', 127, 2, 2016, 2,'
A obra de Túlio Piva poderia ser objeto de estudo nos bancos escolares, ao lado de Noel, Ataulfo e Lupicínio. Se o criador optou por permanecer em sua querência — Santiago, e depois Porto Alegre, a obra alçou voos mais altos, com passagens na Rússia, Estados Unidos e Venezuela. Tem que ter mulata, seu samba maior, é coisa de craque. Um retrato feito de ritmo e poesia, uma ode ao gênero que amou desde sempre. E o paradoxo: misto de gaúcho e italiano, nascido na fronteira com a Argentina, falando de samba, morro e mulata, com categoria. E que categoria! Uma batida de violão que fez história. O tango transmudado em samba.
', 'https://app.estuda.com/questoes/?id=125380'),
(7, 'O texto é um trecho da crítica musical sobre a obra de Túlio Piva. Para enfatizar a qualidade do artista, usou-se como recurso argumentativo o(a)', 128, 2, 2016, 2,'', 'https://app.estuda.com/questoes/?id=125380'),
(7, 'O texto é um trecho da crítica musical sobre a obra de Túlio Piva. Para enfatizar a qualidade do artista, usou-se como recurso argumentativo o(a)', 129, 2, 2016, 2,'', 'https://app.estuda.com/questoes/?id=125380'),
(7, 'O texto é um trecho da crítica musical sobre a obra de Túlio Piva. Para enfatizar a qualidade do artista, usou-se como recurso argumentativo o(a)', 130, 2, 2016, 2,'', 'https://app.estuda.com/questoes/?id=125380'),
(7, 'O texto é um trecho da crítica musical sobre a obra de Túlio Piva. Para enfatizar a qualidade do artista, usou-se como recurso argumentativo o(a)', 131, 2, 2016, 2,'', 'https://app.estuda.com/questoes/?id=125380');


select * from alternativas

--PUC-Campinas Medicina 2012--

insert into alternativas(enunciado, validacao, comentario) values 
('a) “artista”, “lugar” e “campo da marginalidade”.', 'N', ''),
('b) “artista”, “lugar” e “Courbet”.', 'N',''),
('c) “lugar”, “artista” e “território de eleição”.', 'N',''),
('d) “lugar”, “artista” e “campo da marginalidade”.', 'S', 'd é correta porque identifica corretamente os mecanismos de coesão referencial do texto.
A questão exige atenção às retomadas pronominais e demonstrativas, muito comuns em textos argumentativos e acadêmicos.
O candidato precisava acompanhar cuidadosamente a progressão das ideias no parágrafo.'),
('e) “artista”, “lugar” e “território de eleição”.', 'N', '');


insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values 
(8, 'Os termos sublinhados referem-se, respectivamente, a', 132,5, 2012, 3,'
Gustave Courbet (1819-1877) e sua obra revelam uma relação intrincada entre aquilo que é subjetivo e aquilo que é coletivo; entre aquilo que é biografia individual e aquilo que é pintura propriamente dita. Não se trata de uma obra, à primeira vista, sedutora. Ao contrário, ela elimina o fascínio mais imediato — o fascínio das belas cores, por exemplo; o fascínio dos temas, torturados ou felizes. Contraditória com o modo de ser do artista — que era truculento, tagarela, escandaloso, barulhento —, essa obra é grave e silenciosa. Ela exige recolhimento, meditação, ela exige a frequentação persistente, ela exige o olhar prolongado. Os quadros de Courbet dão a impressão de conterem elementos destinados a afugentar o olhar superficial e mesmo, algumas vezes, a horrorizá-lo.
    Mas essa obra e seu autor, de modo cúmplice, promoveram o desgarramento dos vínculos que submetiam os artistas a valores que estavam constituídos fora deles. Até Courbet, os artistas dependiam de um universo ético que estavam encarregados de veicular — por exemplo, Jacques-Louis David (1748-1825) celebra a Revolução Francesa, ou celebra o Império napoleônico; Eugène Delacroix (1798-1863) tratará de temas que envolvem a liberdade política. O que nós assistimos com a arte de Courbet é ao seu afastamento desses critérios externos que possuem valores já constituídos, e ao estabelecimento, para o artista, de um lugar que é independente e que lhe é próprio: este lugar é o da marginalidade. Courbet circunscreve pela primeira vez o campo da marginalidade, e o define como um território de eleição, um território privilegiado em relação ao dos outros homens.
    O artista marginal é aquele que não deve mais nada nem ao mundo, nem a ninguém — a não ser a si próprio. Ao mesmo tempo independente e consciente da elevação de sua tarefa artística, é obrigado, para manter-se à altura de si mesmo, a estabelecer os seus próprios valores. Isto é, ele é obrigado a construir uma ética para si.
“O que nós assistimos com a arte de Courbet é ao seu afastamento desses critérios externos que possuem valores já constituídos, e ao estabelecimento, para o artista, de um lugar que é independente e que lhe é próprio: este lugar é o da marginalidade. Courbet circunscreve pela primeira vez o campo da marginalidade, e o define como um território de eleição, um território privilegiado em relação ao dos outros homens.” (2o parágrafo)
', 'https://app.estuda.com/questoes/?id=15208009'),
(8, 'Os termos sublinhados referem-se, respectivamente, a', 133,5, 2012, 3,'', 'https://app.estuda.com/questoes/?id=15208009'),
(8, 'Os termos sublinhados referem-se, respectivamente, a', 134,5, 2012, 3,'', 'https://app.estuda.com/questoes/?id=15208009'),
(8, 'Os termos sublinhados referem-se, respectivamente, a', 135,5, 2012, 3,'', 'https://app.estuda.com/questoes/?id=15208009'),
(8, 'Os termos sublinhados referem-se, respectivamente, a', 136,5, 2012, 3,'', 'https://app.estuda.com/questoes/?id=15208009');

--PUC-Campinas Medicina 2012--

insert into alternativas(enunciado, validacao, comentario) values 
('a) (linhas 1 e 2) a expressão qualquer menção a essa viagem exerce na frase a função de sujeito.', 'N', ''),
('b) (linhas 1 e 2) a substituição de qualquer menção por “menções” e do verbo “haver” por “existir” manteria o padrão culto escrito original se produzisse a formulação “não existe menções a essa viagem”.', 'N',''),
('c) (linha 2) substituindo a formulação Não sei onde ele embarcou por “Não sei o lugar que ele embarcou”, o padrão culto estaria mantido.', 'N',''),
('d) (linhas 2 e 3) substituindo o segmento destacado em se ele arrumou algum documento antes de sair por “anteriormente à saída”, a clareza da frase não fica comprometida.', 'N', ''),
('e) (linhas 1 e 2) nos segmentos não há qualquer menção a essa viagem e (linhas 3 a 5) se tinha dinheiro ou alguma indicação sobre o que encontraria no Brasil, as preposições destacadas são requeridas por núcleos nominais.', 'S',
'e) (linhas 1 e 2) nos segmentos não há qualquer menção a essa viagem e (linhas 3 a 5) se tinha dinheiro ou alguma indicação sobre o que encontraria no Brasil,
as preposições destacadas são requeridas por núcleos nominais.');

insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values 
(8, 'Considerado o bloco 2, é correto afirmar:', 137,5, 2012, 3,'
[1] Meu avô não gostava de falar do passado. O que
não é de estranhar, ao menos em relação ao que
interessa: o fato de ele ser judeu, de ter chegado ao
Brasil num daqueles navios apinhados, o gado para
[5] quem a história parece ter acabado aos vinte anos, ou
trinta, ou quarenta, não importa, e resta apenas um tipo
de lembrança que vem e volta e pode ser uma prisão
ainda pior que aquela onde você esteve.
 
2
[1] Nos cadernos do meu avô não há qualquer
menção a essa viagem. Não sei onde ele embarcou, se
ele arrumou algum documento antes de sair, se tinha
dinheiro ou alguma indicação sobre o que encontraria
[5] no Brasil. Não sei quantos dias durou a travessia, se
ventou ou não, se houve uma tempestade de
madrugada [...].
', 'https://app.estuda.com/questoes/?id=80570'),
(8, 'Considerado o bloco 2, é correto afirmar:', 137,5, 2012, 3,'', 'https://app.estuda.com/questoes/?id=80570'),
(8, 'Considerado o bloco 2, é correto afirmar:', 138,5, 2012, 3,'', 'https://app.estuda.com/questoes/?id=80570'),
(8, 'Considerado o bloco 2, é correto afirmar:', 139,5, 2012, 3,'', 'https://app.estuda.com/questoes/?id=80570'),
(8, 'Considerado o bloco 2, é correto afirmar:', 140,5, 2012, 3,'', 'https://app.estuda.com/questoes/?id=80570');

--ENEM 2° Dia 2009--

insert into alternativas(enunciado, validacao, comentario) values 
('a) “A princípio com tranquilidade, e logo com obstinação, quis novamente dormir” (ℓ. 1-3).', 'N', ''),
('b) “Restava-me, portanto, menos de duas horas, pois o trem chegaria às cinco” (ℓ. 4-6).', 'N',''),
('c) “Calcei os sapatos, sentei-me um instante à beira da cama” (ℓ. 12-13).', 'N',''),
('d) “Partir, sem dizer nada, deixar quanto antes minhas cadeias de disciplina e amor” (ℓ. 7-9).', 'N', ''),
('e) “Deveria fugir ou falar com ela? Ora, algumas palavras...” (ℓ. 14-15).', 'S','e é correta porque explicita diretamente a dúvida interna do personagem.
O ENEM explora aqui a construção psicológica do narrador por meio do discurso reflexivo.
O conflito entre partir e permanecer emocionalmente ligado à avó cria a tensão central do fragmento.');


insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values 
(8, 'No texto, o personagem narrador, na iminência da partida, descreve a sua hesitação em separar-se da avó. Esse sentimento contraditório fica claramente expresso no trecho:', 141,2, 2009, 1,'
A partida 
1 Acordei pela madrugada. A princípio com tranquilidade, e logo com obstinação, quis novamente dormir. Inútil, o sono esgotara-se. Com precaução, 
4 acendi um fósforo: passava das três. Restava-me, portanto, menos de duas horas, pois o trem chegaria às cinco. Veio-me então o desejo de não passar mais  7 nem uma hora naquela casa. Partir, sem dizer nada, deixar quanto antes minhas cadeias de disciplina e de amor. 
10 Com receio de fazer barulho, dirigi-me à cozinha, lavei o rosto, os dentes, penteei-me e, voltando ao meu quarto, vesti-me. Calcei os sapatos, 
13 sentei-me um instante à beira da cama. Minha avó continuava dormindo. Deveria fugir ou falar com ela? Ora, algumas palavras... Que me custava acordá-la, 
16 dizer-lhe adeus? 
', 'https://app.estuda.com/questoes/?id=39689'),
(8, 'No texto, o personagem narrador, na iminência da partida, descreve a sua hesitação em separar-se da avó. Esse sentimento contraditório fica claramente expresso no trecho:', 142,2, 2009, 1,'', 'https://app.estuda.com/questoes/?id=39689'),
(8, 'No texto, o personagem narrador, na iminência da partida, descreve a sua hesitação em separar-se da avó. Esse sentimento contraditório fica claramente expresso no trecho:', 143,2, 2009, 1,'', 'https://app.estuda.com/questoes/?id=39689'),
(8, 'No texto, o personagem narrador, na iminência da partida, descreve a sua hesitação em separar-se da avó. Esse sentimento contraditório fica claramente expresso no trecho:', 144,2, 2009, 1,'', 'https://app.estuda.com/questoes/?id=39689'),
(8, 'No texto, o personagem narrador, na iminência da partida, descreve a sua hesitação em separar-se da avó. Esse sentimento contraditório fica claramente expresso no trecho:', 145,2, 2009, 1,'', 'https://app.estuda.com/questoes/?id=39689');

--UNESP 2018/2--

insert into alternativas(enunciado, validacao, comentario) values 
('a) Adicionava-se o acetato de chumbo às bebidas como adoçante.', 'S', 'a é correta porque transforma adequadamente a estrutura verbal sem alterar o sentido da frase.
O verbo concorda corretamente no singular com “o acetato de chumbo”.
As demais alternativas apresentam erros de concordância verbal.'),
('b) Adiciona-se o acetato de chumbo às bebidas como adoçantes.', 'N',''),
('c) Eram adicionadas às bebidas como adoçante o acetato de chumbo.', 'N',''),
('d) Adicionam-se às bebidas como adoçante o acetato de chumbo.', 'N', ''),
('e) Adicionavam-se às bebidas como adoçante o acetato de chumbo.', 'N','');


insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values 
(8, '“O acetato de chumbo era adicionado às bebidas como adoçante” (1o parágrafo)', 146,4, 2018, 2,

'
Leia o trecho do livro Em casa, de Bill Bryson, para responder à questão.
 
    Quase nada, no século XVII, escapava à astúcia dos que adulteravam alimentos. O açúcar e outros ingredientes caros muitas vezes eram aumentados com gesso, areia e poeira. A manteiga tinha o volume aumentado com sebo e banha. Quem tomasse chá, segundo autoridades da época, poderia ingerir, sem querer, uma série de coisas, desde serragem até esterco de carneiro pulverizado. Um carregamento inspecionado, relata Judith Flanders, demonstrou conter apenas a metade de chá; o resto era composto de areia e sujeira. Acrescentava-se ácido sulfúrico ao vinagre para dar mais acidez; giz ao leite; terebintina 1 ao gim. O arsenito de cobre era usado para tornar os vegetais mais verdes, ou para fazer a geleia brilhar. O cromato de chumbo dava um brilho dourado aos pães e também à mostarda. O acetato de chumbo era adicionado às bebidas como adoçante, e o chumbo avermelhado deixava o queijo Gloucester, se não mais seguro para comer, mais belo para olhar.
    Não havia praticamente nenhum gênero que não pudesse ser melhorado ou tornado mais econômico para o varejista por meio de um pouquinho de manipulação e engodo. Até as cerejas, como relata Tobias Smollett, ganhavam novo brilho depois de roladas, delicadamente, na boca do vendedor antes de serem colocadas em exposição. Quantas damas inocentes, perguntava ele, tinham saboreado um prato de deliciosas cerejas que haviam sido “umedecidas e roladas entre os maxilares imundos e, talvez, ulcerados de um mascate de Saint Giles”?
    O pão era particularmente atingido. Em seu romance de 1771, The expedition of Humphry Clinker, Smollett definiu o pão de Londres como um composto tóxico de “giz, alume 2 e cinzas de ossos, insípido ao paladar e destrutivo para a constituição”; mas acusações assim já eram comuns na época. A primeira acusação formal já encontrada sobre a adulteração generalizada do pão está em um livro chamado Poison detected: or frightful truths, escrito anonimamente em 1757, que revelou segundo “uma autoridade altamente confiável” que “sacos de ossos velhos são usados por alguns padeiros, não infrequentemente”, e que “os ossuários dos mortos são revolvidos para adicionar imundícies ao alimento dos vivos”
',

'https://app.estuda.com/questoes/?id=303243'),
(8, '“O acetato de chumbo era adicionado às bebidas como adoçante” (1o parágrafo)', 147,4, 2018, 2,'', 'https://app.estuda.com/questoes/?id=303243'),
(8, '“O acetato de chumbo era adicionado às bebidas como adoçante” (1o parágrafo)', 148,4, 2018, 2,'', 'https://app.estuda.com/questoes/?id=303243'),
(8, '“O acetato de chumbo era adicionado às bebidas como adoçante” (1o parágrafo)', 149,4, 2018, 2,'', 'https://app.estuda.com/questoes/?id=303243'),
(8, '“O acetato de chumbo era adicionado às bebidas como adoçante” (1o parágrafo)', 150,4, 2018, 2,'', 'https://app.estuda.com/questoes/?id=303243');


--ENEM 1° Dia (Amarela) 2018--

insert into alternativas(enunciado, validacao, comentario) values 
('a) a alternância das pessoas do discurso que determinam o foco narrativo.', 'N', ''),
('b) utilização de formas verbais que marcam tempos narrativos variados.', 'S','b é correta porque os tempos verbais estruturam a progressão dos fatos narrados. O texto alterna ações concluídas e descrições contínuas, produzindo movimento temporal na narrativa.
O ENEM cobra aqui mecanismos linguísticos responsáveis pela organização textual.'),
('c) indeterminação dos sujeitos de ações que caracterizam os eventos narrados.', 'N',''),
('d) justaposição de frases que relacionam semanticamente os acontecimentos narrados.', 'N', ''),
('e) recorrência de expressões adverbiais que organizam temporalmente a narrativa.', 'N', '');


insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values 
(8, 'Num texto narrativo, a sequência dos fatos contribui para a progressão temática. No fragmento, esse processo é indicado pela', 151,2, 2018, 2,
'
Certa vez minha mãe surrou-me com uma corda nodosa que me pintou as costas de manchas sangrentas. Moído, virando a cabeça com dificuldade, eu distinguia nas costelas grandes lanhos vermelhos. Deitaram-me, enrolaram-me em panos molhados com água de sal – e houve uma discussão na família. Minha avó, que nos visitava, condenou o procedimento da filha e esta afligiu-se. Irritada, ferira-me à toa, sem querer. Não guardei ódio a minha mãe: o culpado era o nó. ','https://app.estuda.com/questoes/?id=463070'),
(8, ' Num texto narrativo, a sequência dos fatos contribui para a progressão temática. No fragmento, esse processo é indicado pela', 152,2, 2018, 2,'', 'https://app.estuda.com/questoes/?id=463070'),
(8, ' Num texto narrativo, a sequência dos fatos contribui para a progressão temática. No fragmento, esse processo é indicado pela', 153,2, 2018, 2,'', 'https://app.estuda.com/questoes/?id=463070'),
(8, ' Num texto narrativo, a sequência dos fatos contribui para a progressão temática. No fragmento, esse processo é indicado pela', 154,2, 2018, 2,'', 'https://app.estuda.com/questoes/?id=463070'),
(8, ' Num texto narrativo, a sequência dos fatos contribui para a progressão temática. No fragmento, esse processo é indicado pela', 155,2, 2018, 2,'', 'https://app.estuda.com/questoes/?id=463070');



select * from alternativas

---------------Amanda—------------------
---------AMANDA-----------
---------COLOCAÇÃO PRONOMINAL-------------


-- PUC-Campinas Demais Cursos 2022(medio) --
insert into alternativas(enunciado, validacao, comentario) values 
('A)Ainda que a criação de escolas de direito nas regiões Sul e Norte pretendessem integrar as diferentes regiões do país, fortaleceriam a unidade territorial.  ', 'N', ''),
('B)Desde que fortalecessem a unidade territorial, a criação de escolas de direito nas regiões Sul e Norte integrarão as diferentes regiões do país.  ', 'N', ''),
('C)A intenção da criação de escolas de direito nas regiões Sul e Norte era a de integrar as diferentes regiões do país, de modo a fortalecer a unidade territorial. ', 'S', 'c é correta porque reescreve a ideia original com clareza, correção gramatical e coerência lógica. As demais alternativas apresentam problemas de concordância verbal, inadequação temporal ou construção confusa. A questão cobra domínio de reescrita textual e equivalência de sentido.'),
('D)Integraria as diferentes regiões do país a criação de escolas de direito nas regiões Sul e Norte, para tanto sendo fortalecida a unidade territorial. ', 'N', ''),
('E)As diferentes regiões do país a menos que se integrassem para fortalecer a unidade territorial, tencionavam criar escolas de direito nas regiões Sul e Norte. ', 'N', '');


-- ENEM 1ª Aplicação - 1° Dia (Amarela) 2017(medio) --
insert into alternativas(enunciado, validacao, comentario) values ('A)"a singularidade".  ', 'N', ''),
('B)"tais vantagens". ', 'N', ''),
('C)"os gabos".  ', 'N', ''),
('D)"Longe disso". ', 'S', 'd é correta porque “Longe disso” funciona como elemento articulador de oposição, introduzindo um novo aspecto na construção do tema. O ENEM explora mecanismos de coesão e progressão textual, mostrando como conectivos alteram o rumo da argumentação.'),
('E)"Em geral". ', 'N', '');

-- UNESP 2017/2(medio) --
insert into alternativas(enunciado, validacao, comentario) values 
('A)“Lembro-me que, sempre depois de seu trabalho, minha mãe ficava passeando pela sala com uma flanelinha debaixo de cada pé, para melhorar o lustro.” (1o parágrafo)  ', 'N', ''),
('B)“Seu Afredo [...] tornou-se inesquecível à minha infância porque tratava-se muito mais de um linguista que de um encerador.” (1o parágrafo)', 'S', 'b é correta porque apresenta um caso inadequado de ênclise. Pela norma-padrão, após palavra atrativa (“porque”), o pronome deveria vir antes do verbo, formando próclise: “porque se tratava”. A questão avalia domínio das regras de colocação pronominal.'),
('C)“Tratava-se de um mulato quarentão, ultrarrespeitador, mas em quem a preocupação linguística perturbava às vezes a colocação pronominal.” (2o parágrafo)', 'N', ''),
('D)“[...] seu Afredo, casualmente de passagem, parou junto a ela e perguntou-lhe à queima-roupa, na segunda do singular [...].” (2o parágrafo)', 'N', ''),
('E) “Seu Afredo virou-se para ela e disse: [...].” (4o parágrafo)', 'N', '');


-- FUVEST (USP) 2015 (medio) --
insert into alternativas(enunciado, validacao, comentario) values 
('A)“Para onde vai ele, (...)?” = Aonde vai ele, (...)?', 'N', ''),
('B)“O operário não lhe sobra tempo de perceber” = Ao operário não lhe sobra tempo de perceber.  ', 'N', ''),
('C) “Teria vergonha de chamá-lo meu irmão” = Teria vergonha de chamá-lo de meu irmão.', 'N', ''),
('D) “Tenho vergonha e vontade de encará-lo” = Tenho vergonha e vontade de o encarar.', 'N', ''),
('E) “quem sabe se um dia o compreenderei” = quem sabe um dia compreenderei-o. ', 'S', 'e é correta porque apresenta construção inadequada de colocação pronominal. A Fuvest cobra aqui conhecimento refinado da norma-padrão e das posições possíveis dos pronomes oblíquos em relação ao verbo. As demais substituições mantêm correção gramatical.');


-- FUVEST (USP) 2013(facil) --
insert into alternativas(enunciado, validacao, comentario) values 
('A) I.', 'N', ''),
('B)II.', 'S', 'b é correta porque apenas a segunda substituição preserva integralmente regência, concordância e sentido. A questão mistura análise semântica e sintática, exigindo atenção às regras da norma-padrão.'),
('C)III.', 'N', ''),
('D)II e IV', 'N', ''),
('E)I, III e IV', 'N', '');



----------PONTUAÇÃO------------


-- ENEM 2° Dia (Amarela) 2013 (difícil) --
insert into alternativas(enunciado, validacao, comentario) values 
('A)enfatiza a metáfora de que o autor se vale para desenvolver seu ponto de vista sobre a arte de argumentar.', 'N', ''),
('B) diz respeito a um recurso de metalinguagem, evidenciando as relações e as estruturas presentes no enunciado.', 'N', ''),
('C)é um recurso estilístico que promove satisfatoriamente a sequenciação de ideias, introduzindo apostos exemplificativos.', 'S', ' c é correta porque o texto passa a refletir sobre sua própria estrutura linguística. O autor não apenas utiliza a pontuação, mas fala dela explicitamente, destacando o mecanismo de organização do enunciado. O ENEM explorou aqui a função metalinguística da linguagem associada ao efeito estilístico.'),
('D) ilustra a flexibilidade na estruturação do gênero textual, a qual se concretiza no emprego da linguagem conotativa.', 'N', ''),
('E)prejudica a sequência do texto, provocando estranheza no leitor ao não desenvolver explicitamente o raciocínio a partir de argumentos.', 'N', '');


-- FUVEST (USP) 2020 (medio) --
insert into alternativas(enunciado, validacao, comentario) values 
('A)conclusão. ', 'N', ''),
('B)concessão. ', 'N', ''),
('C)explicação.', 'S', 'c é correta porque o trecho após os dois-pontos esclarece e explica a afirmação apresentada anteriormente. A Fuvest costuma cobrar valores semânticos da pontuação, especialmente em contextos argumentativos e jornalísticos.'),
('D)contradição.', 'N', ''),
('E) condição.', 'N', '');


-- PUC-Campinas 2019 ( medio) --
insert into alternativas(enunciado, validacao, comentario) values 
('A) O emprego do verbo parecer indica que o autor duvida que os relativistas possam ser responsáveis pela concepção de um teste vocacional.', 'N', ''),
('B)Na frase O jovem que faz o teste pode ter como resultado a indicação de duas carreiras muito distintas, a oração destacada deve ser classificada como subordinada adjetiva explicativa.', 'N', ''),
('C) Justifica-se o emprego do artigo definido em O jovem não porque haja a retomada da palavra “jovem”, pois ela não vem citada antes, mas porque a definição é possibilitada por dados do contexto.', 'S', ' C é correta porque o artigo definido pode ser utilizado quando o referente é identificável pelo contexto, mesmo sem menção anterior explícita. A questão exige compreensão de referenciação textual e dos mecanismos de determinação nominal.'),
('D) A substituição do segmento destacado em O jovem que faz o teste pode ter como resultado a indicação de duas carreiras muito distintas por “pode resultar” preserva a clareza e a correção originais da frase.', 'N', ''),
('E) Os dois-pontos estão empregados para anunciar uma consequência do que foi enunciado, como se tem em “Ele não é o criador do projeto: não pode alterá-lo em nada”.', 'N', '');


-- PUC-Campinas 2017(dificil) --
insert into alternativas(enunciado, validacao, comentario) values 
('A)A inclusão de uma vírgula depois de lembrar manteria a correção gramatical da frase, pois a demarcação da estreita relação sintática e semântica entre os termos da oração original estaria preservada.', 'N', ''),
('B)O segmento em que se imprimem livros, jornais e revistas tem a função sintática de adjetivo, exercendo função restritiva quanto ao substantivo a que se refere.', 'S', 'b é correta porque a oração introduzida por “em que” funciona como oração subordinada adjetiva restritiva, delimitando o significado do substantivo “papel”. A questão mistura análise sintática e interpretação textual, exigindo domínio das funções das orações subordinadas.'),
('C)Os dois-pontos introduzem a consequência do que se afirmou anteriormente.', 'N', ''),
('D)Transpondo o mundo digital armazena tudo para a voz passiva, a forma verbal encontrada é “vai ser armazenado”.', 'N', ''),
('E)A expressão O mesmo refere-se a É bom lembrar.', 'N', '');




--inserts questoes--

--1 fuvest 1018 --

----------COLOCAÇÃO PRONOMINAL-----------


---------PUC-Campinas Demais Cursos 2022(medio)--------
insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values 
(9, 'A ideia explicitada na frase acima está contemplada de forma gramaticalmente correta em:', 156, 5, 2022, 2, 
'Para responder a questão, baseie-se no texto abaixo.
 
    Os anos seguintes à proclamação da Independência, em 7 de setembro de 1822, foram marcados por agitações políticas e intensas negociações sobre a criação da nação brasileira e a definição de um perfil de Estado nacional. Era preciso investir na formação de uma elite intelectual capaz de gerir a pátria recém-emancipada, instituindo-lhe uma identidade própria, em oposição à portuguesa. Mais do que novas leis, o país precisava de uma consciência jurídica, que deveria emanar de cursos estabelecidos em território nacional. Foram esses, entre outros, os argumentos que deram o tom das discussões políticas que culminaram nas duas primeiras faculdades de direito do Brasil, em agosto de 1827, em São Paulo e Recife. “A criação de escolas de direito nas regiões Sul e Norte, como se dizia à época, pretendia integrar as diferentes regiões do país, fortalecendo a unidade territorial”, explica a advogada e historiadora Ana Paula Araújo de Holanda, da Universidade de Fortaleza, Ceará.
     A proposta de criação de um curso de direito foi apresentada em 1823. Tratava-se de um pedido de brasileiros matriculados na Universidade de Coimbra, em Portugal, onde a maioria dos que pretendiam seguir nas profissões jurídicas estudava. O projeto, apresentado pelo advogado Fernandes Pinheiro, foi encaminhado para debate na Assembleia, e logo iniciaram-se as divergências sobre a localização dos cursos. Os debates transcorreram de forma apaixonada. “Os parlamentares advogavam em favor de suas províncias de origem, já que desses cursos sairia a elite política do país”, comenta a advogada e historiadora Bistra Stefanova Apostolova, da Faculdade de Direito da Universidade de Brasília. O projeto aprovado na Assembleia Geral, no entanto, não rompeu totalmente com a tradição jurídica portuguesa. Houve desencontros entre as intenções dos parlamentares e a prática, segundo Bistra. Adotaram-se provisoriamente os Estatutos da Universidade de Coimbra.
    Ambas as faculdades tornaram-se importantes polos inspiradores das artes literárias e poéticas nacionais, contribuindo para a construção da identidade nacional. As instituições também foram importantes para os principais movimentos cívicos, literários e políticos que se seguiram ao longo das décadas no país, como os que levaram à proclamação da República, em 1889, e à Abolição, um ano antes.
A criação de escolas de direito nas regiões Sul e Norte [...] pretendia integrar as diferentes regiões do país, fortalecendo a unidade territorial (1o parágrafo)
        
', 
'https://app.estuda.com/questoes/?id=7216378'),
(9, 'A ideia explicitada na frase acima está contemplada de forma gramaticalmente correta em:', 157, 5, 2022, 2, '', 'https://app.estuda.com/questoes/?id=7216378'),
(9, 'A ideia explicitada na frase acima está contemplada de forma gramaticalmente correta em:', 158, 5, 2022, 2, '', 'https://app.estuda.com/questoes/?id=7216378'),
(9, 'A ideia explicitada na frase acima está contemplada de forma gramaticalmente correta em:', 159, 5, 2022, 2, '', 'https://app.estuda.com/questoes/?id=7216378'),
(9, 'A ideia explicitada na frase acima está contemplada de forma gramaticalmente correta em:', 160, 5, 2022, 2, '', 'https://app.estuda.com/questoes/?id=7216378');


----------ENEM 1ª Aplicação - 1° Dia (Amarela) 2017(medio)----------
insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values 
(9, 'Por meio de recursos linguísticos, os textos mobilizam estratégias para introduzir e retomar ideias, promovendo a progressão do tema. No fragmento transcrito, um novo aspecto do tema é introduzido pela expressão ', 161, 2, 2017, 2,
'  Essas moças tinham o vezo de afirmar o contrário do que desejavam. Notei a singularidade quando principiaram a elogiar o meu paletó cor de macaco. Examinavam-no sérias, achavam o pano e os aviamentos de qualidade superior, o feitio admirável. Envaideci-me: nunca havia reparado em tais vantagens. Mas os gabos se prolongaram, trouxeram-me desconfiança. Percebi afinal que elas zombavam e não me susceptibilizei. Longe disso: achei curiosa aquela maneira de falar pelo avesso, diferente das grosserias a que me habituara. Em geral me diziam com franqueza que a roupa não me assentava no corpo, sobrava nos sovacos.
        
',
'https://app.estuda.com/questoes/?id=163729'),
(9, 'Por meio de recursos linguísticos, os textos mobilizam estratégias para introduzir e retomar ideias, promovendo a progressão do tema. No fragmento transcrito, um novo aspecto do tema é introduzido pela expressão ', 162, 2, 2017, 2, '', 'https://app.estuda.com/questoes/?id=163729'),
(9, 'Por meio de recursos linguísticos, os textos mobilizam estratégias para introduzir e retomar ideias, promovendo a progressão do tema. No fragmento transcrito, um novo aspecto do tema é introduzido pela expressão ', 163, 2, 2017, 2, '', 'https://app.estuda.com/questoes/?id=163729'),
(9, 'Por meio de recursos linguísticos, os textos mobilizam estratégias para introduzir e retomar ideias, promovendo a progressão do tema. No fragmento transcrito, um novo aspecto do tema é introduzido pela expressão ', 164, 2, 2017, 2, '', 'https://app.estuda.com/questoes/?id=163729'),
(9, 'Por meio de recursos linguísticos, os textos mobilizam estratégias para introduzir e retomar ideias, promovendo a progressão do tema. No fragmento transcrito, um novo aspecto do tema é introduzido pela expressão ', 165, 2, 2017, 2, '', 'https://app.estuda.com/questoes/?id=163729');


----------UNESP 2017/2(medio)-----------
insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values 
(9, 'Observa-se no texto um desvio quanto às normas gramaticais referentes à colocação pronominal em:', 166, 5, 2017, 2,
'Seu Afredo (ele sempre subtraía o “l” do nome, ao se apresentar com uma ligeira curvatura: “Afredo Paiva, um seu criado...”) tornou-se inesquecível à minha infância porque tratava-se muito mais de um linguista que de um encerador. Como encerador, não ia muito lá das pernas. Lembro-me que, sempre depois de seu trabalho, minha mãe ficava passeando pela sala com uma flanelinha debaixo de cada pé, para melhorar o lustro. Mas, como linguista, cultor do vernáculo1 e aplicador de sutilezas gramaticais, seu Afredo estava sozinho.
Tratava-se de um mulato quarentão, ultrarrespeitador, mas em quem a preocupação linguística perturbava às vezes a colocação pronominal. Um dia, numa fila de ônibus, minha mãe ficou ligeiramente ressabiada2 quando seu Afredo, casualmente de passagem, parou junto a ela e perguntou-lhe à queima-roupa, na segunda do singular:
– Onde vais assim tão elegante?
Nós lhe dávamos uma bruta corda. Ele falava horas a fio, no ritmo do trabalho, fazendo os mais deliciosos pedantismos que já me foi dado ouvir. Uma vez, minha mãe, em meio à lide3 caseira, queixou-se do fatigante ramerrão4 do trabalho doméstico. Seu Afredo virou-se para ela e disse:
– Dona Lídia, o que a senhora precisa fazer é ir a um médico e tomar a sua quilometragem. Diz que é muito bão.
De outra feita, minha tia Graziela, recém-chegada de fora, cantarolava ao piano enquanto seu Afredo, acocorado perto dela, esfregava cera no soalho. Seu Afredo nunca tinha visto minha tia mais gorda. Pois bem: chegou-se a ela e perguntou-lhe:
– Cantas?
Minha tia, meio surpresa, respondeu com um riso amarelo:
– É, canto às vezes, de brincadeira...
Mas, um tanto formalizada, foi queixar-se a minha mãe, que lhe explicou o temperamento do nosso encerador:
– Não, ele é assim mesmo. Isso não é falta de respeito, não. É excesso de... gramática.
Conta ela que seu Afredo, mal viu minha tia sair, chegou-se a ela com ar disfarçado e falou:
– Olhe aqui, dona Lídia, não leve a mal, mas essa menina, sua irmã, se ela pensa que pode cantar no rádio com essa voz, ‘tá redondamente enganada. Nem em programa de calouro!
E, a seguir, ponderou:
– Agora, piano é diferente. Pianista ela é!
E acrescentou:
– Eximinista pianista!

',
'https://app.estuda.com/questoes/?id=139408'),
(9, 'Observa-se no texto um desvio quanto às normas gramaticais referentes à colocação pronominal em:', 167, 5, 2017, 2, '', 'https://app.estuda.com/questoes/?id=139408'),
(9, 'Observa-se no texto um desvio quanto às normas gramaticais referentes à colocação pronominal em:', 168, 5, 2017, 2, '', 'https://app.estuda.com/questoes/?id=139408'),
(9, 'Observa-se no texto um desvio quanto às normas gramaticais referentes à colocação pronominal em:', 169, 5, 2017, 2, '', 'https://app.estuda.com/questoes/?id=139408'),
(9, 'Observa-se no texto um desvio quanto às normas gramaticais referentes à colocação pronominal em:', 170, 5, 2017, 2, '', 'https://app.estuda.com/questoes/?id=139408');


---------FUVEST (USP) 2015 (medio)--------
insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values 
(9, 'Dentre estas propostas de substituição para diferentes trechos do texto, a única que NÃO está correta do ponto de vista da norma-padrão é:', 171, 3, 2015, 2,
' O OPERÁRIO NO MAR 
Na rua passa um operário. Como vai firme! Não tem blusa. No conto, no drama, no discurso político, a dor do operário está na sua blusa azul, de pano grosso, nas mãos grossas, nos pés enormes, nos desconfortos enormes. Esse é um homem comum, apenas mais escuro que os outros, e com uma significação estranha no corpo, que carrega desígnios e segredos. Para onde vai ele, pisando assim tão firme? Não sei. A fábrica ficou lá atrás. Adiante é só o campo, com algumas árvores, o grande anúncio de gasolina americana e os fios, os fios, os fios. O operário não lhe sobra tempo de perceber que eles levam e trazem mensagens, que contam da Rússia, do Araguaia, dos Estados Unidos. Não ouve, na Câmara dos Deputados, o líder oposicionista vociferando. Caminha no campo e apenas repara que ali corre água, que mais adiante faz calor. Para onde vai o operário? Teria vergonha de chamá-lo meu irmão. Ele sabe que não é, nunca foi meu irmão, que não nos entenderemos nunca. E me despreza... Ou talvez seja eu próprio que me despreze a seus olhos. Tenho vergonha e vontade de encará-lo: uma fascinação quase me obriga a pular a janela, a cair em frente dele, sustar-lhe a marcha, pelo menos implorar-lhe que suste a marcha. Agora está caminhando no mar. Eu pensava que isso fosse privilégio de alguns santos e de navios. Mas não há nenhuma santidade no operário, e não vejo rodas nem hélices no seu corpo, aparentemente banal. Sinto que o mar se acovardou e deixou-o passar. Onde estão nossos exércitos que não impediram o milagre? Mas agora vejo que o operário está cansado e que se molhou, não muito, mas se molhou, e peixes escorrem de suas mãos. VejoͲo que se volta e me dirige um sorriso úmido. A palidez e confusão do seu rosto são a própria tarde que se decompõe. Daqui a um minuto será noite e estaremos irremediavelmente separados pelas circunstâncias atmosféricas, eu em terra firme, ele no meio do mar. Único e precário agente de ligação entre nós, seu sorriso cada vez mais frio atravessa as grandes massas líquidas, choca-se contra as formações salinas, as fortalezas da costa, as medusas, atravessa tudo e vem beijar-me o rosto, trazer-me uma esperança de compreensão. Sim, quem sabe se um dia o compreenderei?
',
'https://app.estuda.com/questoes/?id=100754'),
(9, 'Dentre estas propostas de substituição para diferentes trechos do texto, a única que NÃO está correta do ponto de vista da norma-padrão é:', 172, 3, 2015, 2, '', 'https://app.estuda.com/questoes/?id=100754'),
(9, 'Dentre estas propostas de substituição para diferentes trechos do texto, a única que NÃO está correta do ponto de vista da norma-padrão é:', 173, 3, 2015, 2, '', 'https://app.estuda.com/questoes/?id=100754'),
(9, 'Dentre estas propostas de substituição para diferentes trechos do texto, a única que NÃO está correta do ponto de vista da norma-padrão é:', 174, 3, 2015, 2, '', 'https://app.estuda.com/questoes/?id=100754'),
(9, 'Dentre estas propostas de substituição para diferentes trechos do texto, a única que NÃO está correta do ponto de vista da norma-padrão é:', 175, 3, 2015, 2, '', 'https://app.estuda.com/questoes/?id=100754');



---------FUVEST (USP) 2013(facil)----------
insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values 
(9, 'A correção gramatical está preservada apenas no que foi proposto em', 176, 3, 2013, 1,
'Vivendo e...
 
  Eu sabia fazer pipa e hoje não sei mais. Duvido que
se hoje pegasse uma bola de gude conseguisse
equilibrá-la na dobra do dedo indicador sobre a unha do
polegar, quanto mais jogá-la com a precisão que tinha
[5] quando era garoto. (...)
  Juntando-se as duas mãos de um determinado jeito,
com os polegares para dentro, e assoprando pelo
buraquinho, tirava-se um silvo bonito que inclusive
variava de tom conforme o posicionamento das mãos.
[10] Hoje não sei mais que jeito é esse. Eu sabia a fórmula
de fazer cola caseira. Algo envolvendo farinha e água e
muita confusão na cozinha, de onde éramos expulsos
sob ameaças. Hoje não sei mais. A gente começava
a contar depois de ver um relâmpago e o número a que
[15] chegasse quando ouvia a trovoada, multiplicado por
outro número, dava a distância exata do relâmpago.
Não me lembro mais dos números. (...)
  Lembro o orgulho com que consegui, pela primeira
vez, cuspir corretamente pelo espaço adequado entre
[20] os dentes de cima e a ponta da língua de modo que o
cuspe ganhasse distância e pudesse ser mirado. Com
prática, conseguia-se controlar a trajetória elíptica da
cusparada com uma mínima margem de erro. Era puro
instinto. Hoje o mesmo feito requereria complicados
[25] cálculos de balística, e eu provavelmente só acertaria a
frente da minha camisa. Outra habilidade perdida.
  Na verdade, deve-se revisar aquela antiga frase. É
vivendo e .................... . Não falo daquelas coisas que
deixamos de fazer porque não temos mais as condições
[30] físicas e a coragem de antigamente, como subir em
bonde andando – mesmo porque não há mais bondes
andando. Falo da sabedoria desperdiçada, das artes
que nos abandonaram. Algumas até úteis. Quem nunca
desejou ainda ter o cuspe certeiro de garoto para
[35] acertar em algum alvo contemporâneo, bem no olho, e
depois sair correndo? Eu já. 

',

'https://app.estuda.com/questoes/?id=44251'),
(9, 'A correção gramatical está preservada apenas no que foi proposto em', 177, 3, 2013, 1, '', 'https://app.estuda.com/questoes/?id=44251'),
(9, 'A correção gramatical está preservada apenas no que foi proposto em', 178, 3, 2013, 1, '', 'https://app.estuda.com/questoes/?id=44251'),
(9, 'A correção gramatical está preservada apenas no que foi proposto em', 179, 3, 2013, 1, '', 'https://app.estuda.com/questoes/?id=44251'),
(9, 'A correção gramatical está preservada apenas no que foi proposto em', 180, 3, 2013, 1, '', 'https://app.estuda.com/questoes/?id=44251');



 
--------PONTUAÇÃO---------

--------ENEM 2° Dia (Amarela) 2013 (difícil)---------
insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values 
(10, 'Nesse contexto, a escolha por se representar por extenso o sinal de pontuação que deveria ser utilizado', 181, 2, 2013, 3,
' Jogar limpo 
      Argumentar não é ganhar uma discussão a qualquer preço. Convencer alguém de algo é, antes de tudo, uma alternativa à prática de ganhar uma questão no grito ou na violência física — ou não física. Não física, dois pontos. Um político que mente descaradamente pode cativar eleitores. Uma publicidade que joga baixo pode constranger multidões a consumir um produto danoso ao ambiente. Há manipulações psicológicas não só na religião. E é comum pessoas agirem emocionalmente, porque vítimas de ardilosa — e cangoteira — sedução. Embora a eficácia a todo preço não seja argumentar, tampouco se trata de admitir só verdades científicas — formar opinião apenas depois de ver a demonstração e as evidências, como a ciência faz. Argumentar é matéria da vida cotidiana, uma forma de retórica, mas é um raciocínio que tenta convencer sem se tornar mero cálculo manipulativo, e pode ser rigoroso sem ser científico.

',
'https://app.estuda.com/questoes/?id=75971'),
(10, 'Nesse contexto, a escolha por se representar por extenso o sinal de pontuação que deveria ser utilizado', 182, 2, 2013, 3, '', 'https://app.estuda.com/questoes/?id=75971'),
(10, 'Nesse contexto, a escolha por se representar por extenso o sinal de pontuação que deveria ser utilizado', 183, 2, 2013, 3, '', 'https://app.estuda.com/questoes/?id=75971'),
(10, 'Nesse contexto, a escolha por se representar por extenso o sinal de pontuação que deveria ser utilizado', 184, 2, 2013, 3, '', 'https://app.estuda.com/questoes/?id=75971'),
(10, 'Nesse contexto, a escolha por se representar por extenso o sinal de pontuação que deveria ser utilizado', 185, 2, 2013, 3, '', 'https://app.estuda.com/questoes/?id=75971');


---------FUVEST (USP) 2020 ----------
insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values 
(10, 'No período “Nem mesmo comparando com outros robozinhos: tanto os que espalham informações mentirosas quanto aqueles que divulgam dados verdadeiros alcançaram o mesmo número de pessoas.”, os dois‐pontos são utilizados para introduzir uma', 186, 3, 2020, 2,
'O Twitter é uma das redes sociais mais importantes no Brasil e no mundo. (...) Um estudo identificou que as fake news são 70% mais propensas a serem retweetadas do que fatos verdadeiros. (...) Outra conclusão importante do trabalho diz respeito aos famosos bots: ao contrário do que muitos pensam, esses robôs não são os grandes responsáveis por disseminar notícias falsas. Nem mesmo comparando com outros robozinhos: tanto os que espalham informações mentirosas quanto aqueles que divulgam dados verdadeiros alcançaram o mesmo número de pessoas. 

',
'https://app.estuda.com/questoes/?id=1373433'),
(10, 'No período “Nem mesmo comparando com outros robozinhos: tanto os que espalham informações mentirosas quanto aqueles que divulgam dados verdadeiros alcançaram o mesmo número de pessoas.”, os dois‐pontos são utilizados para introduzir uma', 187, 3, 2020, 2, '', 'https://app.estuda.com/questoes/?id=1373433'),
(10, 'No período “Nem mesmo comparando com outros robozinhos: tanto os que espalham informações mentirosas quanto aqueles que divulgam dados verdadeiros alcançaram o mesmo número de pessoas.”, os dois‐pontos são utilizados para introduzir uma', 188, 3, 2020, 2, '', 'https://app.estuda.com/questoes/?id=1373433'),
(10, 'No período “Nem mesmo comparando com outros robozinhos: tanto os que espalham informações mentirosas quanto aqueles que divulgam dados verdadeiros alcançaram o mesmo número de pessoas.”, os dois‐pontos são utilizados para introduzir uma', 189, 3, 2020, 2, '', 'https://app.estuda.com/questoes/?id=1373433'),
(10, 'No período “Nem mesmo comparando com outros robozinhos: tanto os que espalham informações mentirosas quanto aqueles que divulgam dados verdadeiros alcançaram o mesmo número de pessoas.”, os dois‐pontos são utilizados para introduzir uma', 190, 3, 2020, 2, '', 'https://app.estuda.com/questoes/?id=1373433');


---------PUC-Campinas 2019 ( medio)----------
insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia, texto, link_font) values 
(10, 'Sobre o que se tem acima, é consistente o seguinte comentário:', 191, 5, 2019, 2,
'Relativismos e divisões
    Costuma ser irritante a expressão “ah, isso é relativo”, especialmente quando aplicada sobre uma verdade que julgamos absoluta. Mas o relativismo vive, exatamente, da desconfiança quanto a qualquer absoluto. O relativista suspende julgamentos definitivos, como Sócrates já fazia nos diálogos com seus pares, na Grécia antiga.
    O certo é que os praticantes do relativismo não têm vida fácil. O que foi mais importante no caminho da civilização: o domínio do fogo ou a invenção da roda? Do ângulo da cozinheira ou de um motorista, a resposta não parece difícil, mas um relativista não apenas hesitará na resposta como duvidará do mérito da pergunta. E se tivéssemos que escolher entre o princípio das alavancas ou o da propulsão nuclear? E se formos até à Bíblia, para perguntar: quem pecou mais, Adão ou Eva? O relativista responderá: mas o que é pecado? Numa rebelião popular contra uma ditadura chovem pedras e paus no ar, todo mundo está em risco – e o dono da vidraçaria, apolítico, sorri. Numa eleição é frequente que o relativista se abstenha. Ah, a política, que prato cheio para os relativistas: quem tinha razão na guerra da Criméia? Por que caiu Napoleão? Personalidades conduzem as massas ou estas fundam as lideranças? No Brasil do século passado: a queda do primeiro governo Vargas foi o fim de uma ditadura ou novo golpe? Os historiadores, por vezes, têm que enfrentar o duro dilema da escolha, esta que é o inferno dos relativistas.
    O relativismo comparece em todas as áreas. Quem foi maior: o Newton, com suas três leis fundamentais, ou o Einstein, ao demonstrar, entre outras coisas, que “É preciso estar em constante movimento para manter o equilíbrio”? No campo das fábulas, muitas têm duas versões conclusivas, como a da cigarra e da formiga. As religiões dividem-se quanto aos valores e perfis divinos; na política, o embate é a lei, e as posições de classe relativizam o valor de um fato. Aliás o fato também se relativiza, ao ser rebaixado a opinião. O fenômeno contemporâneo das migrações em massa abre discussão sobre o papel ou a existência mesma de fronteiras nacionais. Não era para apagá-las que nasceu a decantada globalização?
    No campo das artes, as divisões e os ângulos são incontáveis. Prosa ou poesia? Realismo ou romantismo? A consagração religiosa na disciplina de Bach ou a energia individualista e trágica de Beethoven? Música para ouvir ou para dançar? A revolução russa ganha força num filme histórico ou a denúncia revolucionária se vê melhor num filme de Carlitos? A fotografia e o cinema, fotogramas isolados ou em movimento regular, diminuem a arte da pintura naturalista? A pureza do som digital revela-se mais artificial do que o som das gravações em vinil?
    Um teste vocacional parece ser concebido por relativistas. O jovem que faz o teste pode ter como resultado a indicação de duas carreiras muito distintas: biólogo ou economista. Talvez ele acabe fazendo Letras, em vez de se decidir pelas leis de Mendel, decisivas para a compreensão da hereditariedade, ou de Adam Smith, pai do liberalismo econômico. Num de seus maiores contos, Machado de Assis escolheu como protagonista um festejado compositor de polcas, música alegre e dançante, que preferiria ser o autor de sisudas sonatas ou de prelúdios clássicos – e o narrador de Machado concluiu que esse pobre pianista era “uma eterna peteca entre a ambição e a vocação”, amargando esse duro movimento do pêndulo, tão característico das pessoas divididas.
    Jornalismo profissional ou redes sociais? Por onde passa a força decisiva das informações, nos dias que correm? A reserva de cotas nas escolas públicas é um duradouro instrumento de justiça ou medida emergencial? O Estado é laico em sentido absoluto ou deve ceder espaço para diferentes manifestações religiosas? Os currículos escolares devem se orientar por princípios centralizadores ou seguir inclinações regionais? Têm os homens algum papel nas afirmações do feminismo? A sexualidade tem a ver com gêneros, e há definições a fixar nesse campo delicado dos desejos e das identidades?
    É possível que no século XXI desenvolvam-se as contradições próprias do relativismo: a permanência na posição relativista acaba sendo sua condenação a um absoluto, o do adiamento sistemático da escolha. O intimismo confidencial e a vida privada não combinam muito com a internet e os smartphones; as noções mesmas de interesse público e interesse privado parecem pouco nítidas, ou mesmo desnecessárias. O crescente avanço das ciências e das várias tecnologias parece favorecer uma posição relativista planetária, segundo a qual tudo parece condenado a ser efêmero, tudo parece estar à espera de sua imediata superação. Uma multidão de pessoas entretidas cada uma em seu celular é um cenário que confirma uma orientação geral para a pluralidade de interesses, dentro da qual tudo parece ser tão decisivo quanto relativo. É essa nossa marca de modernos?
(Aristeu Gonçalves Filho, inédito) 

',
'https://app.estuda.com/questoes/?id=6475090'),
(10, 'Sobre o que se tem acima, é consistente o seguinte comentário:', 192, 5, 2019, 2, '', 'https://app.estuda.com/questoes/?id=6475090'),
(10, 'Sobre o que se tem acima, é consistente o seguinte comentário:', 193, 5, 2019, 2, '', 'https://app.estuda.com/questoes/?id=6475090'),
(10, 'Sobre o que se tem acima, é consistente o seguinte comentário:', 194, 5, 2019, 2, '', 'https://app.estuda.com/questoes/?id=6475090'),
(10, 'Sobre o que se tem acima, é consistente o seguinte comentário:', 195, 5, 2019, 2, '', 'https://app.estuda.com/questoes/?id=6475090');



----------PUC-Campinas 2017(dificil)---------
insert into questoes(topicos, enunciado, alternativas, vestibulares, ano, relevancia,texto, link_font) values 
(10, 'Sobre o que se tem no trecho acima, afirma-se com correção:', 196, 5, 2017, 3,
'Cronista sem assunto
 
    Difícil é ser cronista regular de algum periódico.
Uma crônica por semana, havendo ou não assunto... É
buscar na cabeça uma luzinha, uma palavra que possa
acender toda uma frase, um parágrafo, uma página
[5] inteira – mas qual? Onde o ímã que atraia uma boa li-
malha? Onde a farinha que proverá o pão substan-
cioso? O relógio está correndo e o assunto não vem.
Cronos, cronologia, crônica, tempo, tempo, tempo...
Que tal falar da falta de assunto? Mas isso já aconteceu
[10] umas três vezes... Há cronista que abre a Bíblia em
busca de um grande tema: os mandamentos, um faraó,
o Egito antigo, as pragas, as pirâmides erguidas pelo
trabalho escravo? Mas como atualizar o interesse em
tudo isso? O leitor de jornal ou de revista anda com
[15] mais pressa do que nunca, e aliás está munido de um
celular que lhe coloca o mundo nas mãos a qualquer
momento.
    Sim, a internet! O Google! É a salvação. Lá vai o
cronista caçar assunto no computador. Mas aí o pro-
[20] blema fica sendo o excesso: ele digita, por exemplo,
“Liberdade”, e lá vem a estátua nova-iorquina com seu
facho de luz saudando os navegantes, ou o bairro do
imigrante japonês em São Paulo, ou a letra de um hino
cívico, ou um tratado filosófico, até mesmo o “Libertas
[25] quae sera tamen*” dos inconfidentes mineiros... Tenta-
se outro tema geral: “Política”. Aí mesmo é que não pa-
ra mais: vêm coisas desde a polis grega até um poema
de Drummond, salta-se da política econômica para a
financeira, chega-se à política de preservação de bens
[30] naturais, à política ecológica, à partidária, à política
imperialista, à política do velho Maquiavel, ufa.
    Que tal então a gastronomia, mais na moda do
que nunca? O velho bifinho da tia ou o saudoso picadi-
nho da vovó, receitas domésticas guardadas no segre-
[35] do das bocas, viraram nomes estrangeiros, sob molhos
complicados, de apelido francês. Nesse ramo da ali-
mentação há também que considerar o que sejam pro-
dutos transgênicos, orgânicos, as ameaças do glúten,
do sódio, da química nociva de tantos fertilizantes. Tu-
[40] do muito sofisticado e atingindo altos níveis de audiên-
cia nos programas de TV: já seremos um país povoado
por cozinheiros, quer dizer, por chefs de cuisine?**
    Temas palpitantes, certamente de interesse públi-
co, estão no campo da educação: há, por exemplo,
[45] quem veja nos livros de História uma orientação ideoló-
gica conduzida pelos autores; há quem defenda uma
neutralidade absoluta diante de fatos que seriam indis-
cutíveis. Que sentido mesmo tiveram a abolição da es-
cravatura e a proclamação da República? E o suicídio
[50] de Getúlio Vargas? E os acontecimentos de 1964? Já a
literatura e a redação andam questionadas como itens
de vestibular: mas sob quais argumentos o desem-
penho linguístico e a arte literária seriam dispensáveis
numa formação escolar de verdade?
[55]    Enfim, o cronista que se dizia sem assunto de re-
pente fica aflito por ter de escolher um no infinito car-
dápio digital de assuntos. Que esperará ler seu leitor?
Amenidades? Alguma informação científica? A quadra-
tura do círculo encontrada pelo futebol alemão? A situa-
[60] ção do cinema e do teatro nacionais, dependentes de fi-
nanciamento por incentivos fiscais? Os megatons da
última banda de rock que visitou o Brasil? O ativismo
político das ruas? Uma viagem fantasiosa pelo interior
de um buraco negro, esse mistério maior tocado pela
[65] Física? A posição do Reino Unido diante da União
Europeia?
    Houve época em que bastava ao cronista ser
poético: o reencontro com a primeira namoradinha, uma
tarde chuvosa, um passeio pela infância distante, um
[70] amor machucado, tudo podia virar uma valsa melan-
cólica ou um tango arrebatador. Mas hoje parece que
estamos todos mais exigentes e utilitaristas, e os jovens
cronistas dos jornais abordam criticamente os rumo-
res contemporâneos, valem-se do vocabulário ligado a
[75] novos comportamentos, ou despejam um humor ácido
em seus leitores, num tempo sem nostalgia e sem
utopias.
    É bom lembrar que o papel em que se imprimem
livros, jornais e revistas está sob ameaça como suporte
[80] de comunicação. O mesmo ocorre com o material das
fitas, dos CDs e DVDs: o mundo digital armazena tudo
e propaga tudo instantaneamente. Já surgem incon-
táveis blogs de cronistas, onde os autores discutem
on-line com seus leitores aspectos da matéria tratada em
[85] seus textos. A interatividade tornou-se praticamente
uma regra: há mesmo quem diga que a própria noção
de autor, ou de autoria, já caducou, em função da
multiplicidade de vozes que se podem afirmar num
mesmo espaço textual. Num plano cósmico: quem é o
[90] autor do Universo? Deus? O Big Bang? A Física é que
explica tudo ou deixemos tudo com o criacionismo?
    Enquanto não chega seu apocalipse profissional,
o cronista de periódico ainda tem emprego, o que não é
pouco, em tempo de crise. Pois então que arrume as-
[95] sunto, e um bom assunto, para não perder seus
leitores. Como não dá para ser sempre um Machado de
Assis, um Rubem Braga, um Luis Fernando Verissimo,
há que se contentar com um mínimo de estilo e uma
boa escolha de tema. A variedade da vida há de
[100] conduzi-lo por um bom caminho; é função do cronista
encontrar algum por onde possa transitar acompanhado
de muitos e, de preferência, bons leitores.
',
'https://app.estuda.com/questoes/?id=6481786'),
(10, 'Sobre o que se tem no trecho acima, afirma-se com correção:', 197, 5, 2017, 3, '', 'https://app.estuda.com/questoes/?id=6481786'),
(10, 'Sobre o que se tem no trecho acima, afirma-se com correção:', 198, 5, 2017, 3, '', 'https://app.estuda.com/questoes/?id=6481786'),
(10, 'Sobre o que se tem no trecho acima, afirma-se com correção:', 199, 5, 2017, 3, '', 'https://app.estuda.com/questoes/?id=6481786'),
(10, 'Sobre o que se tem no trecho acima, afirma-se com correção:', 200, 5, 2017, 3, '', 'https://app.estuda.com/questoes/?id=6481786');



select * from questoes;
select * from temas;
select * from topicos;
select * from relevancia;
select * from alternativas;
select * from vestibulares;
select * from cliente;


create view por_vestibular as 

select q.id_q, q.enunciado as enunciado_da_questao,
q.ano, v.nome as nome_do_vestibular,
tm.nome as nome_do_tema,tp.nome_topico,
a.enunciado as enunciado_da_alternativa,
a.validacao, a.comentario as comentario_do_especialista,
r.relevancia_grau as relevancia_da_questao,
q.texto,
q.link_font as link  from questoes as q
inner join topicos as tp 
on q.topicos = tp.id_t
inner join temas as tm
on tp.tema = tm.id_tema
inner join alternativas as a
on q.alternativas = a.id_alternativa
inner join vestibulares as v 
on q.vestibulares = v.id_v
inner join relevancia as r
on q.relevancia = r.id_r
order by q.id_q,q.enunciado, a.enunciado

select * from por_vestibular;

select * from por_vestibular where nome_do_vestibular = 'Enem' and (nome_topico = 'Barroco' or nome_topico = 'Arcadismo' or nome_topico = 'Literatura contemporânea') and relevancia_da_questao = 'Médio' order by id_q ;

--Demonstração de rota --
-- http://localhost:3000/busca/porvest/:nomev?topico=@topicoid


select * from cliente;

SELECT email, senha from cliente;

insert into cliente(email, senha) values ('victor@gmail.com', '134103201');
insert into cliente(email, senha) values ('admin@gmail.com', 'admin123');