import { defineStore } from 'pinia';
import type { DashboardData, UserRole } from '~/shared/types/dashboard';

export const useDashboardStore = defineStore('dashboard', () => {
  const data = ref<DashboardData | null>(null);
  const loading = ref(false);
  const lastUpdated = ref<Date | null>(null);
  const userRole = ref<UserRole | null>(null);
  const preferences = ref({
    layout: 'default',
    visibleSections: ['metrics', 'urgent', 'activity', 'actions'],
    autoRefresh: true
  });

  const fetchDashboardData = async (role: string) => {
    loading.value = true;
    try {
      const endpoint = role === 'mayordomo' 
        ? '/api/dashboardMayordomo' 
        : '/api/dashboardSecretaria';
      
      const response = await $fetch<DashboardData>(endpoint);
      data.value = response;
      lastUpdated.value = new Date();
    } catch (error) {
      console.error('Error fetching dashboard data:', error);
      throw error;
    } finally {
      loading.value = false;
    }
  };

  const updatePreferences = (newPreferences: Partial<typeof preferences.value>) => {
    preferences.value = { ...preferences.value, ...newPreferences };
  };

  const toggleSection = (section: string) => {
    const index = preferences.value.visibleSections.indexOf(section);
    if (index > -1) {
      preferences.value.visibleSections.splice(index, 1);
    } else {
      preferences.value.visibleSections.push(section);
    }
  };

  return {
    data,
    loading,
    lastUpdated,
    userRole,
    preferences,
    fetchDashboardData,
    updatePreferences,
    toggleSection
  };
});