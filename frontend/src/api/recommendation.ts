import { request } from './request'
import type { Dish } from './data'

export interface RecommendedDish {
  dish: Dish
  score: number
  reason: string
}

export interface RecommendationResult {
  id: number
  requestNo: string
  mealType: number
  budgetMax?: number | null
  source: number
  isFallback: number
  costMs: number
  aiSummary?: string | null
  items: RecommendedDish[]
}

export interface RecommendationFeedback {
  dishId: number
  feedbackType: 1 | 2 | 4
  reasonTag?: string
  comment?: string
}

export interface RecommendationBody {
  mealType?: number
  mealTypes?: number[]
  canteenId?: number
  restaurantId?: number
  limit?: number
  budgetMax?: number
  note?: string
}

export const createRecommendation = (body: RecommendationBody) =>
  request.post<never, RecommendationResult>('/recommendations', body)
export const sendRecommendationFeedback = (id: number, body: RecommendationFeedback) =>
  request.post(`/recommendations/${id}/feedback`, body)
export const getNextRecommendation = (id: number, dishId: number) =>
  request.post<never, RecommendationResult>(`/recommendations/${id}/next`, {
    dishId,
    feedbackType: 3,
    reasonTag: '换一组',
  })
