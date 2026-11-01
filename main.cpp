#include "Libs/Icon Getter Lib/icongetterlib3.hpp"

#include <QApplication>
#include <QFileIconProvider>
#include <QPixmap>
#include <QRegularExpression>
#include <QPainter>
#include <QStandardPaths>
#include <QDir>
#include <QInputDialog>
#include <QMessageBox>
#include <QImageReader>
#include <QSettings>

#include <windows.h>
#include <shobjidl.h>
#include <objbase.h>
#include <shlguid.h>
#include <shellapi.h>
#include <commctrl.h>
#include <shellapi.h>
#include <shlobj.h>



int main(int argc, char *argv[])
{
    QApplication::setStyle("fusion");

    if (argc < 2) return 0;

    QApplication app(argc, argv);

    const QStringList args = QApplication::arguments();

    QApplication::setOrganizationName("Icon Getter");
    QApplication::setApplicationName("Icon Getter");



    QSettings settings;
    if (args[1].toLower() == "-dir")
    {
        if (args.size() < 3) settings.remove("Output Dir");
        else settings.setValue("Output Dir", args.mid(2).join(" "));
        return 0;
    }

    const QString outputDir = settings.value("Output Dir", QStandardPaths::writableLocation(QStandardPaths::DesktopLocation)).toString();

    for (const QString &path : args.mid(1))
    {
        IconGetterLib::getIcon(path,
                               [&path]()
                               {
                                   return QMessageBox::question(nullptr, "Icon Getter", path + "\n识别为快捷方式，是否解析此快捷方式？") == QMessageBox::Yes;
                               }
                               ,
                               [&path]()
                               {
                                   return QMessageBox::question(nullptr, "Icon Getter", path + "\n识别为 SteamURL，是否解析此 URL 指向的图标？") == QMessageBox::Yes;
                               }
                               ).save(QDir(outputDir).filePath(QFileInfo(path).completeBaseName()) + ".png", "PNG");
    }

    return 0;
}
