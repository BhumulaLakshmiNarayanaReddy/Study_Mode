import 'package:study_mode/src/domain/entities/user_settings.dart';
import 'package:study_mode/src/domain/entities/daily_goals.dart';
import 'package:study_mode/src/domain/entities/focus_schedule.dart';
import 'package:study_mode/src/domain/repositories/settings_repository.dart';

/// Use case for getting user settings
class GetUserSettings {
  final SettingsRepository _repository;

  GetUserSettings(this._repository);

  Future<UserSettings> call() async {
    return await _repository.getSettings();
  }
}

/// Use case for updating user settings
class UpdateUserSettings {
  final SettingsRepository _repository;

  UpdateUserSettings(this._repository);

  Future<UserSettings> call(UserSettings settings) async {
    return await _repository.updateSettings(settings);
  }
}

/// Use case for resetting user settings
class ResetUserSettings {
  final SettingsRepository _repository;

  ResetUserSettings(this._repository);

  Future<void> call() async {
    await _repository.resetSettings();
  }
}

/// Use case for getting or creating daily goal
class GetOrCreateDailyGoal {
  final SettingsRepository _repository;

  GetOrCreateDailyGoal(this._repository);

  Future<DailyGoal> call(DateTime date) async {
    return await _repository.getOrCreateDailyGoal(date);
  }
}

/// Use case for updating daily goal
class UpdateDailyGoal {
  final SettingsRepository _repository;

  UpdateDailyGoal(this._repository);

  Future<DailyGoal> call(DailyGoal goal) async {
    return await _repository.updateDailyGoal(goal);
  }
}

/// Use case for getting daily goals range
class GetDailyGoalsRange {
  final SettingsRepository _repository;

  GetDailyGoalsRange(this._repository);

  Future<List<DailyGoal>> call(DateTime startDate, DateTime endDate) async {
    return await _repository.getDailyGoalsRange(startDate, endDate);
  }
}

/// Use case for getting weekly goal summary
class GetWeeklyGoalSummary {
  final SettingsRepository _repository;

  GetWeeklyGoalSummary(this._repository);

  Future<WeeklyGoalSummary> call(DateTime weekStart) async {
    return await _repository.getWeeklyGoalSummary(weekStart);
  }
}

/// Use case for getting all schedules
class GetSchedules {
  final SettingsRepository _repository;

  GetSchedules(this._repository);

  Future<List<FocusSchedule>> call() async {
    return await _repository.getSchedules();
  }
}

/// Use case for saving a schedule
class SaveSchedule {
  final SettingsRepository _repository;

  SaveSchedule(this._repository);

  Future<FocusSchedule> call(FocusSchedule schedule) async {
    return await _repository.saveSchedule(schedule);
  }
}

/// Use case for deleting a schedule
class DeleteSchedule {
  final SettingsRepository _repository;

  DeleteSchedule(this._repository);

  Future<void> call(int id) async {
    await _repository.deleteSchedule(id);
  }
}

/// Use case for getting a schedule by ID
class GetSchedule {
  final SettingsRepository _repository;

  GetSchedule(this._repository);

  Future<FocusSchedule?> call(int id) async {
    return await _repository.getSchedule(id);
  }
}

/// Use case for updating a schedule
class UpdateSchedule {
  final SettingsRepository _repository;

  UpdateSchedule(this._repository);

  Future<FocusSchedule> call(FocusSchedule schedule) async {
    return await _repository.updateSchedule(schedule);
  }
}

/// Use case for getting enabled schedules
class GetEnabledSchedules {
  final SettingsRepository _repository;

  GetEnabledSchedules(this._repository);

  Future<List<FocusSchedule>> call() async {
    return await _repository.getEnabledSchedules();
  }
}

/// Use case for getting schedules for a specific day
class GetSchedulesForDay {
  final SettingsRepository _repository;

  GetSchedulesForDay(this._repository);

  Future<List<FocusSchedule>> call(int dayOfWeek) async {
    return await _repository.getSchedulesForDay(dayOfWeek);
  }
}