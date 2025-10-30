// Script para salvar o conteúdo do script de manipulação DOM em um arquivo com nome aleatório
const fs = require('fs');
const path = require('path');

// Conteúdo do script de manipulação DOM
const domScriptContent = `// Script para manipular o DOM e alterar o texto de um elemento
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
        element.textContent = \`\${newText} (elemento \${index + 1})\`;
    });
    
    return elements.length;
}`;

// Função para gerar um nome de arquivo aleatório
function generateRandomFileName(prefix = 'dom_script', extension = '.js') {
    const randomString = Math.random().toString(36).substring(2, 10); // Gera uma string aleatória
    return `${prefix}_${randomString}${extension}`;
}

// Gera um nome de arquivo aleatório
const randomFileName = generateRandomFileName();

// Caminho completo do arquivo
const filePath = path.join('/workspace', randomFileName);

// Escreve o conteúdo no arquivo
fs.writeFileSync(filePath, domScriptContent);

console.log(`Script DOM salvo no arquivo: ${randomFileName}`);
console.log(`Caminho completo: ${filePath}`);