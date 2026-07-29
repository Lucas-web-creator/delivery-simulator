⚡ Microservice Workflow Orchestrator
Simulador de orquestração de microsserviços rodando localmente em ambiente Node.js, arquiteturalmente inspirado no modelo de estados do AWS Step Functions.

O sistema implementa uma pipeline desacoplada e modular para o processamento de pedidos em tempo real. A lógica de atendimento foi dividida em funções isoladas que realizam o parse de texto livre do cliente, validam regras de negócio contra uma base de dados local (cardápio) e sintetizam a resposta final de confirmação de forma leve, previsível e sem sobrecarga de infraestrutura.

📌 Visão Geral e Arquitetura
Em arquiteturas distribuídas baseadas em microsserviços, a coordenação de tarefas encadeadas é essencial para garantir a consistência do fluxo sem criar um acoplamento rígido entre os serviços.

Esta aplicação demonstra como gerenciar a transição de estados e a passagem de contexto entre funções independentes. Cada etapa do processamento atua como uma unidade funcional única, permitindo fácil manutenção, facilidade na escrita de testes unitários e escalabilidade isolada.

<img width="726" height="444" alt="image" src="https://github.com/user-attachments/assets/b7a11e1e-a88a-447f-8838-b31cfa50adcc" />



⚙️ Módulos e Responsabilidades
Parser de Texto Livre: Responsável por receber a entrada não estruturada enviada pelo cliente, higienizar a string e extrair os tokens relevantes (itens, variações e quantidades).

Validador de Cardápio e Preços: Executa a verificação dos itens solicitados contra a base de dados do menu, aplicando regras de precificação, calculando o valor total e identificando eventuais inconsistências ou itens indisponíveis.

Gerador de Confirmação: Módulo responsável por formatar e consolidar o payload de saída, retornando uma resposta clara, estruturada e pronta para consumo por serviços de mensageria ou interfaces de usuário.
