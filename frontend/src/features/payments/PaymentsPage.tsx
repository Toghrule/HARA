import { useState } from "react";
import { Plus, Save, Trash2 } from "lucide-react";
import { PageHeader } from "../../components/ui/PageHeader";
import { Button } from "../../components/ui/Button";
import { Input } from "../../components/ui/Input";
import { Checkbox } from "../../components/ui/Checkbox";
import { Badge } from "../../components/ui/Badge";
import { Spinner } from "../../components/ui/Spinner";
import { EmptyState } from "../../components/ui/EmptyState";
import { ConfirmDialog } from "../../components/ui/ConfirmDialog";
import { useToast } from "../../components/ui/Toast";
import { ApiError } from "../../lib/api";
import {
  useDeletePackage,
  usePackages,
  usePayments,
  useSavePackage,
  type AdminPayment,
  type PromotionPackage,
} from "./api";

const statusBadge: Record<AdminPayment["status"], { label: string; variant: "success" | "warning" | "danger" }> = {
  paid: { label: "Paid", variant: "success" },
  pending: { label: "Waiting", variant: "warning" },
  failed: { label: "Failed", variant: "danger" },
};

interface Draft {
  id?: string;
  days: string;
  price: string;
  isActive: boolean;
  sortOrder: string;
}

const emptyDraft: Draft = { days: "7", price: "", isActive: true, sortOrder: "0" };

function toDraft(p: PromotionPackage): Draft {
  return { id: p.id, days: String(p.days), price: String(p.price), isActive: p.isActive, sortOrder: String(p.sortOrder) };
}

function PackageRow({ draft, onChange, onSave, onDelete, saving }: {
  draft: Draft;
  onChange: (d: Draft) => void;
  onSave: () => void;
  onDelete?: () => void;
  saving: boolean;
}) {
  return (
    <tr>
      <td className="px-4 py-3">
        <Input type="number" min={1} max={365} value={draft.days} onChange={(e) => onChange({ ...draft, days: e.target.value })} className="w-24" aria-label="Days" />
      </td>
      <td className="px-4 py-3">
        <Input type="number" min={0.01} step={0.01} value={draft.price} onChange={(e) => onChange({ ...draft, price: e.target.value })} className="w-28" aria-label="Price in AZN" />
      </td>
      <td className="px-4 py-3">
        <Input type="number" value={draft.sortOrder} onChange={(e) => onChange({ ...draft, sortOrder: e.target.value })} className="w-20" aria-label="Order" />
      </td>
      <td className="px-4 py-3">
        <Checkbox label="Offered" id={`active-${draft.id ?? "new"}`} checked={draft.isActive} onChange={(e) => onChange({ ...draft, isActive: e.target.checked })} />
      </td>
      <td className="px-4 py-3 text-right">
        <div className="flex justify-end gap-2">
          <Button type="button" size="sm" onClick={onSave} disabled={saving}>
            {draft.id ? <Save className="mr-1 h-4 w-4" /> : <Plus className="mr-1 h-4 w-4" />}
            {draft.id ? "Save" : "Add"}
          </Button>
          {onDelete && (
            <Button type="button" variant="ghost" size="sm" title="Delete this package" onClick={onDelete}>
              <Trash2 className="h-4 w-4 text-red-600" />
            </Button>
          )}
        </div>
      </td>
    </tr>
  );
}

export function PaymentsPage() {
  const packages = usePackages();
  const payments = usePayments();
  const save = useSavePackage();
  const remove = useDeletePackage();
  const { push } = useToast();

  const [drafts, setDrafts] = useState<Record<string, Draft>>({});
  const [fresh, setFresh] = useState<Draft>(emptyDraft);
  const [pendingDelete, setPendingDelete] = useState<PromotionPackage | null>(null);

  const submit = async (draft: Draft, reset?: () => void) => {
    const days = Number(draft.days);
    const price = Number(draft.price);
    if (!Number.isInteger(days) || days < 1 || days > 365) return push("Days must be a whole number from 1 to 365", "error");
    if (!(price >= 0.01) || Math.abs(Math.round(price * 100) - price * 100) > 1e-6) {
      return push("Price must be at least 0.01 with at most two decimals", "error");
    }
    try {
      await save.mutateAsync({ id: draft.id, body: { days, price, isActive: draft.isActive, sortOrder: Number(draft.sortOrder) || 0 } });
      push("Saved");
      reset?.();
    } catch (err) {
      push(err instanceof ApiError ? err.message : "Failed to save", "error");
    }
  };

  const confirmDelete = async () => {
    if (!pendingDelete) return;
    try {
      await remove.mutateAsync(pendingDelete.id);
      push("Package deleted");
    } catch (err) {
      push(err instanceof ApiError ? err.message : "Failed to delete", "error");
    } finally {
      setPendingDelete(null);
    }
  };

  const rows = packages.data ?? [];
  const history = payments.data ?? [];

  return (
    <div className="space-y-8">
      <PageHeader
        title="Payments"
        description="Restaurants pay here to be among the picks at the top of the app. Owners pay by card on the payment provider's own page (HARA never sees the card); when the provider confirms, the days are added to the restaurant's turn by themselves. Prices are in AZN."
      />

      <section className="space-y-3">
        <h2 className="text-base font-semibold text-slate-900">Packages</h2>
        <p className="text-sm text-slate-500">
          What owners can buy. Changing a price does not change payments already made. Untick "Offered" to hide a package without deleting it.
        </p>
        {packages.isLoading ? (
          <Spinner />
        ) : (
          <div className="overflow-hidden rounded-lg border border-slate-200 bg-white">
            <table className="w-full text-left text-sm">
              <thead className="bg-slate-50 text-xs uppercase text-slate-500">
                <tr>
                  <th className="px-4 py-3">Days</th>
                  <th className="px-4 py-3">Price (AZN)</th>
                  <th className="px-4 py-3">Order</th>
                  <th className="px-4 py-3">Shown to owners</th>
                  <th className="px-4 py-3" />
                </tr>
              </thead>
              <tbody className="divide-y divide-slate-100">
                {rows.map((p) => (
                  <PackageRow
                    key={p.id}
                    draft={drafts[p.id] ?? toDraft(p)}
                    onChange={(d) => setDrafts((prev) => ({ ...prev, [p.id]: d }))}
                    onSave={() => submit(drafts[p.id] ?? toDraft(p), () => setDrafts((prev) => { const { [p.id]: _gone, ...rest } = prev; return rest; }))}
                    onDelete={() => setPendingDelete(p)}
                    saving={save.isPending}
                  />
                ))}
                <PackageRow draft={fresh} onChange={setFresh} onSave={() => submit(fresh, () => setFresh(emptyDraft))} saving={save.isPending} />
              </tbody>
            </table>
          </div>
        )}
      </section>

      <section className="space-y-3">
        <h2 className="text-base font-semibold text-slate-900">Payments</h2>
        {payments.isLoading ? (
          <Spinner />
        ) : !history.length ? (
          <EmptyState message="No payments yet." />
        ) : (
          <div className="overflow-hidden rounded-lg border border-slate-200 bg-white">
            <table className="w-full text-left text-sm">
              <thead className="bg-slate-50 text-xs uppercase text-slate-500">
                <tr>
                  <th className="px-4 py-3">When</th>
                  <th className="px-4 py-3">Restaurant</th>
                  <th className="px-4 py-3">Days</th>
                  <th className="px-4 py-3">Amount</th>
                  <th className="px-4 py-3">Status</th>
                  <th className="px-4 py-3">Note</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-slate-100">
                {history.map((p) => (
                  <tr key={p.id}>
                    <td className="whitespace-nowrap px-4 py-3 text-slate-500">{new Date(p.createdAt).toLocaleString()}</td>
                    <td className="px-4 py-3 font-medium text-slate-900">{p.restaurantName}</td>
                    <td className="px-4 py-3">{p.days}</td>
                    <td className="px-4 py-3">{p.amount.toFixed(2)} ₼</td>
                    <td className="px-4 py-3">
                      <Badge variant={statusBadge[p.status].variant}>{statusBadge[p.status].label}</Badge>
                    </td>
                    <td className="max-w-xs px-4 py-3 text-xs text-slate-500">
                      {p.note ?? ""}
                      {p.providerTransactionId && <div>Provider no.: {p.providerTransactionId}</div>}
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}
      </section>

      <ConfirmDialog
        open={pendingDelete !== null}
        title="Delete package"
        message={`Delete the ${pendingDelete?.days}-day package? Payments already made stay in the list.`}
        confirmLabel="Delete"
        isLoading={remove.isPending}
        onCancel={() => setPendingDelete(null)}
        onConfirm={confirmDelete}
      />
    </div>
  );
}
