# 🧠 Mestre da Lógica - App Educacional em Flutter

**Mestre da Lógica** é um aplicativo móvel desenvolvido em Flutter com o objetivo de ensinar Fundamentos de Lógica de Programação de forma interativa, gamificada e prática.

## 🎯 Objetivo
O projeto visa auxiliar iniciantes na área de tecnologia a compreenderem conceitos essenciais (como Algoritmos, Variáveis, Condicionais e Loops) através de um sistema de quiz progressivo, onde o aprendizado é reforçado por feedback imediato e explicações didáticas.

## 📱 Funcionalidades Principais
* **3 Níveis de Dificuldade:** Fácil (Conceitos), Médio (Lógica/Condicionais) e Difícil (Loops/Vetores).
* **Sistema de Aprovação:** O usuário só desbloqueia o próximo nível se atingir **60% de acerto**.
* **Modo Revisão:** Após o teste, é possível visualizar o gabarito com cores (Verde/Vermelho) e explicações detalhadas para cada erro.
* **Persistência de Dados:** O progresso e as respostas ficam salvos localmente no dispositivo (funcionamento offline total).

## 🛠 Instalação e Execução

Para rodar o projeto localmente, siga os passos:

1. **Pré-requisitos:** Certifique-se de ter o [Flutter SDK](https://flutter.dev/docs/get-started/install) instalado.
2. **Clone o repositório:**
   ```bash
   git clone [https://github.com/andredias-source/projI_topicos.git](https://github.com/andredias-source/projI_topicos.git)

## Instale as dependências:

**1°** cd projI_topicos
**2°** flutter clean
**3°** flutter pub get


## Execute o App:

flutter run


## 📂 Estrutura do Projeto
O código segue o padrão de Organização Modular, separando responsabilidades:

lib/data/: Contém o banco de questões estático.

lib/models/: Classes que definem a estrutura dos dados.

lib/screens/: Telas do aplicativo (Boas-vindas, Home, Quiz, Resultado).

lib/main.dart: Configuração inicial e tema.

## 👥 Créditos
Desenvolvido por André Dias como parte da avaliação de Tópicos / Desenvolvimento Mobile.
