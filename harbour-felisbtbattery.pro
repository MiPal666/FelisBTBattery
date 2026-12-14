TARGET = harbour-felisbtbattery

CONFIG += sailfishapp sailfishapp_i18n c++11
QT += core qml quick dbus

FELISBTBATTERY_BUILD_VERSION = $$VERSION
isEmpty(FELISBTBATTERY_BUILD_VERSION): FELISBTBATTERY_BUILD_VERSION = development
!isEmpty(VERSION):!isEmpty(RELEASE): FELISBTBATTERY_BUILD_VERSION = $${VERSION}-$${RELEASE}
DEFINES += APP_VERSION=\\\"$$FELISBTBATTERY_BUILD_VERSION\\\"

SOURCES += \
    src/main.cpp \
    src/bluetoothdevicemodel.cpp

HEADERS += \
    src/bluetoothdevicemodel.h

TRANSLATIONS += \
    translations/harbour-felisbtbattery-cs.ts

DISTFILES += \
    harbour-felisbtbattery.desktop \
    qml/harbour-felisbtbattery.qml \
    qml/pages/MainPage.qml \
    qml/pages/NoticePage.qml \
    qml/pages/AboutPage.qml \
    qml/cover/CoverPage.qml \
    rpm/harbour-felisbtbattery.spec \
    rpm/harbour-felisbtbattery.changes \
    backend/README.md \
    backend/Makefile \
    backend/src/felisbtbattery.c \
    backend/src/felisbtbattery.part1.inc \
    backend/src/felisbtbattery.part2.inc \
    backend/src/felisbtbattery.part3.inc \
    backend/src/felisbtbattery.part4.inc \
    backend/LICENSE.GPL-2.0 \
    backend/tests/test-make-dependencies.sh \
    backend/tests/test-pending-lifecycle.sh \
    backend/tests/test-device-identity.sh \
    backend/tests/test-rpm-scriptlets.sh \
    icons/86x86/harbour-felisbtbattery.png \
    icons/108x108/harbour-felisbtbattery.png \
    icons/128x128/harbour-felisbtbattery.png \
    icons/172x172/harbour-felisbtbattery.png \
    README.md \
    LICENSE

SAILFISHAPP_ICONS = 86x86 108x108 128x128 172x172
