import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const user = await requireAuth(event);
    
    // Obtener datos del dashboard basado en el rol del usuario
    let dashboardData;
    
    if (user.role === 'mayordomo') {
      dashboardData = await getMayordomoDashboardData(user.id);
    } else {
      dashboardData = await getSecretariaDashboardData(user.id);
    }
    
    return {
      success: true,
      data: dashboardData
    };
  } catch (error) {
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al cargar el dashboard'
    });
  }
});

// Middleware de autenticación integrado en el mismo archivo
async function requireAuth(event: any) {
  const authHeader = getHeader(event, 'authorization');
  
  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    throw createError({
      statusCode: 401,
      statusMessage: 'Token de autenticación requerido'
    });
  }
  
  const token = authHeader.slice(7);
  
  try {
    // Simulación de verificación de token - en producción usarías JWT o similar
    const user = await verifyToken(token);
    return user;
  } catch (error) {
    throw createError({
      statusCode: 401,
      statusMessage: 'Token inválido o expirado'
    });
  }
}

// Función simulada de verificación de token
async function verifyToken(token: string) {
  // En una implementación real, aquí verificarías el JWT
  // Por ahora simulamos usuarios basados en el token
  const users: Record<string, any> = {
    'token_secretaria': { id: '1', role: 'secretaria', name: 'Secretaria Test' },
    'token_mayordomo': { id: '2', role: 'mayordomo', name: 'Mayordomo Test' }
  };
  
  const user = users[token];
  if (!user) {
    throw new Error('Usuario no encontrado');
  }
  
  return user;
}

// Función simulada de consulta a base de datos
async function executeQuery(query: string, params?: any[]) {
  // Simulación de consulta a base de datos
  console.log('Ejecutando query:', query, params);
  
  // Datos de ejemplo para el dashboard
  if (query.includes('metrics')) {
    return {
      totalDocuments: 45,
      pendingReview: 12,
      completedToday: 8,
      overdue: 3
    };
  }
  
  if (query.includes('urgent_documents')) {
    return [
      { id: 1, title: 'Informe Mensual', priority: 'high', dueDate: new Date(Date.now() + 24 * 60 * 60 * 1000) },
      { id: 2, title: 'Solicitud de Presupuesto', priority: 'medium', dueDate: new Date(Date.now() + 3 * 24 * 60 * 60 * 1000) }
    ];
  }
  
  if (query.includes('approval_queue')) {
    return [
      { id: 1, title: 'Documento para Revisión 1', status: 'pending', submittedBy: 'Usuario A' },
      { id: 2, title: 'Documento para Revisión 2', status: 'reviewed', submittedBy: 'Usuario B' }
    ];
  }
  
  if (query.includes('recent_activity')) {
    return [
      { id: 1, action: 'document_created', description: 'Nuevo documento creado', timestamp: new Date() },
      { id: 2, action: 'document_approved', description: 'Documento aprobado', timestamp: new Date(Date.now() - 2 * 60 * 60 * 1000) }
    ];
  }
  
  if (query.includes('management_metrics')) {
    return {
      teamPerformance: 85,
      efficiency: 92,
      pendingTasks: 5
    };
  }
  
  if (query.includes('reminders')) {
    return [
      { id: 1, title: 'Reunión de equipo', dueDate: new Date(Date.now() + 2 * 60 * 60 * 1000) },
      { id: 2, title: 'Revisar presupuesto', dueDate: new Date(Date.now() + 24 * 60 * 60 * 1000) }
    ];
  }
  
  return [];
}

// Funciones para datos de secretaria
async function getSecretariaDashboardData(userId: string) {
  const [metrics, urgentDocuments, recentActivity] = await Promise.all([
    getDashboardMetrics(userId),
    getUrgentDocuments(userId),
    getRecentActivity(userId)
  ]);
  
  return {
    metrics,
    urgentDocuments,
    recentActivity,
    userRole: 'secretaria' as const
  };
}

// Funciones para datos de mayordomo
async function getMayordomoDashboardData(userId: string) {
  const [metrics, urgentDocuments, approvalQueue, recentActivity, managementMetrics, reminders] = await Promise.all([
    getDashboardMetrics(userId),
    getUrgentDocuments(userId),
    getApprovalQueue(userId),
    getRecentActivity(userId),
    getManagementMetrics(userId),
    getReminders(userId)
  ]);
  
  return {
    metrics: {
      ...metrics,
      approvalPending: approvalQueue.length,
      reviewedToday: approvalQueue.filter((item: any) => item.status === 'reviewed').length,
      urgent48h: urgentDocuments.filter((doc: any) => 
        doc.priority === 'high' && isDueInDays(doc.dueDate, 2)
      ).length
    },
    urgentDocuments,
    approvalQueue,
    recentActivity,
    managementMetrics,
    reminders,
    userRole: 'mayordomo' as const
  };
}

// Funciones auxiliares para obtener datos
async function getDashboardMetrics(userId: string) {
  const result = await executeQuery(`
    SELECT 
      COUNT(*) as totalDocuments,
      SUM(CASE WHEN status = 'pending' THEN 1 ELSE 0 END) as pendingReview,
      SUM(CASE WHEN DATE(created_at) = CURDATE() THEN 1 ELSE 0 END) as completedToday,
      SUM(CASE WHEN due_date < NOW() AND status != 'completed' THEN 1 ELSE 0 END) as overdue
    FROM documents 
    WHERE user_id = ? OR ? IN (SELECT user_id FROM user_permissions WHERE permission = 'view_all')
  `, [userId, userId]);
  
  return result;
}

async function getUrgentDocuments(userId: string) {
  const result = await executeQuery(`
    SELECT id, title, priority, due_date as dueDate
    FROM documents 
    WHERE (user_id = ? OR ? IN (SELECT user_id FROM user_permissions WHERE permission = 'view_all'))
    AND priority IN ('high', 'medium')
    AND status != 'completed'
    ORDER BY priority DESC, due_date ASC
    LIMIT 10
  `, [userId, userId]);
  
  return result;
}

async function getApprovalQueue(userId: string) {
  const result = await executeQuery(`
    SELECT id, title, status, submitted_by as submittedBy, created_at as createdAt
    FROM approval_queue 
    WHERE approver_id = ?
    AND status = 'pending'
    ORDER BY created_at ASC
    LIMIT 10
  `, [userId]);
  
  return result;
}

async function getRecentActivity(userId: string) {
  const result = await executeQuery(`
    SELECT id, action, description, timestamp
    FROM activity_log 
    WHERE user_id = ? OR ? IN (SELECT user_id FROM user_permissions WHERE permission = 'view_all_activity')
    ORDER BY timestamp DESC
    LIMIT 15
  `, [userId, userId]);
  
  return result;
}

async function getManagementMetrics(userId: string) {
  const result = await executeQuery(`
    SELECT 
      AVG(performance_score) as teamPerformance,
      efficiency_rating as efficiency,
      COUNT(*) as pendingTasks
    FROM management_metrics 
    WHERE manager_id = ?
    GROUP BY manager_id
  `, [userId]);
  
  return result;
}

async function getReminders(userId: string) {
  const result = await executeQuery(`
    SELECT id, title, due_date as dueDate, priority
    FROM reminders 
    WHERE user_id = ?
    AND completed = false
    AND due_date <= DATE_ADD(NOW(), INTERVAL 7 DAY)
    ORDER BY due_date ASC
    LIMIT 10
  `, [userId]);
  
  return result;
}

// Función auxiliar para verificar fechas
function isDueInDays(dueDate: Date, days: number): boolean {
  const now = new Date();
  const targetDate = new Date(now.getTime() + days * 24 * 60 * 60 * 1000);
  return dueDate <= targetDate && dueDate >= now;
}