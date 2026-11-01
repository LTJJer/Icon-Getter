# to-do:




# 项目配置
TARGET = "Icon Getter"

TEMPLATE = app



CONFIG += c++23 file_copies



QT = core gui widgets



# 源文件
HEADERS += \
    $$files(*.h) \
    $$files(*.hpp) \
    $$files(Libs/*.hpp, true)

SOURCES += \
    $$files(*.c) \
    $$files(*.cpp)

FORMS += \
    $$files(*.ui)

RESOURCES += \
    $$files(*.qrc)

OTHER_FILES += \
    $$files(Scripts/*.bat, true) \
    LICENSE \
    \ # README.md \
    # index.html



# 应用信息
# RC_ICONS = ./Resources/AppIcon/icon.ico

VERSION                  = 1.1.0
QMAKE_TARGET_COMPANY     = "LT_JJ"
QMAKE_TARGET_DESCRIPTION = $${TARGET}
QMAKE_TARGET_COPYRIGHT   = "Copyright (C) 2026 LT_JJ. Licensed under MIT."



# 环境配置
DLL_FILES = $$files($${PWD}/Libs/*.dll, true)

LIBS += \
    -lole32 -luuid -lgdi32 \
    $$DLL_FILES

DEFINES += \
    PROJECT_VERSION=\\\"$${VERSION}\\\"

CONFIG(debug, debug|release) {
    BUILD_TYPE = "Debug"
} else {
    BUILD_TYPE = "Release"
}

DESTDIR = $${PWD}/bin/$${BUILD_TYPE}

dlls.files = $$DLL_FILES
dlls.path = $${DESTDIR}
COPIES += dlls



# 部署
win32
{
    EXE_NAME = $${TARGET}.exe
    BUILD_EXE = $${DESTDIR}/$${EXE_NAME}

    DEPLOY_DIR = D:/$${TARGET}
    DEPLOY_EXE = $${DEPLOY_DIR}/$${EXE_NAME}

    WINDEPLOYQT = $$[QT_INSTALL_LIBEXECS]/windeployqt.exe

    BUILD_LICENSE = $${PWD}/LICENSE
    BUILD_README = $${PWD}/README.md



    # Args: <BUILD_EXE> <DEPLOY_EXE> <BUILD_README> <BUILD_LICENSE> <WINDEPLOYQT> <DEPLOY_ARGS> <CUSTOM_SCRIPT  > <DO_ARCHIVE>

    deploy.commands = \"E:\\Qt\\Tools\\deployScripts\\ApplicationDeploy_V3.bat\" \
                    \"$$system_path($${BUILD_EXE})\"          \  # BUILD_EXE
                    \"$$system_path($${DEPLOY_EXE})\"         \  # DEPLOY_EXE
                    \"$$system_path($${BUILD_README})\"       \  # BUILD_README
                    \"\"      \  # BUILD_LICENSE
                    \"$$system_path($${WINDEPLOYQT})\"        \  # WINDEPLOYQT
                    \"--no-translations --no-system-d3d-compiler --no-opengl-sw --no-svg --no-network --skip-plugin-types imageformats\" \  # DEPLOY_ARGS
                    \"$${PWD}\\Scripts\\CopyDepends.bat\" # CUSTOM_SCRIPT
                    \"1\" \  # DO_ARCHIVE

    QMAKE_EXTRA_TARGETS += deploy
}
