#pragma once

#include <QMainWindow>

class QLabel;
class QWidget;

namespace camsurv {
namespace client {

/// @brief Top-level application window shell: a central video area, a
/// bottom control panel, and a bottom status bar (requirements §2.2.1).
///
/// Per instruction.md §1.1, everything under src/client/ui must stay
/// ignorant of RTSP/network code. Later stories (CS-5 onward) will connect
/// this window's controls to src/client/rtsp exclusively through
/// signals/slots or a callback interface, never via a direct #include of
/// RTSP/network headers.
class MainWindow : public QMainWindow {
  Q_OBJECT

 public:
  explicit MainWindow(QWidget* parent = nullptr);
  ~MainWindow() override;

 private:
  /// @brief Builds the video area / control panel / status bar layout.
  void setupUi();

  QLabel* m_videoArea = nullptr;
  QWidget* m_controlPanel = nullptr;
};

}  // namespace client
}  // namespace camsurv
