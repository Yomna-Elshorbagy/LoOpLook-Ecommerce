import 'package:ecommerce/features/home/presentation/pages/product_page_warpper.dart';
import 'package:ecommerce/features/home/presentation/pages/widgets/home_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/auth_service.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'My Shop',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.teal,
          elevation: 4,
          actions: [
            IconButton(
              icon: Icon(Icons.logout),
              tooltip: 'Logout',
              onPressed: () async {
                final authCubit = context.read<AuthCubit>();
                await authCubit.signOut(); // this closes user boxes and stops sync
                Navigator.pushReplacementNamed(context, '/login');
              },
            ),
          ],
          bottom: TabBar(
            indicatorColor: Colors.white,
            tabs: [
              Tab(
                icon: Icon(Icons.home),
                text: "Home",
              ),
              Tab(
                icon: Icon(Icons.shopping_bag),
                text: "Shop",
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            HomeSection(),
            ProductsPageWrapper(),
          ],
        ),
      ),
    );
  }
}
