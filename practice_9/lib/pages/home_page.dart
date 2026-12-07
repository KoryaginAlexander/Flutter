import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/archiver.dart';
import '../routes.dart';
import '../theme/theme_toggle_button.dart';
import 'home/bloc/home_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Горизонтальная лента иконок архиваторов
  Widget _buildIconsRow(BuildContext context, List<Archiver> archivers) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: archivers.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, i) => InkWell(
          onTap: () => Navigator.pushNamed(
            context,
            Routes.detail,
            arguments: archivers[i],
          ),
          child: Container(
            width: 120,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Image.asset(archivers[i].image),
          ),
        ),
      ),
    );
  }

  // Карточка архиватора в списке/сетке
  Widget _buildCard(BuildContext context, Archiver item) {
    return Card(
      margin: const EdgeInsets.all(5),
      child: ListTile(
        leading: Icon(item.icon),
        title: Text(
          item.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(item.description),
        trailing: const Icon(Icons.chevron_right),
        onTap: () =>
            Navigator.pushNamed(context, Routes.detail, arguments: item),
      ),
    );
  }

  // На широком экране — сетка в 2 колонки,
  // иначе — список в один столбец
  Widget _buildList(BuildContext context, List<Archiver> archivers) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = MediaQuery.sizeOf(context).width > 600;
        if (isWide) {
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: archivers.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 100,
            ),
            itemBuilder: (context, i) => _buildCard(context, archivers[i]),
          );
        }
        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: archivers.length,
          itemBuilder: (context, i) => _buildCard(context, archivers[i]),
        );
      },
    );
  }

  // Содержимое экрана после успешной загрузки списка архиваторов
  Widget _buildContent(
    BuildContext context,
    List<Archiver> archivers,
    double gap,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, gap, 16, 12),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              'Программы для сжатия данных',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Выберите архиватор из списка ниже',
              style: TextStyle(color: colors.onSurfaceVariant),
            ),
            SizedBox(height: gap),
            _buildIconsRow(context, archivers),
            SizedBox(height: gap),
            _buildList(context, archivers),
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: colors.primary,
                  foregroundColor: colors.onPrimary,
                  child: const Icon(Icons.person),
                ),
                const SizedBox(width: 12),
                const Text('Корягин А.Д. ИКБО-61-23'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Содержимое экрана по текущему состоянию BLoC
  Widget _buildBody(BuildContext context, HomeState state, double gap) {
    if (state is HomeInitial) {
      return const Center(child: Text('Данные ещё не загружены'));
    }
    if (state is HomeLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state is HomeError) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.message),
            TextButton(
              onPressed: () =>
                  context.read<HomeBloc>().add(const LoadArchivers()),
              child: const Text('Повторить'),
            ),
          ],
        ),
      );
    }
    final archivers = (state as HomeLoaded).archivers;
    if (archivers.isEmpty) {
      return const Center(child: Text('Список пуст'));
    }
    return _buildContent(context, archivers, gap);
  }

  @override
  Widget build(BuildContext context) {
    final desktop =
        kIsWeb ||
        {
          TargetPlatform.windows,
          TargetPlatform.macOS,
          TargetPlatform.linux,
        }.contains(defaultTargetPlatform);
    final gap = desktop ? 28.0 : 16.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Архиваторы',
          style: TextStyle(fontFamily: 'Pacifico', fontSize: 28),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: const [ThemeToggleButton()],
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) => _buildBody(context, state, gap),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) {
          if (index == 1) {
            Navigator.pushNamed(context, Routes.profile);
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Главная',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}
