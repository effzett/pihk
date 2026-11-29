#-------------------------------------------------
#
# Project created by QtCreator 2016-06-16T22:36:00
#
#-------------------------------------------------

QT       += core gui

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

TARGET = PIHK
TEMPLATE = app
CONFIG += app_bundle

SOURCES += main.cpp\
        about.cpp \
        ihk.cpp \
        lizenz.cpp \
        mainwindow.cpp \
        preferences.cpp \
        prefs.cpp \
        regularien.cpp \
        treeitem.cpp \
        treemodel.cpp

HEADERS  += mainwindow.h \
    about.h \
    app.h \
    ihk.h \
    lizenz.h \
    mypihk.h \
    preferences.h \
    prefs.h \
    regularien.h \
    treeitem.h \
    treemodel.h

# Plattformabhaengige Oberflaeche (qmake-Scopes; "#ifdef" waere in qmake nur ein Kommentar)
macx {
    FORMS += mainwindow.ui
} else:win32 {
    FORMS += mainwindowwin.ui
} else {
    error("System not supported!")
}

FORMS *= about.ui \
    lizenz.ui \
    preferences.ui \
    regularien.ui \
    ihk.ui

macx {
    ICON = myLogoPIHK3a.icns
    QMAKE_TARGET_BUNDLE_PREFIX = de.zenmeister
    # Workaround Qt/__yield mit macOS-26-SDK, siehe macos_compat.h
    QMAKE_CXXFLAGS += -include $$PWD/macos_compat.h
    HEADERS += macos_compat.h
    # Qt warnt sonst, weil es nur mit SDK 15 getestet ist
    CONFIG += sdk_no_version_check
    # Apple hat das AGL-Framework aus dem macOS-26-SDK entfernt; Qt 6.8 linkt
    # es aber noch mit ("ld: framework 'AGL' not found"). PIHK braucht es nicht.
    # 1) aus der OpenGL-Konfiguration (mkspecs/common/mac.conf):
    QMAKE_LIBS_OPENGL = -framework OpenGL
    QMAKE_INCDIR_OPENGL =
    # 2) aus QtGui.prl: die .prl-Abhaengigkeiten werden nur fuer statisches Qt
    #    gebraucht; das dynamische Qt laedt AppKit, Metal usw. selbst.
    CONFIG -= link_prl
}
win32 {
    RC_ICONS = myLogoPIHK3a.ico
    QMAKE_TARGET_COMPANY = zenmeister
    QMAKE_TARGET_PRODUCT = PIHK
    QMAKE_TARGET_DESCRIPTION = "Berechnungsprogramm fuer IHK-Pruefungen"
}

# Versionsnummer: wird vom Build (GitHub Actions) per "qmake VERSION=x.y.z" gesetzt.
# Fallback: Wert aus app.h lesen.
isEmpty(VERSION) {
    APP_H = $$cat($$PWD/app.h, lines)
    for(line, APP_H) {
        contains(line, ".*APP_VERSION.*") {
            VERSION = $$replace(line, ".*\"([0-9.]+)\".*", "\\1")
        }
    }
}
message("PIHK Version: $$VERSION")

RESOURCES += \
    resourcen.qrc
    
