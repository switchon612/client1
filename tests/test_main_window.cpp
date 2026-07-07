#include <gtest/gtest.h>

#include <QApplication>
#include <QLabel>
#include <QLayout>
#include <QStatusBar>
#include <QWidget>

#include "client/ui/main_window.h"

namespace camsurv {
namespace {

// Qt widgets require a QApplication instance, even when rendering to the
// "offscreen" platform plugin for headless test runs. Constructed lazily on
// first use so tests that don't touch Qt (e.g. test_logging.cpp) never pay
// for it, and shared across all tests in this binary since only one
// QApplication may exist per process.
QApplication& testApplication() {
  static int argc = 1;
  static char argv0[] = "tests";
  static char* argv[] = {argv0};
  qputenv("QT_QPA_PLATFORM", "offscreen");
  static QApplication app(argc, argv);
  return app;
}

TEST(MainWindowTest, ShowsVideoAreaControlPanelAndStatusBar) {
  testApplication();

  client::MainWindow window;

  auto* videoArea = window.findChild<QWidget*>(QStringLiteral("videoArea"));
  auto* controlPanel = window.findChild<QWidget*>(QStringLiteral("controlPanel"));

  ASSERT_NE(videoArea, nullptr);
  ASSERT_NE(controlPanel, nullptr);

  // Video area must be the central widget's content and sit above the
  // control panel per requirements §2.2.1 (video area central, control
  // panel at the bottom).
  QLayout* centralLayout = window.centralWidget()->layout();
  ASSERT_NE(centralLayout, nullptr);
  EXPECT_LT(centralLayout->indexOf(videoArea), centralLayout->indexOf(controlPanel));

  ASSERT_NE(window.statusBar(), nullptr);
  EXPECT_FALSE(window.statusBar()->currentMessage().isEmpty());
}

}  // namespace
}  // namespace camsurv
