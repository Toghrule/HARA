import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { api } from "../../lib/api";

export interface PromotionPackage {
  id: string;
  days: number;
  price: number;
  isActive: boolean;
  sortOrder: number;
}

export interface PackageBody {
  days: number;
  price: number;
  isActive: boolean;
  sortOrder: number;
}

export interface AdminPayment {
  id: string;
  restaurantId: string;
  restaurantName: string;
  days: number;
  amount: number;
  status: "pending" | "paid" | "failed";
  providerTransactionId: string | null;
  note: string | null;
  createdAt: string;
  completedAt: string | null;
}

const PACKAGES = ["admin-promotion-packages"];
const PAYMENTS = ["admin-payments"];

export function usePackages() {
  return useQuery({ queryKey: PACKAGES, queryFn: () => api.get<PromotionPackage[]>("/api/admin/promotion-packages") });
}

export function usePayments() {
  return useQuery({
    queryKey: PAYMENTS,
    queryFn: () => api.get<AdminPayment[]>("/api/admin/payments"),
    refetchInterval: 30_000,
  });
}

export function useSavePackage() {
  const queryClient = useQueryClient();
  return useMutation({
    mutationFn: ({ id, body }: { id?: string; body: PackageBody }) =>
      id ? api.put<PromotionPackage>(`/api/admin/promotion-packages/${id}`, body) : api.post<PromotionPackage>("/api/admin/promotion-packages", body),
    onSuccess: () => queryClient.invalidateQueries({ queryKey: PACKAGES }),
  });
}

export function useDeletePackage() {
  const queryClient = useQueryClient();
  return useMutation({
    mutationFn: (id: string) => api.delete(`/api/admin/promotion-packages/${id}`),
    onSuccess: () => queryClient.invalidateQueries({ queryKey: PACKAGES }),
  });
}
