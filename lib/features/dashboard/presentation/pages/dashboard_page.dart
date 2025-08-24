import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../shared/providers/app_providers.dart';
import '../../../../shared/router/route_names.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final currentUser = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'لوحة التحكم',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          // زر الإشعارات
          IconButton(
            onPressed: () => context.go(RouteNames.notifications),
            icon: Stack(
              children: [
                const Icon(Icons.notifications_outlined),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 12,
                      minHeight: 12,
                    ),
                    child: const Text(
                      '3',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // زر الإعدادات
          IconButton(
            onPressed: () => context.go(RouteNames.settings),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // رسالة ترحيب
            _buildWelcomeSection(context, theme, currentUser),
            const SizedBox(height: 24),

            // البطاقات الإحصائية
            _buildStatsCards(context, theme, colorScheme),
            const SizedBox(height: 24),

            // الإجراءات السريعة
            _buildQuickActions(context, theme, colorScheme, ref),
            const SizedBox(height: 24),

            // المعاملات الحديثة
            _buildRecentTransactions(context, theme, colorScheme),
            const SizedBox(height: 24),

            // تنبيهات المخزون
            _buildStockAlerts(context, theme, colorScheme),
          ],
        ),
      ),
      drawer: _buildDrawer(context, theme, ref),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go(RouteNames.pos),
        icon: const Icon(Icons.point_of_sale),
        label: const Text('بيع جديد'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
    );
  }

  Widget _buildWelcomeSection(
    BuildContext context,
    ThemeData theme,
    Map<String, dynamic>? currentUser,
  ) {
    final userName = currentUser?['userName'] ?? 'مستخدم تجريبي';
    final userRole = currentUser?['userRole'] ?? 'مالك';
    
    String roleInArabic;
    switch (userRole) {
      case 'owner':
        roleInArabic = 'مالك';
        break;
      case 'manager':
        roleInArabic = 'مدير';
        break;
      case 'cashier':
        roleInArabic = 'كاشير';
        break;
      case 'accountant':
        roleInArabic = 'محاسب';
        break;
      case 'inventory':
        roleInArabic = 'مسؤول مخزون';
        break;
      default:
        roleInArabic = userRole;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primary.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'مرحباً، $userName',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: theme.colorScheme.onPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            roleInArabic,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onPrimary.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'إدارة متجرك بكفاءة وذكاء',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onPrimary.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCards(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'الإحصائيات اليوم',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                context,
                theme,
                colorScheme,
                'المبيعات',
                '٢٥,٤٨٠ ر.ي',
                Icons.trending_up,
                Colors.green,
                '+12.5%',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildStatCard(
                context,
                theme,
                colorScheme,
                'المعاملات',
                '١٤٧',
                Icons.receipt,
                Colors.blue,
                '+8.2%',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                context,
                theme,
                colorScheme,
                'العملاء',
                '٩٣',
                Icons.people,
                Colors.orange,
                '+15.3%',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildStatCard(
                context,
                theme,
                colorScheme,
                'المنتجات',
                '١,٢٣٥',
                Icons.inventory,
                Colors.purple,
                '23 ناقص',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
    String title,
    String value,
    IconData icon,
    Color iconColor,
    String change,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colorScheme.outline.withOpacity(0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                icon,
                color: iconColor,
                size: 24,
              ),
              Text(
                change,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: change.startsWith('+')
                      ? Colors.green
                      : change.contains('ناقص')
                          ? Colors.red
                          : colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
          Text(
            title,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
    WidgetRef ref,
  ) {
    final actions = [
      {'title': 'نقطة البيع', 'icon': Icons.point_of_sale, 'route': RouteNames.pos, 'color': Colors.green},
      {'title': 'المخزون', 'icon': Icons.inventory_2, 'route': RouteNames.inventory, 'color': Colors.blue},
      {'title': 'العملاء', 'icon': Icons.people, 'route': RouteNames.customers, 'color': Colors.orange},
      {'title': 'التقارير', 'icon': Icons.analytics, 'route': RouteNames.reports, 'color': Colors.purple},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'الإجراءات السريعة',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.5,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: actions.length,
          itemBuilder: (context, index) {
            final action = actions[index];
            return _buildQuickActionCard(
              context,
              theme,
              colorScheme,
              ref,
              action['title'] as String,
              action['icon'] as IconData,
              action['route'] as String,
              action['color'] as Color,
            );
          },
        ),
      ],
    );
  }

  Widget _buildQuickActionCard(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
    WidgetRef ref,
    String title,
    IconData icon,
    String route,
    Color color,
  ) {
    return InkWell(
      onTap: () => context.go(route),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: colorScheme.outline.withOpacity(0.2),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 28,
                color: color,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentTransactions(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    final transactions = [
      {'customer': 'أحمد محمد', 'amount': '١٢٥.٠٠ ر.ي', 'time': '٢:٣٠ ص', 'type': 'نقد'},
      {'customer': 'فاطمة علي', 'amount': '٨٩.٥٠ ر.ي', 'time': '٢:١٥ ص', 'type': 'بطاقة'},
      {'customer': 'محمد حسن', 'amount': '٢٣٤.٢٥ ر.ي', 'time': '١:٤٥ ص', 'type': 'آجل'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'المعاملات الحديثة',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () => context.go(RouteNames.salesHistory),
              child: const Text('عرض الكل'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: colorScheme.outline.withOpacity(0.2),
            ),
          ),
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: transactions.length,
            separatorBuilder: (context, index) => Divider(
              height: 1,
              color: colorScheme.outline.withOpacity(0.2),
            ),
            itemBuilder: (context, index) {
              final transaction = transactions[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: colorScheme.primary.withOpacity(0.1),
                  child: Icon(
                    Icons.person,
                    color: colorScheme.primary,
                  ),
                ),
                title: Text(transaction['customer'] as String),
                subtitle: Text(transaction['type'] as String),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      transaction['amount'] as String,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      transaction['time'] as String,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStockAlerts(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'تنبيهات المخزون',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () => context.go(RouteNames.stockAlerts),
              child: const Text('عرض الكل'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.orange.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.orange.withOpacity(0.3),
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.warning_rounded,
                color: Colors.orange,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '٢٣ منتج بحاجة لإعادة طلب',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      'بعض المنتجات وصلت للحد الأدنى',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDrawer(BuildContext context, ThemeData theme, WidgetRef ref) {
    final currentUser = ref.watch(currentUserProvider);
    
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
            ),
            accountName: Text(
              currentUser?['userName'] ?? 'مستخدم تجريبي',
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onPrimary,
              ),
            ),
            accountEmail: Text(
              '${currentUser?['userRole'] ?? 'مالك'} - فرع الرئيسي',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onPrimary.withOpacity(0.8),
              ),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: theme.colorScheme.onPrimary,
              child: Icon(
                Icons.person,
                color: theme.colorScheme.primary,
                size: 32,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text('لوحة التحكم'),
            onTap: () {
              Navigator.pop(context);
              context.go(RouteNames.dashboard);
            },
          ),
          ListTile(
            leading: const Icon(Icons.point_of_sale),
            title: const Text('نقطة البيع'),
            onTap: () {
              Navigator.pop(context);
              context.go(RouteNames.pos);
            },
          ),
          ListTile(
            leading: const Icon(Icons.inventory_2),
            title: const Text('المخزون'),
            onTap: () {
              Navigator.pop(context);
              context.go(RouteNames.inventory);
            },
          ),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text('العملاء'),
            onTap: () {
              Navigator.pop(context);
              context.go(RouteNames.customers);
            },
          ),
          ListTile(
            leading: const Icon(Icons.analytics),
            title: const Text('التقارير'),
            onTap: () {
              Navigator.pop(context);
              context.go(RouteNames.reports);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('الإعدادات'),
            onTap: () {
              Navigator.pop(context);
              context.go(RouteNames.settings);
            },
          ),
          ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text('المساعدة'),
            onTap: () {
              Navigator.pop(context);
              context.go(RouteNames.help);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('تسجيل الخروج', style: TextStyle(color: Colors.red)),
            onTap: () async {
              Navigator.pop(context);
              await ref.read(currentUserProvider.notifier).clearCurrentUser();
              if (context.mounted) {
                context.go(RouteNames.login);
              }
            },
          ),
        ],
      ),
    );
  }
}
