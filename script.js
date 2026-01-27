// Função para alterar o texto do elemento no DOM
function alterarTexto() {
    // Seleciona o elemento pelo ID
    const elemento = document.getElementById('texto-alvo');
    
    // Altera o conteúdo do elemento
    elemento.textContent = '✅ Texto alterado com sucesso! O DOM foi manipulado pelo JavaScript.';
    
    // Adiciona uma animação de destaque
    elemento.style.transition = 'all 0.3s ease';
    elemento.style.transform = 'scale(1.05)';
    elemento.style.borderColor = '#4CAF50';
    
    // Retorna ao normal após 300ms
    setTimeout(() => {
        elemento.style.transform = 'scale(1)';
    }, 300);
}

// Exemplo adicional: Manipulação do DOM carregando em eventos
document.addEventListener('DOMContentLoaded', function() {
    console.log('Página carregada. DOM pronto para manipulação.');
    
    // Adicionar efeito de fade-in ao carregar a página
    const container = document.querySelector('body');
    container.style.opacity = '0';
    container.style.transition = 'opacity 0.5s ease';
    
    setTimeout(() => {
        container.style.opacity = '1';
    }, 100);
});