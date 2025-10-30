// Script para manipular o DOM e alterar o texto de um elemento
function changeElementText() {
    // Seleciona um elemento pelo ID (você pode alterar conforme necessário)
    const element = document.getElementById('targetElement');
    
    if (element) {
        // Altera o texto do elemento
        element.textContent = 'Texto alterado pelo script!';
        console.log('Texto do elemento alterado com sucesso!');
    } else {
        console.log('Elemento com ID "targetElement" não encontrado.');
    }
}

// Executa a função quando o DOM estiver carregado
document.addEventListener('DOMContentLoaded', changeElementText);

// Função para demonstrar como alterar texto de outros elementos
function changeTextBySelector(selector, newText) {
    const elements = document.querySelectorAll(selector);
    
    elements.forEach((element, index) => {
        element.textContent = `${newText} (elemento ${index + 1})`;
    });
    
    return elements.length;
}