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

  const create = async (hermanoData: any, documentos: File[]) => {
    loading.value = true
    error.value = null
    try {
      const formData = new FormData()
      formData.append('hermano_data', JSON.stringify(hermanoData))

      for (const doc of documentos) {
        formData.append(`documento_${doc.name.split('.')[0]}`, doc)
      }

      const res = await fetch('/api/hermanos', {
        method: 'POST',
        body: formData,
      })
      const json = await res.json()
      if (!json.success) throw new Error(json.message || 'Error al crear hermano')
      return json
    } catch (err: any) {
      error.value = err?.message || String(err)
      return { success: false, message: error.value }
    } finally {
      loading.value = false
    }
  }

  const update = async (id: string, hermanoData: any) => {
    loading.value = true
    error.value = null
    try {
      const res = await fetch(`/api/hermanos/${id}`, {
        method: 'PUT',
        headers: {
          'Content-Type': 'application/json'
        },
        body: JSON.stringify(hermanoData)
      })
      const json = await res.json()
      if (!json.success) throw new Error(json.message || 'Error al actualizar hermano')
      return json
    } catch (err: any) {
      error.value = err?.message || String(err)
      return { success: false, message: error.value }
    } finally {
      loading.value = false
    }
  }

  return { loading, error, search, getById, getStats, create, update }
}
