import { ref, computed, watch, nextTick } from 'vue'

interface CacheItem<T> {
  data: T
  timestamp: number
  ttl: number
}

interface ConfiguracionCache {
  ttl: number // Time to live en milisegundos
  maxSize: number // Máximo número de elementos en cache
}

export const useOptimizacion = () => {
  const cache = ref<Map<string, CacheItem<any>>>(new Map())
  const loading = ref<Set<string>>(new Set())
  const configuracionCache = ref<ConfiguracionCache>({
    ttl: 5 * 60 * 1000, // 5 minutos por defecto
    maxSize: 100
  })

  // Debounce function
  const debounce = <T extends (...args: any[]) => any>(
    func: T,
    delay: number
  ): ((...args: Parameters<T>) => void) => {
    let timeoutId: NodeJS.Timeout
    
    return (...args: Parameters<T>) => {
      clearTimeout(timeoutId)
      timeoutId = setTimeout(() => func(...args), delay)
    }
  }

  // Throttle function
  const throttle = <T extends (...args: any[]) => any>(
    func: T,
    delay: number
  ): ((...args: Parameters<T>) => void) => {
    let lastCall = 0
    
    return (...args: Parameters<T>) => {
      const now = Date.now()
      if (now - lastCall >= delay) {
        lastCall = now
        func(...args)
      }
    }
  }

  // Función para generar clave de cache
  const generarClaveCache = (endpoint: string, params?: any): string => {
    const paramsStr = params ? JSON.stringify(params) : ''
    return `${endpoint}:${paramsStr}`
  }

  // Verificar si un elemento del cache es válido
  const esCacheValido = (item: CacheItem<any>): boolean => {
    return Date.now() - item.timestamp < item.ttl
  }

  // Limpiar cache expirado
  const limpiarCacheExpirado = () => {
    const ahora = Date.now()
    for (const [clave, item] of cache.value.entries()) {
      if (ahora - item.timestamp >= item.ttl) {
        cache.value.delete(clave)
      }
    }
  }

  // Limpiar cache por tamaño
  const limpiarCachePorTamaño = () => {
    if (cache.value.size > configuracionCache.value.maxSize) {
      // Eliminar los elementos más antiguos
      const entradas = Array.from(cache.value.entries())
      entradas.sort((a, b) => a[1].timestamp - b[1].timestamp)
      
      const aEliminar = entradas.slice(0, cache.value.size - configuracionCache.value.maxSize)
      aEliminar.forEach(([clave]) => cache.value.delete(clave))
    }
  }

  // Obtener datos del cache
  const obtenerDelCache = <T>(clave: string): T | null => {
    const item = cache.value.get(clave)
    if (item && esCacheValido(item)) {
      return item.data
    }
    
    // Si existe pero está expirado, eliminarlo
    if (item) {
      cache.value.delete(clave)
    }
    
    return null
  }

  // Guardar en cache
  const guardarEnCache = <T>(clave: string, data: T, ttl?: number) => {
    const item: CacheItem<T> = {
      data,
      timestamp: Date.now(),
      ttl: ttl || configuracionCache.value.ttl
    }
    
    cache.value.set(clave, item)
    
    // Limpiar cache si es necesario
    limpiarCachePorTamaño()
  }

  // Fetch con cache (versión simplificada)
  const fetchConCache = async <T>(
    endpoint: string,
    options?: RequestInit,
    ttl?: number
  ): Promise<T> => {
    const clave = generarClaveCache(endpoint, options)
    
    // Verificar si ya está cargando
    if (loading.value.has(clave)) {
      // Esperar a que termine la carga actual
      while (loading.value.has(clave)) {
        await new Promise(resolve => setTimeout(resolve, 50))
      }
      
      // Intentar obtener del cache después de la carga
      const cached = obtenerDelCache<T>(clave)
      if (cached) {
        return cached
      }
    }
    
    // Verificar cache
    const cached = obtenerDelCache<T>(clave)
    if (cached) {
      return cached
    }
    
    // Marcar como cargando
    loading.value.add(clave)
    
    try {
      const response = await fetch(endpoint, options).then(res => res.json()) as T
      
      // Guardar en cache
      guardarEnCache(clave, response, ttl)
      
      return response
    } finally {
      loading.value.delete(clave)
    }
  }

  // Invalidar cache por patrón
  const invalidarCache = (patron?: string) => {
    if (!patron) {
      cache.value.clear()
      return
    }
    
    const regex = new RegExp(patron)
    for (const clave of cache.value.keys()) {
      if (regex.test(clave)) {
        cache.value.delete(clave)
      }
    }
  }

  // Lazy loading para listas grandes
  const useLazyList = <T>(items: T[], pageSize: number = 20) => {
    const currentPage = ref(1)
    const isLoading = ref(false)
    
    const visibleItems = computed(() => {
      return items.slice(0, currentPage.value * pageSize)
    })
    
    const hasMore = computed(() => {
      return visibleItems.value.length < items.length
    })
    
    const loadMore = async () => {
      if (isLoading.value || !hasMore.value) return
      
      isLoading.value = true
      
      // Simular delay para mejor UX
      await new Promise(resolve => setTimeout(resolve, 100))
      
      currentPage.value++
      isLoading.value = false
    }
    
    const reset = () => {
      currentPage.value = 1
    }
    
    return {
      visibleItems,
      hasMore,
      isLoading: readonly(isLoading),
      loadMore,
      reset
    }
  }

  // Intersection Observer para lazy loading
  const useIntersectionObserver = (
    callback: () => void,
    options: IntersectionObserverInit = {}
  ) => {
    const target = ref<HTMLElement | null>(null)
    const isIntersecting = ref(false)
    
    const observer = new IntersectionObserver(
      (entries) => {
        const entry = entries[0]
        if (entry) {
          isIntersecting.value = entry.isIntersecting
          if (entry.isIntersecting) {
            callback()
          }
        }
      },
      {
        threshold: 0.1,
        ...options
      }
    )
    
    watch(target, (newTarget, oldTarget) => {
      if (oldTarget) {
        observer.unobserve(oldTarget)
      }
      if (newTarget) {
        observer.observe(newTarget)
      }
    })
    
    const cleanup = () => {
      if (target.value) {
        observer.unobserve(target.value)
      }
      observer.disconnect()
    }
    
    return {
      target,
      isIntersecting: readonly(isIntersecting),
      cleanup
    }
  }

  // Optimización de búsqueda con debounce
  const useBusquedaOptimizada = <T>(
    buscarFn: (termino: string) => Promise<T[]>,
    delay: number = 300
  ) => {
    const termino = ref('')
    const resultados = ref<T[]>([])
    const cargando = ref(false)
    const error = ref<string | null>(null)
    
    const buscarDebounced = debounce(async (term: string) => {
      if (!term.trim()) {
        resultados.value = []
        return
      }
      
      cargando.value = true
      error.value = null
      
      try {
        const datos = await buscarFn(term)
        resultados.value = datos
      } catch (err) {
        error.value = err instanceof Error ? err.message : 'Error en la búsqueda'
        resultados.value = []
      } finally {
        cargando.value = false
      }
    }, delay)
    
    watch(termino, (nuevoTermino) => {
      buscarDebounced(nuevoTermino)
    })
    
    const limpiar = () => {
      termino.value = ''
      resultados.value = []
      error.value = null
    }
    
    return {
      termino,
      resultados: readonly(resultados),
      cargando: readonly(cargando),
      error: readonly(error),
      limpiar
    }
  }

  // Memoización de funciones costosas
  const memoize = <T extends (...args: any[]) => any>(
    fn: T,
    getKey?: (...args: Parameters<T>) => string
  ): T => {
    const memoCache = new Map<string, ReturnType<T>>()
    
    return ((...args: Parameters<T>): ReturnType<T> => {
      const key = getKey ? getKey(...args) : JSON.stringify(args)
      
      if (memoCache.has(key)) {
        return memoCache.get(key)!
      }
      
      const result = fn(...args)
      memoCache.set(key, result)
      
      return result
    }) as T
  }

  // Batch de operaciones
  const useBatch = <T, R>(
    processFn: (items: T[]) => Promise<R[]>,
    batchSize: number = 10,
    delay: number = 100
  ) => {
    const queue = ref<T[]>([])
    const processing = ref(false)
    const results = ref<R[]>([])
    
    const addToQueue = (item: T) => {
      ;(queue.value as T[]).push(item)
      processQueue()
    }
    
    const addMultipleToQueue = (items: T[]) => {
      ;(queue.value as T[]).push(...items)
      processQueue()
    }
    
    const processQueue = debounce(async () => {
      if (processing.value || queue.value.length === 0) return
      
      processing.value = true
      
      try {
        while (queue.value.length > 0) {
          const batch = (queue.value as T[]).splice(0, batchSize)
          const batchResults = await processFn(batch)
          ;(results.value as R[]).push(...batchResults)
          
          // Pequeño delay entre batches
          if (queue.value.length > 0) {
            await new Promise(resolve => setTimeout(resolve, delay))
          }
        }
      } finally {
        processing.value = false
      }
    }, delay)
    
    const clear = () => {
      queue.value = []
      results.value = []
    }
    
    return {
      queue: readonly(queue),
      results: readonly(results),
      processing: readonly(processing),
      addToQueue,
      addMultipleToQueue,
      clear
    }
  }

  // Limpieza automática del cache
  const iniciarLimpiezaAutomatica = (intervalo: number = 5 * 60 * 1000) => {
    const intervalId = setInterval(() => {
      limpiarCacheExpirado()
    }, intervalo)
    
    return () => clearInterval(intervalId)
  }

  // Estadísticas del cache
  const estadisticasCache = computed(() => {
    const total = cache.value.size
    let validos = 0
    let expirados = 0
    
    for (const item of cache.value.values()) {
      if (esCacheValido(item)) {
        validos++
      } else {
        expirados++
      }
    }
    
    return {
      total,
      validos,
      expirados,
      porcentajeUso: total > 0 ? (validos / total) * 100 : 0
    }
  })

  return {
    // Configuración
    configuracionCache,
    
    // Estadísticas
    estadisticasCache,
    
    // Utilidades básicas
    debounce,
    throttle,
    memoize,
    
    // Cache
    fetchConCache,
    obtenerDelCache,
    guardarEnCache,
    invalidarCache,
    limpiarCacheExpirado,
    
    // Lazy loading
    useLazyList,
    useIntersectionObserver,
    
    // Búsqueda optimizada
    useBusquedaOptimizada,
    
    // Batch processing
    useBatch,
    
    // Limpieza automática
    iniciarLimpiezaAutomatica
  }
}