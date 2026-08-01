### ⚡ 01. Visão Geral & Proposta do Sistema

> Simulador de orquestração de microsserviços rodando localmente em ambiente **Node.js**, arquiteturalmente inspirado no modelo de máquinas de estado do **AWS Step Functions**.
>
> O sistema implementa uma pipeline desacoplada e modular para o processamento de pedidos em tempo real. A lógica de atendimento foi dividida em funções isoladas que realizam o *parse* de texto livre enviado pelo cliente, validam regras de negócio contra uma base de dados local (cardápio) e sintetizam a resposta final de confirmação de forma leve, previsível e sem sobrecarga de infraestrutura.

---


### 🏗️ 02. Arquitetura & Coordenação de Estados

> Em arquiteturas distribuídas baseadas em microsserviços, a coordenação de tarefas encadeadas é essencial para garantir a consistência do fluxo sem criar acoplamento rígido entre os serviços.
>
> Esta aplicação demonstra como gerenciar a transição de estados e a passagem de contexto entre funções independentes. Cada etapa do processamento atua como uma unidade funcional única, permitindo isolamento de responsabilidades, facilidade na escrita de testes unitários e escalabilidade independente de cada módulo.

---

<img width="726" height="444" alt="image" src="https://github.com/user-attachments/assets/b7a11e1e-a88a-447f-8838-b31cfa50adcc" />

### ⚙️ 03. Módulos do Sistema & Responsabilidades

| Módulo | Função Arquitetural |
| :--- | :--- |
| **Parser de Texto Livre** | Recebe a entrada não estruturada do cliente, higieniza a string e extrai tokens relevantes (*itens, variações e quantidades*). |
| **Validador de Cardápio & Preços** | Confronta os itens extraídos contra a base do menu local, aplicando regras de precificação, calculando o subtotal e identificando inconsistências ou itens fora de estoque. |
| **Gerador de Confirmação** | Consolida o payload final de saída, retornando um objeto estruturado e pronto para consumo por serviços de mensageria ou interfaces de usuário. |

---
