#pragma once

#include <functional>
#include <string>

namespace camsurv {
namespace common {

/// @brief Severity level for a single log message.
enum class LogLevel {
  INFO,
  WARN,
  ERROR,
};

/// @brief Returns the human-readable tag for a severity level (e.g. "INFO").
const char* logLevelToString(LogLevel level);

/// @brief Receives one fully formatted log line. Used to redirect logging
/// output (e.g. in unit tests) instead of the default stderr destination.
using LogSink = std::function<void(LogLevel level, const std::string& formattedLine)>;

/// @brief Central logging facility shared by client and server.
///
/// This class has no dependency on anything under src/client or src/server
/// (instruction.md §1.1). Call sites must never use std::cout/printf
/// directly; they go through the LOG_INFO/LOG_WARN/LOG_ERROR macros below,
/// which route through here.
class Logger {
 public:
  /// @brief Formats and writes a message at the given severity, including
  /// file/line context, to the currently installed sink.
  /// @param level Severity of the message.
  /// @param message Caller-supplied text; should include context such as
  ///   session/client identifiers per instruction.md §5.
  /// @param file Source file of the call site (pass __FILE__).
  /// @param line Source line of the call site (pass __LINE__).
  static void log(LogLevel level, const std::string& message, const char* file, int line);

  /// @brief Installs a custom sink (e.g. for unit tests to capture output).
  /// Passing an empty std::function restores the default stderr sink.
  static void setSink(LogSink sink);

 private:
  static LogSink& sinkStorage();
};

}  // namespace common
}  // namespace camsurv

#define LOG_INFO(message)                                                \
  ::camsurv::common::Logger::log(::camsurv::common::LogLevel::INFO,      \
                                  (message), __FILE__, __LINE__)
#define LOG_WARN(message)                                                \
  ::camsurv::common::Logger::log(::camsurv::common::LogLevel::WARN,      \
                                  (message), __FILE__, __LINE__)
#define LOG_ERROR(message)                                               \
  ::camsurv::common::Logger::log(::camsurv::common::LogLevel::ERROR,     \
                                  (message), __FILE__, __LINE__)
