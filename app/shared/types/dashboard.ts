export interface DashboardMetrics {
  pending: number;
  inProgress: number;
  completed: number;
  urgent: number;
}

export interface UrgentDocument {
  id: string;
  title: string;
  flow: string;
  documentNumber: string;
  dueDate: string;
  priority: 'high' | 'medium' | 'low';
  actions: string[];
  createdDate: string;
}

export interface ApprovalItem {
  id: string;
  title: string;
  flow: string;
  documentNumber: string;
  amount?: number;
  status: 'pending' | 'reviewed' | 'signed';
  requiredAction: 'approve' | 'sign' | 'review' | 'delegate';
  details?: string;
  date?: string;
}

export interface ActivityFlow {
  flow: string;
  icon: string;
  today: number;
  week: number;
  status: 'active' | 'attention' | 'normal';
}

export interface ManagementMetric {
  metric: string;
  current: string | number;
  trend: 'up' | 'down' | 'same';
  change: string | number;
}

export interface Reminder {
  type: 'meeting' | 'deadline' | 'event';
  title: string;
  date: string;
}

export interface DashboardData {
  metrics: DashboardMetrics;
  urgentDocuments: UrgentDocument[];
  approvalQueue: ApprovalItem[];
  recentActivity: ActivityFlow[];
  managementMetrics: ManagementMetric[];
  reminders: Reminder[];
  userRole: 'secretaria' | 'mayordomo';
}

export interface UserRole {
  id: string;
  name: 'secretaria' | 'mayordomo' | 'admin';
  permissions: string[];
}