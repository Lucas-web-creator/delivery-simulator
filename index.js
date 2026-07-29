exports.handler = async (event) => {
    console.log("Recebendo input:", JSON.stringify(event));
    
    // O texto enviado pelo usuário (se vazio, usa um padrão de teste)
    const textoCliente = event.texto || "Quero 1 pizza de calabresa e 2 cocas";
    
    // Expressões regulares simples para simular a extração da IA (Parser)
    const pizzaMatch = textoCliente.toLowerCase().match(/(\d+)\s*pizza[s]?\s*de\s*([a-zA-Z]+)/);
    const bebidaMatch = textoCliente.toLowerCase().match(/(\d+)\s*coca[s]?|refrigerante[s]?/);

    const itens = [];
    
    if (pizzaMatch) {
        itens.push({
            tipo: "pizza",
            sabor: pizzaMatch[2],
            quantidade: parseInt(pizzaMatch[1])
        });
    }
    
    if (bebidaMatch) {
        itens.push({
            tipo: "bebida",
            sabor: "coca-cola",
            quantidade: parseInt(bebidaMatch[1])
        });
    }

    // Retorna o pedido estruturado corrigido sem espaços na chave do JSON
    return {
        cliente: event.cliente || "Cliente Padrão",
        itensExtraidos: itens,
        statusParsing: itens.length > 0 ? "SUCESSO" : "FALHA"
    };
};