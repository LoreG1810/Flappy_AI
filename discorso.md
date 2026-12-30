# Come impara un’IA: il discorso

Per ragazzi dai 14 ai 19 anni, ognuno con un computer e il gioco davanti. Il testo normale è da dire, quello in *corsivo* sono indicazioni per te.

## Scaletta

| Parte |
| --- |
| 1. Introduzione |
| 2. Si prova il gioco e si cambiano le impostazioni |
| 3. La matematica di un neurone |
| 4. Giocatore contro IA |
| 5. Dal 1943 a ChatGPT |
| 6. Conclusione e domande |

## 1. Introduzione

Buongiorno a tutti, prima di iniziare voglio farvi una domanda, tutti avete usato almeno una volta ChatGPT, Claude o Gemini, giusto? Bene qualcuno di voi sa dirmi come funzionano?

L’obiettivo di quest’ora è questo: quando uscite di qui, dovete sapere come ragiona una rete neurale, cioè il meccanismo che sta alla base dei LLM e le IA.

Volendo potremmo partire direttamente da Chatgpt, ma sarebbe troppo complicato. Il modo piu semplice è partire da qualcosa di piccolo, infatti utilizzeremo un gioco.

È una versione di Flappy Bird, programmato da me. Nella mia versione un piccolo robottino deve scappare dalle intelligenze artificiali.

Faremo così: iniziate a giocare per prendere familiarità, poi vediamo come funziona, poi vi cimenterete nei vari livelli. Alla fine vedremo come siamo passati da reti neurali semplici come questa ai modelli di oggi.

## 2. Si prova il gioco e si cambiano le impostazioni 

### Prima si gioca 

Se volete andate a sbirciare nelle impostazioni e poi premete `Gioca` per cominciare la partita.

*Lasciali giocare circa 4 minuti, poi falli fermare.*

Cosa guardate per decidere quando saltare? *Lascia rispondere.*

Quanto è lontano il muro, dov’è il buco, se state salendo o cadendo. Come voi anche l'intelligenza artificiale guarderà queste informazioni.

## 3. La matematica di un neurone 

Una rete neurale è fatta di tanti pezzi piccoli, tutti uguali, che si chiamano **neuroni**. Se capite come funziona uno, avete capito la parte più importante.

### Il calcolo 

Un neurone prende dei numeri come input e li processa attraverso dei semplici calcoli di moltiplicazione e addizione restituendoci un nuovo numero

*Disegna alla lavagna la rete e spiega singolarmente i pesi e i bias*

### La formula 

Vediamo insieme il procedimento e poi anche la formula precisa di un singolo neurone.

#### La Moltiplicazione e la prima Addizione

Per prima cosa dobbiamo moltiplicare ogni input $x$ per il suo peso $w$ e poi sommiamo insieme tutti i prodotti.

#### La seconda Addizione

Aggiungiamo al totale il bias

#### La Funzione di Attivazione

Infine passiamo il totale all'interno della funzione di attivazione, che in questo caso è la **Tangente Iperbolica** che ha la particolarita di avere come dominio l'insimeme $\mathbb{R}$ e come codominio $(-1; 1)$

$$
y = \tanh(x_1 w_1 + x_2 w_2 + x_3 w_3 + x_4 w_4 + b)
$$

Per mantenere la formula più ordinata e generalizarla possiamo scriverla utilizzando la sommatoria, che ci dice di sommare tutti i valori di $x \cdot w$.

$$
y = \tanh\left(\sum_{i=1}^{n} x_i w_i + b\right)
$$

### Dal neurone alla rete 

Ma da solo un neurone non riesce a fare quasi nulla, perciò, come potete vedere nel disegno, li colleghiamo insieme creando una **Rete Neurale** in questo modgito i risultati del primo strato diventano l'input del secondo.

Nel nostro caso la rete ha 25 parametri modificabili, a confronto con il primo modello di ChatGPT aveva **175 miliardi** di parametri e si stima che astra 6.2 (il modello piu recente) abbia **10 mila miliardi** di parametri; tornando a noi la nostra rete esegue i calcoli 60 volte al secondo, se il risultato finale è maggiore di 0 salta.

## 4. Giocatore contro IA

Adesso che avete capito come funzionano i calcoli resta ancora una domanda, chi ha scelto questi numeri? In realtà nessuno, si sono scelti da soli.

Abbiamo cominciato con 50 reti, tutti con numeri casuali e quasi tutti perdevano subito. Serviva un modo per premiare le reti migliori dandogli un voto.

$$
voto = score \cdot 10 + tempo
$$

Una volta valutati teniamo solo i 4 migliori, mischiamo tra di loro i valori dei pesi e dei biases aggiungendo una piccola chance per una mutazione. Ripetendo questo passaggio per decine di volte otteniamo un meccanismo che simula la selezione naturale, infatti ad ogni **Generazione** le nostre reti migliorano leggermente.

Adesso sfiderete i 4 livelli, ognuno appartenente a una generazione differente e più forte del precedente.

*Tutti giocano lo stesso livello, un paio di minuti ciascuno. Prima di ogni livello di’ la frase qui sotto.*

- **Facile, generazione 3.** Di solito supera circa 3 muri. I suoi numeri sono ancora quasi casuali.
- **Medio, generazione 6.** Solo 3 generazioni dopo, arriva a circa 15 muri.
- **Difficile, generazione 9.** Siamo tra 35 e 40 muri e ormai se la cava anche con quelli che si muovono.
- **Impossibile, generazione 101.** Nelle prove ha giocato più di mezz’ora di fila senza morire mai.

*Dopo il Livello Imppossibile falli fermare.*

Tra il primo e l’ultimo livello il programma è identico. Non le abbiamo mai spiegato cos’è un muro o quando saltare. Sono cambiati solo i 25 numeri.

## 5. Dal 1943 a ChatGPT

Potreste pensare che questa sia una tecnologia nuova. In realtà l’idea ha più di ottant’anni.

*Scrivi le date alla lavagna una alla volta, mentre racconti.*

### Le origini

**1943.** Warren McCulloch e Walter Pitts descrivono il primo neurone artificiale. È solo un’idea sulla carta: un neurone che riceve segnali e si accende se sono abbastanza forti.

**1957.** Frank Rosenblatt inventa il **perceptron**. È simile al neurone che abbiamo calcolato prima, ma con una novità: può imparare, cioè correggere i suoi pesi quando sbaglia. Ne costruisce anche uno vero, una macchina collegata a dei sensori di luce.

### La delusione

**1969.** Marvin Minsky e Seymour Papert pubblicano un libro che dimostra i limiti di queste reti, quando hanno un solo strato. Molti concludono che le reti neurali non servano. L’interesse cala e i soldi per la ricerca si riducono: è uno dei periodi chiamati **inverno dell’IA**.

**1986.** David Rumelhart, Geoffrey Hinton e Ronald Williams fanno conoscere un metodo per allenare reti con più strati, la **backpropagation**. Il nome è difficile, l’idea no: quando la rete sbaglia, si calcola quanto ogni peso ha contribuito all’errore e lo si corregge un pochino.

Quindi l’idea c’era già. Mancavano i computer potenti e abbastanza dati.

### L’esplosione

**2012.** Arrivano entrambi. Una rete chiamata **AlexNet**, creata a Toronto nel gruppo di Hinton, partecipa a una gara in cui bisogna riconoscere cosa c’è nelle foto. Sbaglia nel 16% dei casi, contro circa il 25% del migliore dell’anno prima. È stata allenata su schede video, quelle fatte per i videogiochi. Da lì tutti tornano a puntare sulle reti neurali.

**2017.** Un gruppo di ricercatori di Google inventa il **Transformer**, un tipo di rete molto adatto ai testi. Quando elabora una parola, calcola quali altre parole della frase contano di più per capirla. Nella sigla GPT, la T sta proprio per Transformer.

**2020.** OpenAI presenta GPT-3, che ha 175 miliardi di pesi. Il nostro robottino ha solo 25: GPT-3 è 7 miliardi di volte più grande.

**2022, novembre.** Esce ChatGPT. Raggiunge un milione di utenti in 5 giorni e 100 milioni in circa due mesi.

**2024.** John Hopfield e Geoffrey Hinton vincono il premio Nobel per la fisica, per le scoperte che hanno reso possibili le reti neurali di oggi. È lo stesso Hinton del 1986.

### Cosa c’entra il robottino

Il robottino riceve dei numeri e risponde a una domanda: salto o non salto? ChatGPT riceve un testo, lo trasforma in numeri e risponde a un’altra domanda: qual è la prossima parola?

Se scrivo “Il gatto è salito sul...”, la rete dà un punteggio a ogni parola possibile. “Tetto” prende un punteggio alto, “lava” uno basso. Ne sceglie una tra le più probabili, la aggiunge e ricomincia, una parola alla volta.

Dentro ci sono sempre pesi, moltiplicazioni e somme. Cambia il modo di allenarla: invece dell’evoluzione si usa la backpropagation, quella del 1986, su una quantità enorme di testi.

## 6. Conclusione e domande

Torniamo all’inizio. Vi avevo detto che sareste usciti sapendo come ragiona una rete neurale. Sono tre idee:

1. Una rete neurale fa moltiplicazioni e somme.
2. Quello che sa fare sta nei suoi pesi.
3. I pesi non li scrive nessuno: si trovano provando e correggendo gli errori.

Questo spiega anche perché ChatGPT a volte sbaglia con grande sicurezza. Sceglie le parole più probabili e una frase probabile non è sempre una frase vera. Quindi usatelo, ma controllatelo sempre.

Un robottino con 25 numeri ha imparato a giocare meglio di noi. Adesso sapete come ha fatto. Grazie a tutti, avete domande?

*Se nessuno chiede niente, parti tu: “Secondo voi il robottino sa di stare giocando?”*

## Risposte alle domande probabili

**L’IA capisce davvero quello che dice?** È molto brava a usare il linguaggio e a ragionare su tanti problemi. Se questo sia “capire” come capiamo noi, ne discutono ancora anche gli esperti.

**È cosciente? Prova emozioni?** Sa parlare di emozioni perché ha letto tantissimi testi umani. Questo non dimostra che le provi. È una domanda ancora aperta.

**Ci ruberà il lavoro?** Alcuni lavori cambieranno, altri nasceranno. Nessuno sa dire con certezza quanto. Saperla usare bene e saper controllare quello che dice, aiuta.

**Impara mentre le parlo?** Di solito no: i pesi restano fermi durante la conversazione, come quelli dell’uccellino durante la partita. Alcuni servizi però possono usare le chat per allenare versioni future: si controlla nelle impostazioni.

**A cosa serve la tanh?** Senza, tanti neuroni collegati farebbero lo stesso lavoro di uno solo. La tanh permette alla rete di imparare regole più complicate.

**Quanto ci ha messo il robottino a imparare?** Poche generazioni per diventare bravo, circa cento per il Campione. Con il gioco accelerato sono minuti, non giorni.

**Con cosa hai fatto il gioco?** Il gioco è fatto con Godot, la parte che crea le nuove generazioni è scritta in Python.

## Prima di iniziare

- **Prova il gioco su un computer della scuola**, con la stessa rete e lo stesso browser che useranno i ragazzi. Il filtro della scuola potrebbe bloccare itch.io.
- **Porta il gioco anche su chiavetta**, in versione Windows.
- Controlla che le impostazioni usate nella parte 2 ci siano, e che si possano riportare facilmente ai valori di partenza.
- Controlla che nel menu funzionino i livelli Principiante, Medio, Difficile e Campione.
- Rifai da solo i due calcoli della parte 3 e portali scritti su un foglio.
- Se la barra spaziatrice non risponde, basta fare clic dentro il gioco.
- Se il giocatore muore per primo, i muri si fermano e la partita finisce lì.
- Il Principiante a volte va meglio del previsto, il Medio peggio. Se succede, dillo: conta anche la fortuna.

## Se il tempo non torna

- **Sei in ritardo:** salta il livello Medio, e nella storia racconta solo 1943, 1957, 1986, 2017 e 2022. Risparmi circa 5 minuti.
- **Sei in anticipo:** fai inventare a loro i pesi di un neurone, e calcolate insieme se l’uccello salta.

## Fonti della parte storica

- [IBM, storia dell’intelligenza artificiale](https://www.ibm.com/think/topics/history-of-artificial-intelligence): 1943, 1957, 1969, 1986, 2012, 2020, 2022
- [Università Adam Mickiewicz, storia delle reti neurali](https://bnaskrecki.faculty.wmi.amu.edu.pl/nnets/_build/html/part1_origins/ch03_timeline.html): perceptron, inverno dell’IA, backpropagation
- [eCampusOntario, breve storia dei modelli linguistici](https://ecampusontario.pressbooks.pub/llmtoolsforstemteachinginhighered/chapter/2000-present-day-promise-realized-and-mass-adoption/): Transformer, GPT-3, utenti di ChatGPT
- [American Institute of Physics, Nobel 2024](https://www.aip.org/aip/celebrating-2024-nobel-physics-prize)
