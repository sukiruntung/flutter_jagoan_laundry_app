dari halaman checkout, ketika klik button lanjut, maka akan simpan data ke api. dengan api:
POS {{base_url}}/outlets/{{outlet_id}}/orders
request:
{
  "customer_name": "Budi",
  "customer_phone": "08123456789",
  "items": [
    {
      "service_id": 1,
      "service_variant_id": 1,
      "perfume_id": 1,
      "qty": 5
    }
  ],
  "customer_id":1,
  "discount_id": null,
  "note": "Cuci cepat"
}
response:
{
    "success": true,
    "message": "Pesanan berhasil dibuat",
    "data": {
        "id": 1,
        "outlet_id": 1,
        "customer_id": 1,
        "invoice_no": "JL-2509220001",
        "status": "ANTRIAN",
        "payment_status": "UNPAID",
        "payment_method_id": null,
        "perfume_id": null,
        "discount_id": null,
        "discount_value_snapshot": "0.00",
        "subtotal": "30000.00",
        "total": "30000.00",
        "notes": null,
        "checkin_at": "2025-09-22T14:33:35.000000Z",
        "eta_at": "2025-09-25T14:33:35.000000Z",
        "finished_at": null,
        "canceled_at": null,
        "collected_at": null,
        "items": [
            {
                "id": 1,
                "service_variant_id": 1,
                "name": null,
                "unit": null,
                "qty": "5.00",
                "price_per_unit_snapshot": "6000.00",
                "line_total": "30000.00",
                "note": null
            }
        ]
    },
    "errors": null,
    "meta": null
}

implementasikan dilayer data dan gunakan bloc untuk komunikasi dari ui ke data, setelah berhasil menyimpan data, maka akan diarahkan ke halaman OrderDetailPage dengan membawa data order yang baru saja di buat. jangan lupa daftarkan bloc nya di main.dart
sesuaikan data yang di bawa ke OrderDetailPage supaya bisa melengkapi halaman order detail. bisa gunakan data dari checkout state atau response json untuk melengkapi halaman order detail.