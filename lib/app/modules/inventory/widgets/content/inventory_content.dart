import 'package:flutter/material.dart';
import '/path.dart';

class InventoryContent extends StatelessWidget {
  const InventoryContent({
    super.key,
    required this.state,
    required this.cubit,
    required this.lastSync,
  });
  final InventoryState state;
  final InventoryCubit cubit;
  final String lastSync;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              children: [
                SizedBox(height: 10),
                InventoryMenuComponent(
                  size: size,
                  title: "Barang Masuk",
                  description:
                      "Menu ini untuk melakukan proses input serial number atau qty dari barang masuk",
                  icon: Image.asset("assets/images/img_recieve_inventory.png"),
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => InventoryBarangMasukScreen()),
                      (route) => false,
                    );
                  },
                ),
                SizedBox(height: 10),
                InventoryMenuComponent(
                  size: size,
                  title: "Transfer SP",
                  description:
                      "Menu ini untuk melakukan proses input serial number atau qty dari transfer sp",
                  icon: Image.asset("assets/images/img_transfer_inventory.png"),
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => InventoryTransferSpScreen()),
                      (route) => false,
                    );
                  },
                ),
                SizedBox(height: 10),
                InventoryMenuComponent(
                  size: size,
                  title: "Barang Keluar",
                  description:
                      "Menu ini untuk melakukan proses input serial number atau qty dari barang keluar",
                  icon: Image.asset("assets/images/img_pull_out_inventory.png"),
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => InventoryBarangKeluarScreen()),
                      (route) => false,
                    );
                  },
                ),
                SizedBox(height: 10),
                InventoryMenuComponent(
                  size: size,
                  title: "Stok Opname",
                  description: "Menu ini untuk melakukan stok opname inventory",
                  icon: Image.asset("assets/images/img_stok_opname.png"),
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => InventorySoScreen()),
                      (route) => false,
                    );
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
