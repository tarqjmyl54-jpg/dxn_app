
import 'package:flutter/material.dart';

class DashboardView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0A0A),
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(child: _buildBalanceSection()),
          SliverPadding(
            padding: EdgeInsets.all(16),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, mainAxisSpacing: 16, crossAxisSpacing: 16, childAspectRatio: 1.1
              ),
              delegate: SliverChildListDelegate([
                _statCard("نقاط المجموعة", "85,400", Icons.account_tree, Color(0xFFD4AF37)),
                _statCard("الأعضاء النشطين", "1,240", Icons.people, Colors.blueAccent),
                _statCard("مبيعات الشهر", "\$42,000", Icons.shopping_cart, Colors.greenAccent),
                _statCard("العمولة المتوقعة", "\$3,150", Icons.payments, Color(0xFF9B111E)),
              ]),
            ),
          ),
          _buildRecentTransactionsHeader(),
          _buildTransactionsList(),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() => SliverAppBar(
    expandedHeight: 180, pinned: true,
    flexibleSpace: FlexibleSpaceBar(
      title: Text("DXN GLOBAL SYSTEM", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      background: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF9B111E), Color(0xFF2A0000)])
        ),
      ),
    ),
  );

  Widget _buildBalanceSection() => Container(
    margin: EdgeInsets.all(16), padding: EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(24),
      border: Border.all(color: Colors.white10)
    ),
    child: Column(
      children: [
        Text("إجمالي المحفظة الرقمية", style: TextStyle(color: Colors.white60)),
        SizedBox(height: 8),
        Text("\$ 145,200.50", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
      ],
    ),
  );

  Widget _statCard(String t, String v, IconData i, Color c) => Container(
    decoration: BoxDecoration(color: Color(0xFF151515), borderRadius: BorderRadius.circular(20)),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(i, color: c, size: 32),
        SizedBox(height: 8),
        Text(t, style: TextStyle(color: Colors.white54, fontSize: 12)),
        Text(v, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
      ],
    ),
  );

  Widget _buildRecentTransactionsHeader() => SliverToBoxAdapter(
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Text("آخر العمليات", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    ),
  );

  Widget _buildTransactionsList() => SliverList(
    delegate: SliverChildBuilderDelegate(
      (context, index) => ListTile(
        leading: CircleAvatar(backgroundColor: Color(0xFF1A1A1A), child: Icon(Icons.arrow_downward, color: Colors.green, size: 16)),
        title: Text("عمولة نقاط من عضو جديد"),
        subtitle: Text("منذ ساعتين"),
        trailing: Text("+\$45.00", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
      ),
      childCount: 10,
    ),
  );
}
