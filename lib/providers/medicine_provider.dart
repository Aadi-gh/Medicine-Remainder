import 'package:flutter/foundation.dart';
import '../models/medicine_model.dart';
import '../database/medicine_database.dart';
import '../services/notification_service.dart';

/// Provider class for managing medicine state and operations
class MedicineProvider with ChangeNotifier {
  List<Medicine> _medicines = [];
  bool _isLoading = false;

  List<Medicine> get medicines => _medicines;
  bool get isLoading => _isLoading;

  /// Load all medicines from database
  Future<void> loadMedicines() async {
    _isLoading = true;
    notifyListeners();

    try {
      _medicines = await MedicineDatabase.instance.readAllMedicines();
    } catch (e) {
      debugPrint('Error loading medicines: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Add a new medicine
  Future<bool> addMedicine(Medicine medicine) async {
    try {
      // Save to database
      final newMedicine = await MedicineDatabase.instance.create(medicine);
      
      // Schedule notification
      if (newMedicine.id != null) {
        await NotificationService.instance.scheduleDailyNotification(
          id: newMedicine.id!,
          medicineName: newMedicine.name,
          time: newMedicine.time,
        );
      }

      // Reload medicines to update UI
      await loadMedicines();
      return true;
    } catch (e) {
      debugPrint('Error adding medicine: $e');
      return false;
    }
  }

  /// Update an existing medicine
  Future<bool> updateMedicine(Medicine medicine) async {
    try {
      await MedicineDatabase.instance.update(medicine);
      
      // Reschedule notification
      if (medicine.id != null) {
        await NotificationService.instance.cancelNotification(medicine.id!);
        await NotificationService.instance.scheduleDailyNotification(
          id: medicine.id!,
          medicineName: medicine.name,
          time: medicine.time,
        );
      }

      await loadMedicines();
      return true;
    } catch (e) {
      debugPrint('Error updating medicine: $e');
      return false;
    }
  }

  /// Delete a medicine
  Future<bool> deleteMedicine(int id) async {
    try {
      await MedicineDatabase.instance.delete(id);
      
      // Cancel notification
      await NotificationService.instance.cancelNotification(id);
      
      await loadMedicines();
      return true;
    } catch (e) {
      debugPrint('Error deleting medicine: $e');
      return false;
    }
  }

  /// Get medicine by id
  Medicine? getMedicineById(int id) {
    try {
      return _medicines.firstWhere((medicine) => medicine.id == id);
    } catch (e) {
      return null;
    }
  }
}
