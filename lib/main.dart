import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const Task14App());
}

class Task14App extends StatelessWidget {
  const Task14App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task 14: Стандартные виджеты',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const MainMenuScreen(),
    );
  }
}

// ============================================================
// ГЛАВНОЕ МЕНЮ
// ============================================================

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Практика №14: Виджеты'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _MenuTile(title: 'Тема 1: Контейнеры', subtitle: 'Container, Padding, Align, SizedBox', icon: Icons.square, screen: Theme1Screen()),
          _MenuTile(title: 'Тема 2: Компоновка', subtitle: 'Row, Column, Stack, Wrap', icon: Icons.view_quilt, screen: Theme2Screen()),
          _MenuTile(title: 'Тема 3: Списки', subtitle: 'ListView, GridView, ScrollView', icon: Icons.list, screen: Theme3Screen()),
          _MenuTile(title: 'Тема 4: Жесты и кнопки', subtitle: 'InkWell, GestureDetector, FAB', icon: Icons.touch_app, screen: Theme4Screen()),
          _MenuTile(title: 'Тема 5: Формы', subtitle: 'TextFormField, Switch, Checkbox', icon: Icons.edit_note, screen: Theme5Screen()),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Widget screen;

  const _MenuTile({required this.title, required this.subtitle, required this.icon, required this.screen});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, size: 32),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
      ),
    );
  }
}

// ============================================================
// ТЕМА 1: Container, SizedBox, Padding, Align
// ============================================================

class Theme1Screen extends StatelessWidget {
  const Theme1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тема 1: Контейнеры')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Задание 1: Контейнер с градиентом', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Colors.blue, Colors.purple]),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Center(child: Text('120×120', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
            ),
            const SizedBox(height: 24),

            const Text('Задание 3: Align — бейджик в углу', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              height: 120,
              width: double.infinity,
              color: Colors.grey.shade200,
              child: Stack(
                children: [
                  const Align(alignment: Alignment.center, child: Text('Контент')),
                  Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                      child: const Text('3', style: TextStyle(color: Colors.white, fontSize: 12)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text('Задание 4: SizedBox как разделитель', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.blue.shade50,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Строка 1'),
                  SizedBox(height: 24),
                  Text('Строка 2 (отступ 24px)'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text('Задание 5: Круглый контейнер (BoxShape.circle)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                    color: Colors.teal,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(child: Icon(Icons.person, color: Colors.white, size: 32)),
                ),
                const SizedBox(width: 16),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Иван Иванов', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('ivan@example.com', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            const Text('Задание 10: Glassmorphism (размытие)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Colors.purple.shade300, Colors.pink.shade300]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Center(
                child: Text('Фон с градиентом', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// ТЕМА 2: Row, Column, Stack, Wrap
// ============================================================

class Theme2Screen extends StatelessWidget {
  const Theme2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тема 2: Компоновка')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Задание 1: Row со Spacer', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.grey.shade100,
              child: const Row(
                children: [
                  Icon(Icons.logo_dev, size: 32),
                  Spacer(),
                  Icon(Icons.account_circle, size: 32),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text('Задание 2: Expanded с пропорцией 1:3', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(flex: 1, child: Container(height: 60, color: Colors.blue.shade200, child: const Center(child: Text('25%')))),
                Expanded(flex: 3, child: Container(height: 60, color: Colors.blue.shade400, child: const Center(child: Text('75%', style: TextStyle(color: Colors.white))))),
              ],
            ),
            const SizedBox(height: 24),

            const Text('Задание 4: Stack — бейдж поверх карточки', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: double.infinity,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(child: Text('Товар', style: TextStyle(fontSize: 20))),
                ),
                Positioned(
                  top: -8,
                  right: -8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(8)),
                    child: const Text('NEW', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            const Text('Задание 5: Wrap — облако тегов', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const [
                Chip(label: Text('Flutter')),
                Chip(label: Text('Dart')),
                Chip(label: Text('Mobile')),
                Chip(label: Text('UI/UX')),
                Chip(label: Text('Widgets')),
                Chip(label: Text('State Management')),
                Chip(label: Text('Firebase')),
                Chip(label: Text('REST API')),
              ],
            ),
            const SizedBox(height: 24),

            const Text('Задание 16: Row с spaceEvenly', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.grey.shade100,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.home, size: 32),
                  Icon(Icons.search, size: 32),
                  Icon(Icons.favorite, size: 32),
                  Icon(Icons.settings, size: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// ТЕМА 3: ListView, GridView, ScrollView
// ============================================================

class Theme3Screen extends StatelessWidget {
  const Theme3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тема 3: Списки')),
      body: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            const TabBar(
              tabs: [Tab(text: 'ListView'), Tab(text: 'GridView'), Tab(text: 'Stories')],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildListView(),
                  _buildGridView(),
                  _buildStoriesList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListView() {
    return ListView.separated(
      itemCount: 50,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(child: Text('${index + 1}')),
          title: Text('Товар №${index + 1}'),
          subtitle: const Text('В наличии на складе'),
          trailing: const Icon(Icons.chevron_right),
        );
      },
    );
  }

  Widget _buildGridView() {
    return GridView.count(
      crossAxisCount: 3,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      padding: const EdgeInsets.all(8),
      children: List.generate(30, (index) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.teal.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(child: Text('Ячейка ${index + 1}')),
        );
      }),
    );
  }

  Widget _buildStoriesList() {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 15,
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Column(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(colors: [Colors.purple.shade300, Colors.orange.shade300]),
                ),
                child: Center(child: Text('${index + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
              ),
              const SizedBox(height: 4),
              Text('User ${index + 1}', style: const TextStyle(fontSize: 12)),
            ],
          ),
        );
      },
    );
  }
}

// ============================================================
// ТЕМА 4: Жесты и кнопки
// ============================================================

class Theme4Screen extends StatefulWidget {
  const Theme4Screen({super.key});

  @override
  State<Theme4Screen> createState() => _Theme4ScreenState();
}

class _Theme4ScreenState extends State<Theme4Screen> {
  int _likeCount = 0;
  String _lastGesture = 'Нет жестов';
  double _dragX = 0;
  double _dragY = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тема 4: Жесты и кнопки')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Задание 1: Группа кнопок Material 3', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton(onPressed: () {}, child: const Text('Купить')),
                OutlinedButton(onPressed: () {}, child: const Text('В корзину')),
                TextButton(onPressed: () {}, child: const Text('Подробнее')),
              ],
            ),
            const SizedBox(height: 24),

            const Text('Задание 2: InkWell с чернильным эффектом', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => HapticFeedback.lightImpact(),
                borderRadius: BorderRadius.circular(12),
                splashColor: Colors.teal.withOpacity(0.3),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.teal.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.teal),
                  ),
                  child: const Text('Нажми — будет ripple-эффект и вибрация'),
                ),
              ),
            ),
            const SizedBox(height: 24),

            const Text('Задание 3: GestureDetector — двойной тап (лайк)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            GestureDetector(
              onDoubleTap: () => setState(() => _likeCount++),
              onLongPress: () => setState(() => _likeCount += 10),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.pink.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.pink),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.favorite, color: Colors.pink, size: 32),
                    const SizedBox(width: 12),
                    Text('Лайков: $_likeCount', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const Text('Двойной тап: +1, долгое нажатие: +10', style: TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 24),

            const Text('Задание 4: FloatingActionButton.extended', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            FloatingActionButton.extended(
              onPressed: () {},
              icon: const Icon(Icons.message),
              label: const Text('Написать сообщение'),
            ),
            const SizedBox(height: 24),

            const Text('Задание 5: Перетаскиваемый маркер (onPanUpdate)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  _dragX += details.delta.dx;
                  _dragY += details.delta.dy;
                });
              },
              child: Transform.translate(
                offset: Offset(_dragX, _dragY),
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
                  child: const Center(child: Icon(Icons.drag_indicator, color: Colors.white)),
                ),
              ),
            ),
            Text('Последний жест: $_lastGesture', style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// ТЕМА 5: Формы и валидация
// ============================================================

class Theme5Screen extends StatefulWidget {
  const Theme5Screen({super.key});

  @override
  State<Theme5Screen> createState() => _Theme5ScreenState();
}

class _Theme5ScreenState extends State<Theme5Screen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _amountController = TextEditingController();
  bool _rememberMe = false;
  bool _pushNotifications = true;
  String _selectedCity = 'Москва';

  final List<String> _cities = ['Москва', 'Санкт-Петербург', 'Казань', 'Новосибирск', 'Екатеринбург'];

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тема 5: Формы')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Задание 1-2: Email с валидацией', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Электронная почта',
                  prefixIcon: Icon(Icons.email),
                  suffixIcon: Icon(Icons.clear),
                  hintText: 'example@mail.com',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) return 'Введите email';
                  if (!value.contains('@')) return 'Некорректный формат';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              const Text('Задание 1: Пароль с проверкой', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Пароль',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.length < 8) return 'Минимум 8 символов';
                  if (!value.contains(RegExp(r'[0-9]'))) return 'Нужна хотя бы одна цифра';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              const Text('Задание 5: Маскированный ввод суммы (только цифры)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Сумма платежа',
                  prefixText: '₽ ',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              const Text('Задание 3: SwitchListTile', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              SwitchListTile(
                title: const Text('Push-уведомления'),
                subtitle: const Text('Получать уведомления о заказах'),
                value: _pushNotifications,
                onChanged: (val) => setState(() => _pushNotifications = val),
                secondary: const Icon(Icons.notifications),
              ),

              const Text('Задание 1: CheckboxListTile', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              CheckboxListTile(
                title: const Text('Запомнить меня'),
                value: _rememberMe,
                onChanged: (val) => setState(() => _rememberMe = val ?? false),
                controlAffinity: ListTileControlAffinity.leading,
              ),
              const SizedBox(height: 16),

              const Text('Задание 4: DropdownMenu (выбор города)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              DropdownMenu<String>(
                initialSelection: _selectedCity,
                onSelected: (val) {
                  if (val != null) setState(() => _selectedCity = val);
                },
                dropdownMenuEntries: _cities.map((city) => DropdownMenuEntry(value: city, label: city)).toList(),
              ),
              const SizedBox(height: 24),

              FilledButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Форма валидна! Город: $_selectedCity')),
                    );
                  }
                },
                child: const Text('Отправить форму'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}