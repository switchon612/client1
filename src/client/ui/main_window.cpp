#include "client/ui/main_window.h"

#include <QHBoxLayout>
#include <QLabel>
#include <QStatusBar>
#include <QVBoxLayout>
#include <QWidget>

#include "common/logging.h"

namespace camsurv {
namespace client {

MainWindow::MainWindow(QWidget* parent) : QMainWindow(parent) {
  setupUi();
  LOG_INFO("MainWindow initialized");
}

MainWindow::~MainWindow() = default;

void MainWindow::setupUi() {
  setWindowTitle(tr("Camera Surveillance Client"));
  resize(960, 720);

  auto* central = new QWidget(this);
  auto* layout = new QVBoxLayout(central);
  layout->setContentsMargins(0, 0, 0, 0);
  layout->setSpacing(0);

  // Central video playback area (§2.2.1). Actual frame rendering is wired
  // up by CS-13; this is the structural placeholder it will attach to.
  m_videoArea = new QLabel(tr("No Video Signal"), central);
  m_videoArea->setObjectName(QStringLiteral("videoArea"));
  m_videoArea->setAlignment(Qt::AlignCenter);
  m_videoArea->setMinimumSize(640, 480);
  m_videoArea->setStyleSheet(QStringLiteral("background-color: black; color: white;"));
  layout->addWidget(m_videoArea, /*stretch=*/1);

  // Bottom control panel (§2.2.1). Connect/Disconnect, FPS, and Resolution
  // controls are added by CS-5/CS-7/CS-16/CS-17; this is the container they
  // attach to.
  m_controlPanel = new QWidget(central);
  m_controlPanel->setObjectName(QStringLiteral("controlPanel"));
  auto* controlLayout = new QHBoxLayout(m_controlPanel);
  auto* placeholder = new QLabel(
      tr("Control panel — connection and stream controls attach here."), m_controlPanel);
  controlLayout->addWidget(placeholder);
  controlLayout->addStretch(1);
  layout->addWidget(m_controlPanel, /*stretch=*/0);

  setCentralWidget(central);

  // Bottom status bar (§2.2.1), provided by QMainWindow.
  statusBar()->showMessage(tr("Disconnected"));
}

}  // namespace client
}  // namespace camsurv
