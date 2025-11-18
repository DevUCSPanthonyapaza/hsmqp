export const useQuickActions = () => {
  const actions = [
    {
      id: 'new-flow',
      label: 'Nuevo Flujo',
      icon: 'pi pi-plus',
      shortcut: 'N',
      handler: () => navigateTo('/documentos/emitidos/crear')
    },
    {
      id: 'search-doc',
      label: 'Buscar Doc.',
      icon: 'pi pi-search',
      shortcut: 'F',
      handler: () => {
        // Abrir modal de búsqueda
        const searchInput = document.querySelector('input[type="search"]') as HTMLInputElement;
        if (searchInput) {
          searchInput.focus();
        }
      }
    },
    {
      id: 'reports',
      label: 'Reportes',
      icon: 'pi pi-chart-bar',
      shortcut: 'R',
      handler: () => navigateTo('/reportes')
    },
    {
      id: 'config',
      label: 'Configurar',
      icon: 'pi pi-cog',
      shortcut: 'C',
      handler: () => navigateTo('/configuracion')
    }
  ];

  // Manejar atajos de teclado
  const handleKeyPress = (event: KeyboardEvent) => {
    if (event.ctrlKey || event.metaKey) {
      const action = actions.find(a => 
        a.shortcut.toLowerCase() === event.key.toLowerCase()
      );
      if (action) {
        event.preventDefault();
        action.handler();
      }
    }
  };

  onMounted(() => {
    document.addEventListener('keydown', handleKeyPress);
  });

  onUnmounted(() => {
    document.removeEventListener('keydown', handleKeyPress);
  });

  return {
    actions
  };
};