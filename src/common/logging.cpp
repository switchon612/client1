#include "common/logging.h"

#include <iostream>
#include <mutex>

namespace camsurv {
namespace common {

namespace {

std::mutex& sinkMutex() {
  static std::mutex mutex;
  return mutex;
}

void defaultSink(LogLevel level, const std::string& formattedLine) {
  (void)level;
  std::cerr << formattedLine << std::endl;
}

}  // namespace

const char* logLevelToString(LogLevel level) {
  switch (level) {
    case LogLevel::INFO:
      return "INFO";
    case LogLevel::WARN:
      return "WARN";
    case LogLevel::ERROR:
      return "ERROR";
  }
  return "UNKNOWN";
}

LogSink& Logger::sinkStorage() {
  static LogSink sink = defaultSink;
  return sink;
}

void Logger::setSink(LogSink sink) {
  std::lock_guard<std::mutex> lock(sinkMutex());
  sinkStorage() = sink ? std::move(sink) : LogSink(defaultSink);
}

void Logger::log(LogLevel level, const std::string& message, const char* file, int line) {
  const std::string formatted = std::string("[") + logLevelToString(level) + "] " +
                                 (file != nullptr ? file : "?") + ":" + std::to_string(line) +
                                 " " + message;

  LogSink sinkCopy;
  {
    std::lock_guard<std::mutex> lock(sinkMutex());
    sinkCopy = sinkStorage();
  }
  sinkCopy(level, formatted);
}

}  // namespace common
}  // namespace camsurv
