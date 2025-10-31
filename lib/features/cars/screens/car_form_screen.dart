import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/car.dart';

class CarFormScreen extends StatefulWidget {
  const CarFormScreen({
    super.key,
    this.car,
  });

  final Car? car;

  @override
  State<CarFormScreen> createState() => _CarFormScreenState();
}

class _CarFormScreenState extends State<CarFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _brandController = TextEditingController();
  final _modelController = TextEditingController();
  final _yearController = TextEditingController();
  final _vinController = TextEditingController();
  final _mileageController = TextEditingController();
  final _ownerController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final _notesController = TextEditingController();

  late CarStatus _status;
  late DateTime _registrationDate;
  DateTime? _lastServiceDate;

  final DateFormat _dateFormat = DateFormat('dd.MM.yyyy');

  @override
  void initState() {
    super.initState();
    final car = widget.car;
    if (car != null) {
      _brandController.text = car.brand;
      _modelController.text = car.model;
      _yearController.text = car.year.toString();
      _vinController.text = car.vin;
      _mileageController.text = car.mileage.toString();
      _ownerController.text = car.owner;
      _imageUrlController.text = car.imageUrl ?? '';
      _notesController.text = car.notes ?? '';
      _status = car.status;
      _registrationDate = car.registrationDate;
      _lastServiceDate = car.lastServiceDate;
    } else {
      _status = CarStatus.active;
      _registrationDate = DateTime.now();
    }
  }

  @override
  void dispose() {
    _brandController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    _vinController.dispose();
    _mileageController.dispose();
    _ownerController.dispose();
    _imageUrlController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.car != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Редактирование карточки' : 'Новая карточка'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Основная информация',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _brandController,
                      label: 'Марка',
                      validator: (value) => _require(value, 'Укажите марку'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField(
                      controller: _modelController,
                      label: 'Модель',
                      validator: (value) => _require(value, 'Укажите модель'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _yearController,
                      label: 'Год выпуска',
                      keyboardType: TextInputType.number,
                      validator: _validateYear,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField(
                      controller: _mileageController,
                      label: 'Пробег (км)',
                      keyboardType: TextInputType.number,
                      validator: _validateMileage,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildTextField(
                controller: _vinController,
                label: 'VIN',
                textCapitalization: TextCapitalization.characters,
                validator: (value) => _require(value, 'Введите VIN'),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<CarStatus>(
                initialValue: _status,
                decoration: const InputDecoration(
                  labelText: 'Статус автомобиля',
                ),
                items: CarStatus.values
                    .map(
                      (status) => DropdownMenuItem<CarStatus>(
                        value: status,
                        child: Text(status.label),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _status = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 24),
              Text(
                'Учёт и обслуживание',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                controller: _ownerController,
                label: 'Ответственный владелец/подразделение',
                validator: (value) =>
                    _require(value, 'Укажите ответственного'),
              ),
              const SizedBox(height: 16),
              _buildTextField(
                controller: _imageUrlController,
                label: 'URL изображения (необязательно)',
                keyboardType: TextInputType.url,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildDatePickerField(
                      context: context,
                      label: 'Дата постановки на учет',
                      value: _registrationDate,
                      onTap: () async {
                        final selected = await _pickDate(context, _registrationDate);
                        if (selected != null) {
                          setState(() {
                            _registrationDate = selected;
                          });
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildDatePickerField(
                      context: context,
                      label: 'Последний сервис',
                      value: _lastServiceDate,
                      hint: 'Не указано',
                      onTap: () async {
                        final selected = await _pickDate(
                          context,
                          _lastServiceDate ?? DateTime.now(),
                        );
                        setState(() {
                          _lastServiceDate = selected;
                        });
                      },
                      onClear: () {
                        setState(() {
                          _lastServiceDate = null;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildTextField(
                controller: _notesController,
                label: 'Примечания и история обслуживания',
                maxLines: 4,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.save_outlined),
                  label:
                      Text(isEditing ? 'Сохранить изменения' : 'Создать карточку'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    TextCapitalization textCapitalization = TextCapitalization.sentences,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      textCapitalization: textCapitalization,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(labelText: label),
    );
  }

  Widget _buildDatePickerField({
    required BuildContext context,
    required String label,
    DateTime? value,
    String? hint,
    required VoidCallback onTap,
    VoidCallback? onClear,
  }) {
    return InkWell(
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: onClear != null && value != null
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: onClear,
                )
              : null,
        ),
        child: Text(
          value != null ? _dateFormat.format(value) : (hint ?? 'Выберите дату'),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: value != null
                    ? null
                    : Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      ),
    );
  }

  String? _require(String? value, String message) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }
    return null;
  }

  String? _validateYear(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Укажите год выпуска';
    }
    final year = int.tryParse(value);
    final currentYear = DateTime.now().year + 1;
    if (year == null || year < 1980 || year > currentYear) {
      return 'Введите корректный год (1980-)';
    }
    return null;
  }

  String? _validateMileage(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Введите пробег';
    }
    final mileage = int.tryParse(value);
    if (mileage == null || mileage < 0) {
      return 'Пробег должен быть положительным числом';
    }
    return null;
  }

  Future<DateTime?> _pickDate(BuildContext context, DateTime initial) {
    final now = DateTime.now();
    return showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(now.year - 30),
      lastDate: DateTime(now.year + 1),
      locale: const Locale('ru', 'RU'),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final newCar = Car(
      id: widget.car?.id ?? 'car-',
      brand: _brandController.text.trim(),
      model: _modelController.text.trim(),
      year: int.parse(_yearController.text),
      vin: _vinController.text.trim().toUpperCase(),
      mileage: int.parse(_mileageController.text),
      status: _status,
      owner: _ownerController.text.trim(),
      registrationDate: _registrationDate,
      lastServiceDate: _lastServiceDate,
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
      imageUrl: _imageUrlController.text.trim().isEmpty
          ? null
          : _imageUrlController.text.trim(),
    );
    Navigator.of(context).pop(newCar);
  }
}
