export interface InventoryGood {
  id: string
  name: string
  code: string
  category: string
  quantity: number
  unit: string
  location: string
  minStock: number
  status: 'AVAILABLE' | 'UNAVAILABLE'
}

export type MovementType = 'IN' | 'OUT' | 'TRANSFER'
export type MovementStatus = 'PENDING' | 'APPROVED' | 'REJECTED'

export interface InventoryMovement {
  id: string
  type: MovementType
  good: InventoryGood
  quantity: number
  date: Date
  performedBy: string
  approvedBy?: string
  status: MovementStatus
  origin?: string
  destination?: string
  fromLocation?: string
  toLocation?: string
  reason?: string
  observations?: string
}

export interface MovementFormData {
  goodId: string
  quantity: number
  origin?: string
  destination?: string
  fromLocation?: string
  toLocation?: string
  reason?: string
  observations?: string
}