import 'package:study_mode/src/domain/entities/user_settings.dart';
import 'package:study_mode/src/domain/entities/daily_goals.dart';
import 'package:study_mode/src/domain/entities/focus_schedule.dart';

abstract class SettingsRepository {
  // User settings
  Future<UserSettings> getSettings();
  Future<UserSettings> updateSettings(UserSettings settings);
  Future<void> resetSettings();

  // Daily goals
  Future<DailyGoal> getOrCreateDailyGoal(DateTime date);
  Future<DailyGoal> updateDailyGoal(DailyGoal goal);
  Future<List<DailyGoal>> getDailyGoalsRange(
    DateTime startDate,
    DateTime endDate,
  );
  Future<WeeklyGoalSummary> getWeeklyGoalSummary(DateTime weekStart);

  // Focus schedules
  Future<List<FocusSchedule>> getSchedules();
  Future<FocusSchedule> saveSchedule(FocusSchedule schedule);
  Future<void> deleteSchedule(int id);
  Future<FocusSchedule?> getSchedule(int id);
  Future<FocusSchedule> updateSchedule(FocusSchedule schedule);
  Future<List<FocusSchedule>> getEnabledSchedules();
  Future<List<FocusSchedule>> getSchedulesForDay(int dayOfWeek);
}