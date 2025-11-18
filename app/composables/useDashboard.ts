import type { DashboardData } from '~/shared/types/dashboard';

export const useDashboard = () => {
  // Usar useAsyncData para manejar la carga de datos
  const { data: dashboardData, pending: isLoading, error, refresh } = useAsyncData<DashboardData | null>(
    'dashboard-data',
    async () => {
      try {
        // Llamar al endpoint unificado
        const response = await $fetch<{ success: boolean; data: DashboardData }>('/api/dashboard');
        return response.data;
      } catch (err) {
        console.error('Error loading dashboard:', err);
        return null;
      }
    },
    {
      server: false,
      lazy: true
    }
  );

  // Computar si es mayordomo basado en los datos del dashboard
  const isMayordomo = computed(() => {
    const { user } = useAuth();
    return user.value?.role?.name === 'mayordomo';
  });
  
  const filteredData = computed(() => {
    if (!dashboardData.value) return null;
    
    const data = { ...dashboardData.value };
    
    // Filtrar según el rol
    if (!isMayordomo.value) {
      delete (data as any).managementMetrics;
      delete (data as any).reminders;
      delete (data as any).approvalQueue;
    }
    
    return data;
  });

  // Último tiempo de actualización
  const lastUpdated = computed(() => {
    if (!dashboardData.value) return null;
    return new Date();
  });

  // Auto-refresh cada 30 segundos
  let refreshInterval: ReturnType<typeof setInterval> | null = null;

  const startAutoRefresh = () => {
    if (refreshInterval) return;
    
    refreshInterval = setInterval(() => {
      refresh();
    }, 30000);
  };

  const stopAutoRefresh = () => {
    if (refreshInterval) {
      clearInterval(refreshInterval);
      refreshInterval = null;
    }
  };

  onMounted(() => {
    startAutoRefresh();
  });

  onUnmounted(() => {
    stopAutoRefresh();
  });

  // Crear una función wrapper para refresh que sea más sencilla de usar
  const refreshData = async () => {
    await refresh();
  };

  return {
    data: filteredData,
    loading: isLoading,
    error,
    refresh: refreshData,
    isMayordomo,
    lastUpdated
  };
};