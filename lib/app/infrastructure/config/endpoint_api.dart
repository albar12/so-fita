class EndpointApi {
  // auth
  static const String login = "/auth-api/login";
  static const String forgotPassword = "/auth-api/forgot-password";
  static const String requestOtp = "/auth-api/request-otp";
  static const String verifyOtp = "/auth-api/verify-otp";
  static const String updatePassword = "/auth-api/update-password";
  static const String logout = "/auth-api/logout";
  static const String resetImei = "/auth-api/reset-imei";
  static const String refreshToken = "/auth-api/refresh-token";

  // home
  static const String dashboard = "/home-api/dashboard";

  // profile
  static const String dashboardProfile = "/profile-api/dashboard-profile";
  static const String sendLogsActivity = "/log-api/send-logs-activity";

  // job orders
  static const String checkVersion = "/job-order-api/check-version";
  static const String edcProvider = "/job-order-api/edc-provider";
  static const String edcType = "/job-order-api/edc-type";
  static const String edcCommunicationType = "/job-order-api/edc-communication-type";
  static const String statusJob = "/job-order-api/status-job";
  static const String statusJobCategory = "/job-order-api/status-job-category";
  static const String stickerEdc = "/job-order-api/sticker-edc";
  static const String updateMarcoll = "/job-order-api/update-marcoll";
  static const String updateEos = "/job-order-api/update-eos";
  static const String appVersion = "/job-order-api/app-version";
  static const String osPatch = "/job-order-api/os-patch";
  static const String cleaningEdc = "/job-order-api/cleaning-edc";
  static const String stickerBank = "/job-order-api/sticker-bank";
  static const String signalBar = "/job-order-api/signal-bar";
  static const String comLine = "/job-order-api/com-line";
  static const String priorityEdc = "/job-order-api/priority-edc";
  static const String edcEquipment = "/job-order-api/edc-equipments";
  static const String edcFeatureTestCases = "/job-order-api/edc-feature-testcases";
  static const String trainingMaterials = "/job-order-api/training-materials";
  static const String otherBankEdc = "/job-order-api/other-bank-edc";
  static const String edcFeatures = "/job-order-api/edc-features";
  static const String transactionTestCases = "/job-order-api/transaction-test-cases";
  static const String jobOrders = "/job-order-api/job-orders";
  static const String machineEquipment = "/job-order-api/machine-equipments";
  static const String itemStatus = "/job-order-api/item-status";
  static const String product = "/job-order-api/product";
  static const String jobType = "/job-order-api/job-type";
  static const String periferal = "/job-order-api/periferal";
  static const String returType = "/job-order-api/retur-type";
  static const String category = "/job-order-api/category";
  static const String edcCheckStandard = "/job-order-api/edc-check-standard";
  static const String merchantConditions = "/job-order-api/merchant-conditions";
  static const String merchantEnvirontment = "/job-order-api/merchant-environtments";
  static const String problemNonTechnical = "/job-order-api/problem-non-technical";
  static const String servicePoint = "/job-order-api/service-point";
  static const String vendor = "/job-order-api/vendors";
  static const String teknisi = "/job-order-api/teknisi";
  static const String sendJobOrder = "/job-order-api/send-job-order";
  static const String statusMesin = "/job-order-api/status-mesin";
  static const String repalceItem = "/job-order-api/replace-item";
  static const String standardPhysicalCheck = "/job-order-api/standard-physical-check";
  static const String transactionTestFitur = "/job-order-api/transaction-test-fitur";
  static const String otoritas = "/job-order-api/otoritas";
  static const String otoritasSp = "/job-order-api/otoritas-sp";
  static const String bank = "/job-order-api/bank";
  static const String categoryJob = "/job-order-api/kategori-job";
  static const String perangkatEdc = "/job-order-api/perangkat-edc";
  static const String videoCapture = "/job-order-api/video-capture";
  static const String envMobile = "/job-order-api/env-mobile";

  // attendance
  static const String historyAttendance = "/absensi-api/history-attendance";
  static const String clockIn = "/absensi-api/clock-in";
  static const String clockOut = "/absensi-api/clock-out";

  // notification
  static const String notification = "/notifikasi-api/notifikasi";
  static const String readNotif = "/notifikasi-api/read-notifikasi";

  // tracking teknisi
  static const String trackingTeknisi = "/tracking-api/tracking-teknisi";

  // inventory
  static const String stokData = "/stok-api/stok-data";
  static const String transferBarang = "/stok-api/transfer-barang-teknisi";
  static const String checkApproveRetur = "/stok-api/check-approve-retur";
  static const String checkApproveReturTarikan = "/stok-api/check-approve-retur-tarikan";
  static const String checkApproveTarikan = "/stok-api/check-approve-tarikan";
  static const String checkApproveTransfer = "/stok-api/check-approve-transfer";
  static const String sendRetur = "/stok-api/send-retur";
  static const String sendTarikan = "/stok-api/send-tarikan";
  static const String historyStok = "/stok-api/history-stok";
  static const String historyTarikan = "/stok-api/history-tarikan";
  static const String historyTarikanApprove = "/stok-api/history-tarikan-approve";
  static const String dataTerimaBarang = "/stok-api/data-terima-barang";
  static const String batchsSO = "/stok-api/batchs-so";
  static const String detailBatchSO = "/stok-api/detail-batch-so";
  static const String submitSo = "/stok-api/submit-so";
  static const String barangMasuk = "/stok-api/barang-masuk";
  static const String detailBarangMasuk = "/stok-api/detail-barang-masuk";
  static const String kelengkapanProduk = "/stok-api/kelengkapan-produk";
  static const String inputSnBarangmasuk = "/stok-api/input-sn-barangmasuk";
  static const String loadViewSnBarangMasuk = "/stok-api/load-view-sn-barang-masuk";
  static const String loadViewBarangMasuk = "/stok-api/load-view-barang-masuk";
  static const String batalSnBarangMasuk = "/stok-api/batal-sn-barang-masuk";
  static const String editQtyBarangMasuk = "/stok-api/edit-qty-barang-masuk";
  static const String transferSp = "/stok-api/transfer-sp";
  static const String detailTransferSp = "/stok-api/detail-transfer-sp";
  static const String loadViewSnTransferSp = "/stok-api/load-view-sn-transfer-sp";
  static const String loadViewTransferSp = "/stok-api/load-view-transfer-sp";
  static const String kelengkapanProdukTransfer = "/stok-api/kelengkapan-produk-transfer";
  static const String inputSnTransfersp = "/stok-api/input-sn-transfersp";
  static const String batalSnTransferSp = "/stok-api/batal-sn-transfer-sp";
  static const String editQtyTransferSp = "/stok-api/edit-qty-transfer-sp";
  static const String loadViewSnPenerimaan = "/stok-api/load-view-sn-penerimaan";
  static const String loadViewPenerimaan = "/stok-api/load-view-penerimaan";
  static const String kelengkapanProdukPenerimaan = "/stok-api/kelengkapan-produk-penerimaan";
  static const String inputSnPenerimaan = "/stok-api/input-sn-penerimaan";
  static const String batalSnPenerimaan = "/stok-api/batal-sn-penerimaan";
  static const String editQtyTerima = "/stok-api/edit-qty-terima";
  static const String barangKeluar = "/stok-api/barang-keluar";
  static const String detailBarangKeluar = "/stok-api/detail-barang-keluar";
  static const String loadViewSnBarangKeluar = "/stok-api/load-view-sn-barang-keluar";
  static const String kelengkapanProdukBarangKeluar = "/stok-api/kelengkapan-produk-barang-keluar";
  static const String inputSnBarangKeluar = "/stok-api/input-sn-barang-keluar";
  static const String batalSnBarangKeluar = "/stok-api/batal-sn-barang-keluar";
  static const String loadViewBarangKeluar = "/stok-api/load-view-barang-keluar";
  static const String editQtyBarangKeluar = "/stok-api/edit-qty-barang-keluar";
}
