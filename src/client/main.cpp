#include <QApplication>

#include "client/ui/main_window.h"
#include "common/logging.h"

int main(int argc, char* argv[]) {
  QApplication app(argc, argv);

  LOG_INFO("Client application starting");

  camsurv::client::MainWindow window;
  window.show();

  return app.exec();
}
