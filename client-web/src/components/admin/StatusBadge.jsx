import React from "react";

const statusLabels = {
  ACTIVE: "Đang hoạt động",
  SUCCESS: "Thành công",
  CONFIRMED: "Đã xác nhận",
  COMPLETED: "Hoàn thành",
  SCHEDULED: "Đã lên lịch",
  PENDING: "Đang chờ",
  DEPARTED: "Đã khởi hành",
  CANCELLED: "Đã hủy",
  FAILED: "Thất bại",
  INACTIVE: "Không hoạt động",
  MAINTENANCE: "Đang bảo trì",
  REFUNDED: "Đã hoàn tiền",
};

const styles = {
  ACTIVE: "bg-emerald-50 text-emerald-700",
  SUCCESS: "bg-emerald-50 text-emerald-700",
  CONFIRMED: "bg-emerald-50 text-emerald-700",
  COMPLETED: "bg-emerald-50 text-emerald-700",
  SCHEDULED: "bg-blue-50 text-blue-700",
  PENDING: "bg-amber-50 text-amber-700",
  DEPARTED: "bg-violet-50 text-violet-700",
  CANCELLED: "bg-rose-50 text-rose-700",
  FAILED: "bg-rose-50 text-rose-700",
  INACTIVE: "bg-slate-100 text-slate-600",
  MAINTENANCE: "bg-orange-50 text-orange-700",
  REFUNDED: "bg-slate-100 text-slate-700",
};

export default function StatusBadge({ value }) {
  const status = String(value || "").toUpperCase();

  return (
    <span
      className={`inline-flex rounded-full px-2.5 py-1 text-xs font-bold ${
        styles[status] || "bg-slate-100 text-slate-600"
      }`}
    >
      {statusLabels[status] || status || "Không xác định"}
    </span>
  );
}
