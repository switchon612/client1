#include <gtest/gtest.h>

#include <string>
#include <vector>

#include "common/logging.h"

namespace camsurv {
namespace {

// RAII helper so a test's custom sink is always uninstalled, even on
// assertion failure, keeping tests independent of each other.
class ScopedSink {
 public:
  explicit ScopedSink(common::LogSink sink) { common::Logger::setSink(std::move(sink)); }
  ~ScopedSink() { common::Logger::setSink(nullptr); }
};

TEST(LoggingTest, LogInfoCarriesInfoSeverityAndMessageText) {
  std::vector<std::pair<common::LogLevel, std::string>> captured;
  ScopedSink scoped([&captured](common::LogLevel level, const std::string& line) {
    captured.emplace_back(level, line);
  });

  LOG_INFO("hello world");

  ASSERT_EQ(captured.size(), 1u);
  EXPECT_EQ(captured[0].first, common::LogLevel::INFO);
  EXPECT_NE(captured[0].second.find("hello world"), std::string::npos);
  EXPECT_NE(captured[0].second.find("INFO"), std::string::npos);
}

TEST(LoggingTest, LogErrorPreservesCallerSuppliedSessionContext) {
  std::vector<std::string> captured;
  ScopedSink scoped(
      [&captured](common::LogLevel, const std::string& line) { captured.push_back(line); });

  const std::string sessionId = "abc123";
  LOG_ERROR(std::string("[session=") + sessionId + "] connection timeout");

  ASSERT_EQ(captured.size(), 1u);
  EXPECT_NE(captured[0].find("session=abc123"), std::string::npos);
  EXPECT_NE(captured[0].find("ERROR"), std::string::npos);
}

TEST(LoggingTest, LogWarnCarriesWarnSeverity) {
  std::vector<common::LogLevel> levels;
  ScopedSink scoped(
      [&levels](common::LogLevel level, const std::string&) { levels.push_back(level); });

  LOG_WARN("disk almost full");

  ASSERT_EQ(levels.size(), 1u);
  EXPECT_EQ(levels[0], common::LogLevel::WARN);
}

TEST(LoggingTest, DefaultSinkRestoredWhenNullptrPassed) {
  // With no custom sink installed, log() must not throw/crash and must
  // fall back to the default (stderr) sink rather than a dangling one.
  common::Logger::setSink(nullptr);
  EXPECT_NO_THROW(LOG_INFO("goes to default sink"));
}

}  // namespace
}  // namespace camsurv
