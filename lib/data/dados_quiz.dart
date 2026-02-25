import '../models/questao_model.dart';

final List<NivelQuiz> niveisProgramacao = [
  // NÍVEL 1: FÁCIL
  NivelQuiz(
    titulo: "Nível Fácil",
    descricao: "Conceitos Básicos, Hardware e Variáveis",
    questoes: [
      Pergunta(
        enunciado: "1. O que é um Algoritmo?",
        alternativas: ["Um vírus de computador", "Uma sequência de passos lógicos", "Uma peça física do PC", "Um erro de sistema"],
        indiceCorreto: 1,
        explicacao: "Algoritmo é como uma receita de bolo: uma série de instruções definidas para realizar uma tarefa.",
      ),
      Pergunta(
        enunciado: "2. Qual variável é ideal para guardar um nome?",
        alternativas: ["Int (Inteiro)", "Boolean (Lógico)", "String (Texto)", "Float (Decimal)"],
        indiceCorreto: 2,
        explicacao: "String (cadeia de caracteres) é o tipo de dado padrão para armazenar textos e palavras.",
      ),
      Pergunta(
        enunciado: "3. O que imprime o código: print(10 + 5)?",
        alternativas: ["105", "15", "Erro", "10 + 5"],
        indiceCorreto: 1,
        explicacao: "O computador processa a soma matemática dos números inteiros (10 mais 5) antes de exibir.",
      ),
      Pergunta(
        enunciado: "4. O que é Hardware?",
        alternativas: ["Parte lógica (Programas)", "Parte física (Peças)", "Internet", "Nuvem"],
        indiceCorreto: 1,
        explicacao: "Hardware corresponde a tudo que você pode tocar: monitor, teclado, processador, memória RAM.",
      ),
      Pergunta(
        enunciado: "5. O que significa 'Debugar'?",
        alternativas: ["Criar um código", "Apagar o PC", "Encontrar e corrigir erros", "Salvar o arquivo"],
        indiceCorreto: 2,
        explicacao: "Debugging (depuração) é o processo de investigar o código para achar 'bugs' (falhas) e consertá-los.",
      ),
      Pergunta(
        enunciado: "6. Qual destes é um dispositivo de Entrada?",
        alternativas: ["Monitor", "Impressora", "Teclado", "Caixa de Som"],
        indiceCorreto: 2,
        explicacao: "O teclado envia dados para o computador (entrada). Os outros apenas mostram resultados (saída).",
      ),
      Pergunta(
        enunciado: "7. O sistema binário usa quais números?",
        alternativas: ["1 e 2", "0 e 1", "0 a 9", "Todos os números"],
        indiceCorreto: 1,
        explicacao: "Os computadores funcionam internamente com eletricidade ligada (1) ou desligada (0).",
      ),
      Pergunta(
        enunciado: "8. Para que servem os 'Comentários' no código?",
        alternativas: ["Para o computador ler", "Para deixar o código bonito", "Para explicar o código ao programador", "Para travar o sistema"],
        indiceCorreto: 2,
        explicacao: "Comentários são ignorados pelo computador; servem apenas para humanos entenderem o que foi feito.",
      ),
      Pergunta(
        enunciado: "9. O que é um Fluxograma?",
        alternativas: ["Um gráfico de ações da bolsa", "Representação gráfica de um algoritmo", "Um erro de rede", "Um tipo de memória"],
        indiceCorreto: 1,
        explicacao: "Fluxogramas usam formas geométricas (como losangos e retângulos) para desenhar a lógica de um programa.",
      ),
      Pergunta(
        enunciado: "10. Qual variável guarda verdadeiro ou falso?",
        alternativas: ["String", "Int", "Boolean", "Char"],
        indiceCorreto: 2,
        explicacao: "Variáveis Booleanas (boolean) só aceitam dois valores: True (Verdadeiro) ou False (Falso).",
      ),
    ],
  ),

  // NÍVEL 2: MÉDIO
  NivelQuiz(
    titulo: "Nível Médio",
    descricao: "Estruturas Condicionais (Se/Senão) e Operadores",
    questoes: [
      Pergunta(
        enunciado: "1. Para que serve o 'IF'?",
        alternativas: ["Repetir código", "Declarar variável", "Tomar uma decisão", "Encerrar o programa"],
        indiceCorreto: 2,
        explicacao: "A estrutura IF (Se) verifica uma condição. Se for verdadeira, executa um bloco de código.",
      ),
      Pergunta(
        enunciado: "2. O resultado de (True E False) é:",
        alternativas: ["True", "False", "Null", "Erro"],
        indiceCorreto: 1,
        explicacao: "No operador AND (E), todas as condições precisam ser verdadeiras. Se uma falhar, tudo é falso.",
      ),
      Pergunta(
        enunciado: "3. O símbolo '!=' significa:",
        alternativas: ["Igual", "Recebe", "Diferente", "Maior que"],
        indiceCorreto: 2,
        explicacao: "Em linguagens como C, Java, Dart e Python, != verifica se dois valores não são iguais.",
      ),
      Pergunta(
        enunciado: "4. O que faz o 'ELSE'?",
        alternativas: ["Executa se o IF for falso", "Executa sempre", "Para o código", "Cria um loop"],
        indiceCorreto: 0,
        explicacao: "Else (Senão) é a alternativa: ele roda apenas quando a condição do IF não foi atendida.",
      ),
      Pergunta(
        enunciado: "5. Resultado de (5 > 3) OU (2 == 2):",
        alternativas: ["True", "False", "Erro", "Null"],
        indiceCorreto: 0,
        explicacao: "No operador OU (OR), basta que uma das condições seja verdadeira para o resultado final ser True.",
      ),
      Pergunta(
        enunciado: "6. O que é indentação?",
        alternativas: ["Um erro de sintaxe", "O recuo do texto para organizar o código", "Apagar linhas", "Compilar o código"],
        indiceCorreto: 1,
        explicacao: "Indentação é o espaçamento à esquerda que define quais linhas pertencem a qual bloco (como dentro de um IF).",
      ),
      Pergunta(
        enunciado: "7. O operador '%' (módulo) retorna:",
        alternativas: ["A porcentagem", "A divisão exata", "O resto da divisão", "A multiplicação"],
        indiceCorreto: 2,
        explicacao: "Exemplo: 5 % 2 resulta em 1, pois 5 dividido por 2 dá 2 e sobra (resta) 1.",
      ),
      Pergunta(
        enunciado: "8. Uma condição IF dentro de outro IF chama-se:",
        alternativas: ["Loop", "Aninhamento (Nested)", "Concatenação", "Erro lógico"],
        indiceCorreto: 1,
        explicacao: "Estruturas aninhadas ocorrem quando colocamos um comando dentro do bloco de outro comando igual.",
      ),
      Pergunta(
        enunciado: "9. Qual operador verifica igualdade?",
        alternativas: ["=", "==", "+=", "--"],
        indiceCorreto: 1,
        explicacao: "Um igual (=) é atribuição. Dois iguais (==) é comparação/verificação.",
      ),
      Pergunta(
        enunciado: "10. Switch/Case é usado para:",
        alternativas: ["Loops infinitos", "Múltiplas escolhas de valor", "Somar números", "Declarar arrays"],
        indiceCorreto: 1,
        explicacao: "Switch é uma alternativa mais limpa ao uso de muitos IFs/ELSE IFs quando testamos uma mesma variável.",
      ),
    ],
  ),

  // NÍVEL 3: DIFÍCIL
  NivelQuiz(
    titulo: "Nível Difícil",
    descricao: "Laços de Repetição, Vetores e Funções",
    questoes: [
      Pergunta(
        enunciado: "1. O Loop 'While' executa quando?",
        alternativas: ["Apenas uma vez", "Enquanto a condição for verdadeira", "Aleatoriamente", "Nunca"],
        indiceCorreto: 1,
        explicacao: "While (Enquanto) continua repetindo o bloco de código até que a condição de controle se torne falsa.",
      ),
      Pergunta(
        enunciado: "2. Em array[0, 10, 20], qual o índice do valor 10?",
        alternativas: ["0", "1", "2", "3"],
        indiceCorreto: 1,
        explicacao: "Em computação, a contagem de índices (posições) geralmente começa em 0. Logo, índice 1 guarda o segundo valor.",
      ),
      Pergunta(
        enunciado: "3. O que é um Loop Infinito?",
        alternativas: ["Um loop que nunca para", "Um loop muito rápido", "Um loop vazio", "Um erro de digitação"],
        indiceCorreto: 0,
        explicacao: "Acontece quando a condição de parada do loop nunca é atingida, travando o programa.",
      ),
      Pergunta(
        enunciado: "4. Qual a estrutura básica do laço FOR?",
        alternativas: ["(inicio; fim)", "(condição)", "(inicialização; condição; incremento)", "(var x)"],
        indiceCorreto: 2,
        explicacao: "Exemplo clássico: for(int i=0; i<10; i++). Ele define onde começa, quando para e como avança.",
      ),
      Pergunta(
        enunciado: "5. Para que serve uma 'Função'?",
        alternativas: ["Para deixar o código lento", "Para reaproveitar blocos de código", "Para criar vírus", "Para formatar o PC"],
        indiceCorreto: 1,
        explicacao: "Funções permitem agrupar uma lógica e chamá-la várias vezes sem precisar reescrever o código.",
      ),
      Pergunta(
        enunciado: "6. O que o comando 'break' faz em um loop?",
        alternativas: ["Quebra o computador", "Reinicia o loop", "Interrompe/Sai do loop imediatamente", "Pula uma linha"],
        indiceCorreto: 2,
        explicacao: "O break força a saída imediata da estrutura de repetição, ignorando o restante das iterações.",
      ),
      Pergunta(
        enunciado: "7. O que é um Array (Vetor)?",
        alternativas: ["Uma variável simples", "Uma coleção ordenada de dados", "Uma função matemática", "Um botão"],
        indiceCorreto: 1,
        explicacao: "Arrays são estruturas capazes de armazenar múltiplos valores do mesmo tipo em uma única variável.",
      ),
      Pergunta(
        enunciado: "8. O que significa 'Stack Overflow'?",
        alternativas: ["Memória vazia", "Estouro da pilha de memória", "Site de notícias", "Computador desligado"],
        indiceCorreto: 1,
        explicacao: "Geralmente ocorre em recursão infinita, quando a memória reservada para a pilha de execução se esgota.",
      ),
      Pergunta(
        enunciado: "9. O laço 'Do-While' garante que:",
        alternativas: ["O código rode infinitamente", "O código nunca rode", "O código rode pelo menos uma vez", "O código trave"],
        indiceCorreto: 2,
        explicacao: "Diferente do While (que testa antes), o Do-While executa primeiro e testa a condição depois.",
      ),
      Pergunta(
        enunciado: "10. Se um array tem tamanho 5, qual o último índice?",
        alternativas: ["5", "4", "6", "0"],
        indiceCorreto: 1,
        explicacao: "Se começa em 0, os índices são 0, 1, 2, 3 e 4. O último índice é sempre (Tamanho - 1).",
      ),
    ],
  ),
];