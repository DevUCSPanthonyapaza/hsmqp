import { ref } from 'vue'

export function useHermanosApi() {
  const loading = ref(false)
  const error = ref<string | null>(null)

  const search = async (opts: { q?: string, estado?: string, page?: number, limit?: number } = {}) => {
    loading.value = true
    error.value = null
    try {
      const params = new URLSearchParams()
      if (opts.q) params.append('q', opts.q)
      if (opts.estado) params.append('estado', opts.estado)
      if (opts.page) params.append('page', String(opts.page))
      if (opts.limit) params.append('limit', String(opts.limit))

      const res = await fetch(`/api/hermanos/search?${params.toString()}`)
      const json = await res.json()
      if (!json.success) throw new Error(json.message || 'Error')
      return json
    } catch (err: any) {
      error.value = err?.message || String(err)
      return { success: false, message: error.value, data: [], total: 0 }
    } finally {
      loading.value = false
    }
  }

  const getById = async (id: string) => {
    loading.value = true
    error.value = null
    try {
      const res = await fetch(`/api/hermanos/${id}`)
      const json = await res.json()
      if (!json.success) throw new Error(json.message || 'Error')
      return json
    } catch (err: any) {
      error.value = err?.message || String(err)
      return { success: false, message: error.value }
    } finally {
      loading.value = false
    }
  }

  const getStats = async () => {
    loading.value = true
    error.value = null
    try {
      const res = await fetch('/api/hermanos/stats')
      const json = await res.json()
      if (!json.success) throw new Error(json.message || 'Error')
      return json
    } catch (err: any) {
      error.value = err?.message || String(err)
      return { success: false, message: error.value, data: {} }
    } finally {
      loading.value = false
    }
  }

  return { loading, error, search, getById, getStats }
}
