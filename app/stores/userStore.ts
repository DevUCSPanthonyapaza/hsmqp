import { defineStore } from 'pinia';

export const useUserStore = defineStore('user', () => {
  const currentUser = ref({
    id: '',
    name: '',
    email: '',
    role: '',
    avatar: ''
  });

  const setUser = (user: any) => {
    currentUser.value = user;
  };

  return {
    currentUser,
    setUser
  };
});