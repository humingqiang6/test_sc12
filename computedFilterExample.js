// Exemplo de propriedade computada em Vue para filtrar uma lista
// e salvar em um arquivo

// Exemplo de componente Vue com propriedade computada
const MyComponent = {
  data() {
    return {
      // Lista original de itens
      items: [
        { id: 1, name: 'Maçã', category: 'fruta', price: 2.50 },
        { id: 2, name: 'Carro', category: 'veículo', price: 30000 },
        { id: 3, name: 'Banana', category: 'fruta', price: 1.80 },
        { id: 4, name: 'Bicicleta', category: 'transporte', price: 800 },
        { id: 5, name: 'Laranja', category: 'fruta', price: 3.00 }
      ],
      // Critério de filtro
      filterTerm: 'fruta'
    }
  },
  computed: {
    // Propriedade computada que filtra a lista com base na categoria
    filteredItems() {
      return this.items.filter(item => 
        item.category.toLowerCase().includes(this.filterTerm.toLowerCase())
      )
    }
  },
  methods: {
    // Método para salvar os itens filtrados em um arquivo
    saveFilteredItemsToFile() {
      const filename = `filtered-items-${Date.now()}.json`;
      const dataToSave = JSON.stringify(this.filteredItems, null, 2);
      
      // Criar um blob e salvar como arquivo
      const blob = new Blob([dataToSave], { type: 'application/json' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = filename;
      document.body.appendChild(a);
      a.click();
      
      // Limpar o objeto URL após o download
      setTimeout(() => {
        document.body.removeChild(a);
        window.URL.revokeObjectURL(url);
      }, 0);
    }
  }
};

// Exemplo de uso com Vue 3 Composition API
import { ref, computed } from 'vue';

function useFilteredItems() {
  const items = ref([
    { id: 1, name: 'Maçã', category: 'fruta', price: 2.50 },
    { id: 2, name: 'Carro', category: 'veículo', price: 30000 },
    { id: 3, name: 'Banana', category: 'fruta', price: 1.80 },
    { id: 4, name: 'Bicicleta', category: 'transporte', price: 800 },
    { id: 5, name: 'Laranja', category: 'fruta', price: 3.00 }
  ]);
  
  const filterTerm = ref('fruta');
  
  // Propriedade computada para filtrar itens
  const filteredItems = computed(() => {
    return items.value.filter(item => 
      item.category.toLowerCase().includes(filterTerm.value.toLowerCase())
    );
  });
  
  // Função para salvar itens filtrados em arquivo com nome aleatório
  const saveFilteredItems = () => {
    const timestamp = Date.now();
    const randomNum = Math.floor(Math.random() * 1000);
    const filename = `filtered-items-${timestamp}-${randomNum}.json`;
    const dataToSave = JSON.stringify(filteredItems.value, null, 2);
    
    // Criar e baixar o arquivo
    const element = document.createElement('a');
    const file = new Blob([dataToSave], { type: 'application/json' });
    element.href = URL.createObjectURL(file);
    element.download = filename;
    document.body.appendChild(element);
    element.click();
    
    // Limpar
    document.body.removeChild(element);
  };
  
  return {
    items,
    filterTerm,
    filteredItems,
    saveFilteredItems
  };
}

// Exportar ambos os exemplos
export { MyComponent, useFilteredItems };