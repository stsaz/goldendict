TEMPLATE = app
TARGET = goldendict
VERSION = 1.5.1+git

system(echo $$VERSION > version.txt)

!CONFIG( verbose_build_output ) {
  !win32|*-msvc* {
    # Reduce build log verbosity except for MinGW builds (mingw-make cannot
    # execute "@echo ..." commands inserted by qmake).
    CONFIG += silent
  }
}

CONFIG( release, debug|release ) {
  DEFINES += NDEBUG NO_GD_DPRINTF
}

# DEPENDPATH += . generators
INCLUDEPATH += .

QT += core \
      gui \
      xml \
      network

contains(DEFINES, GD_SVG): QT += svg

greaterThan(QT_MAJOR_VERSION, 4) {
    # TODO: make Qt WebEngine the default for supported Qt versions once the Qt WebEngine
    # GoldenDict version works well enough. `CONFIG += use_qtwebkit` will override the default then.
    CONFIG( use_qtwebengine ) {
      # Qt 5.15.2 introduces API that facilitates porting to Qt 6, so requiring it can be useful.
      REQUIRED_QT_VERSION = 5.15.2
      !versionAtLeast( QT_VERSION, $${REQUIRED_QT_VERSION} ) {
        error( "Cannot use Qt version $${QT_VERSION}." \
               "The Qt WebEngine version of GoldenDict requires Qt $${REQUIRED_QT_VERSION} or newer." )
      }

      QT += quickwidgets \
            webchannel \
            webenginewidgets
      CONFIG += c++14
    } else {
      QT += webkitwidgets
      DEFINES += USE_QTWEBKIT
    }

    QT += widgets

} else {
    QT += webkit
    DEFINES += USE_QTWEBKIT
    CONFIG += help
}

QT += sql
CONFIG += exceptions \
    rtti \
    stl
OBJECTS_DIR = build
UI_DIR = build
MOC_DIR = build
RCC_DIR = build
LIBS += \
        -lz \
        -lbz2 \
        -llzo2

win32 {
    TARGET = GoldenDict

    win32-msvc* {
        VERSION = 1.5.1 # More complicated things cause errors during compilation under MSVC++
        DEFINES += __WIN32 _CRT_SECURE_NO_WARNINGS
        contains(QMAKE_TARGET.arch, x86_64) {
            DEFINES += NOMINMAX __WIN64
        }
        LIBS += -L$${PWD}/winlibs/lib/msvc
        QMAKE_CXXFLAGS += /wd4290 # silence the warning C4290: C++ exception specification ignored
        QMAKE_LFLAGS_RELEASE += /OPT:REF /OPT:ICF
        DEFINES += GD_NO_MANIFEST
        # QMAKE_CXXFLAGS_RELEASE += /GL # slows down the linking significantly
        LIBS += -lshell32 -luser32 -lsapi -lole32
        Debug: LIBS+= -lhunspelld
        Release: LIBS+= -lhunspell
        HUNSPELL_LIB = hunspell
    } else {
        CONFIG(gcc48) {
            x64 {
                LIBS += -L$${PWD}/winlibs/lib64-48
                QMAKE_CXXFLAGS += -m64
                QMAKE_CFLAGS += -m64
            } else {
                LIBS += -L$${PWD}/winlibs/lib32-48
            }
        } else {
            LIBS += -L$${PWD}/winlibs/lib
        }
        !x64:QMAKE_LFLAGS += -Wl,--large-address-aware

        isEmpty(HUNSPELL_LIB) {
          LIBS += -lhunspell-1.6.1
        } else {
          LIBS += -l$$HUNSPELL_LIB
        }
        QMAKE_CXXFLAGS += -Wextra -Wempty-body
    }

    LIBS += -liconv \
        -lwsock32 \
        -lpsapi \
        -lole32 \
        -loleaut32 \
        -ladvapi32 \
        -lcomdlg32

    RC_FILE = goldendict.rc
    INCLUDEPATH += winlibs/include

    # Enable console in Debug mode on Windows, with useful logging messages
    Debug:CONFIG += console

    Release:DEFINES += NO_CONSOLE

    gcc48:QMAKE_CXXFLAGS += -Wno-unused-local-typedefs

    CONFIG += zim_support

    !CONFIG( no_chinese_conversion_support ) {
        CONFIG += chinese_conversion_support
    }

    greaterThan(QT_MAJOR_VERSION, 4) {
      LIBS += -luxtheme
    }
}

unix:!mac {
  DEFINES += HAVE_X11
  # This is to keep symbols for backtraces
  QMAKE_CXXFLAGS += -rdynamic -Wno-unused-parameter
  QMAKE_LFLAGS += -rdynamic

    greaterThan(QT_MAJOR_VERSION, 4) {
      greaterThan(QT_MINOR_VERSION, 0) {
        QT += x11extras
      }
    }

    CONFIG += link_pkgconfig

    arm {
        LIBS += -liconv
    } else {
        LIBS += -lX11 -lXtst
    }

    # Install prefix: first try to use qmake's PREFIX variable,
    # then $PREFIX from system environment, and if both fails,
    # use the hardcoded /usr/local.
    PREFIX = $${PREFIX}
    isEmpty( PREFIX ):PREFIX = $$(PREFIX)
    isEmpty( PREFIX ):PREFIX = /usr/local
    message(Install Prefix is: $$PREFIX)

    DEFINES += PROGRAM_DATA_DIR=\\\"$$PREFIX/share/goldendict/\\\"
    target.path = $$PREFIX/bin/
    locale.path = $$PREFIX/share/goldendict/locale/
    locale.files = locale/*.qm
    INSTALLS += target \
        locale
    icons.path = $$PREFIX/share/pixmaps
    icons.files = redist/icons/*.*
    INSTALLS += icons
    desktops.path = $$PREFIX/share/applications
    desktops.files = redist/*.desktop
    INSTALLS += desktops
    metainfo.path = $$PREFIX/share/metainfo
    metainfo.files = redist/*.metainfo.xml
    INSTALLS += metainfo
    helps.path = $$PREFIX/share/goldendict/help/
    helps.files = help/*.qch
    INSTALLS += helps
}
freebsd {
    LIBS += -liconv -lexecinfo
}
mac {
    TARGET = GoldenDict
    # Uncomment this line to make a universal binary.
    # You will need to use Xcode 3 and Qt Carbon SDK
    # if you want the support for PowerPC and/or Mac OS X 10.4
    # CONFIG += x86 x86_64 ppc
    LIBS = -lz \
        -lbz2 \
        -liconv \
        -lvorbisfile \
        -lvorbis \
        -logg \
        -lhunspell-1.6.1 \
        -llzo2

    INCLUDEPATH = $${PWD}/maclibs/include
    LIBS += -L$${PWD}/maclibs/lib -framework AppKit -framework Carbon
    OBJECTIVE_SOURCES += lionsupport.mm \
                         machotkeywrapper.mm \
                         macmouseover.mm \
                         speechclient_mac.mm
    ICON = icons/macicon.icns
    QMAKE_INFO_PLIST = myInfo.plist
    QMAKE_POST_LINK = mkdir -p GoldenDict.app/Contents/Frameworks & \
                      cp -nR $${PWD}/maclibs/lib/ GoldenDict.app/Contents/Frameworks/ & \
                      mkdir -p GoldenDict.app/Contents/MacOS/locale & \
                      cp -R locale/*.qm GoldenDict.app/Contents/MacOS/locale/ & \
                      mkdir -p GoldenDict.app/Contents/MacOS/help & \
                      cp -R $${PWD}/help/*.qch GoldenDict.app/Contents/MacOS/help/

    CONFIG += zim_support
    !CONFIG( no_chinese_conversion_support ) {
        CONFIG += chinese_conversion_support
        CONFIG( x86 ) {
            QMAKE_POST_LINK += & mkdir -p GoldenDict.app/Contents/MacOS/opencc & \
                                 cp -R $${PWD}/opencc/*.json GoldenDict.app/Contents/MacOS/opencc/ & \
                                 cp -R $${PWD}/opencc/*.ocd GoldenDict.app/Contents/MacOS/opencc/
        } else {
            QMAKE_POST_LINK += & mkdir -p GoldenDict.app/Contents/MacOS/opencc & \
                                 cp -R $${PWD}/opencc/x64/*.json GoldenDict.app/Contents/MacOS/opencc/ & \
                                 cp -R $${PWD}/opencc/x64/*.ocd GoldenDict.app/Contents/MacOS/opencc/
        }
    }
}
DEFINES += PROGRAM_VERSION=\\\"$$VERSION\\\"

# Input
HEADERS += \
    about.hh \
    articleinspector.hh \
    article_maker.hh \
    article_netmgr.hh \
    article_urlschemehandler.hh \
    articleview.hh \
    articlewebpage.hh \
    articlewebview.hh \
    atomic_rename.hh \
    audioplayerfactory.hh \
    audioplayerinterface.hh \
    broken_xrecord.hh \
    config.hh \
    delegate.hh \
    dictheadwords.hh \
    dictinfo.hh \
    dictionarybar.hh \
    dictspanewidget.hh \
    editdictionaries.hh \
    externalaudioplayer.hh \
    externalviewer.hh \
    extlineedit.hh \
    favoritespanewidget.hh \
    gdappstyle.hh \
    gestures.hh \
    groupcombobox.hh \
    groups.hh \
    groups_widgets.hh \
    helpwindow.hh \
    history.hh \
    historypanewidget.hh \
    hotkeyedit.hh \
    hotkeywrapper.hh \
    inc_case_folding.hh \
    inc_diacritic_folding.hh \
    initializing.hh \
    instances.hh \
    keyboardstate.hh \
    loaddictionaries.hh \
    mainstatusbar.hh \
    maintabwidget.hh \
    mainwindow.hh \
    mouseover.hh \
    mruqmenu.hh \
    orderandprops.hh \
    parsecmdline.hh \
    preferences.hh \
    processwrapper.hh \
    scanpopup.hh \
    searchpanewidget.hh \
    sources.hh \
    square_label.hh \
    stylescombobox.hh \
    termination.hh \
    translatebox.hh \
    treeview.hh \
    webkit_or_webengine.hh \
    webmultimediadownload.hh \
    wordfinder.hh \
    wordlist.hh

SOURCES += \
    about.cc \
    articleinspector.cc \
    article_maker.cc \
    article_netmgr.cc \
    article_urlschemehandler.cc \
    articleview.cc \
    articlewebpage.cc \
    articlewebview.cc \
    atomic_rename.cc \
    audioplayerfactory.cc \
    broken_xrecord.cc \
    config.cc \
    delegate.cc \
    dictheadwords.cc \
    dictinfo.cc \
    dictionarybar.cc \
    editdictionaries.cc \
    externalaudioplayer.cc \
    externalviewer.cc \
    extlineedit.cc \
    favoritespanewidget.cc \
    gdappstyle.cc \
    gestures.cc \
    groupcombobox.cc \
    groups.cc \
    groups_widgets.cc \
    history.cc \
    historypanewidget.cc \
    hotkeyedit.cc \
    hotkeywrapper.cc \
    initializing.cc \
    instances.cc \
    keyboardstate.cc \
    loaddictionaries.cc \
    main.cc \
    mainstatusbar.cc \
    maintabwidget.cc \
    mainwindow.cc \
    mouseover.cc \
    mruqmenu.cc \
    orderandprops.cc \
    parsecmdline.cc \
    preferences.cc \
    processwrapper.cc \
    scanpopup.cc \
    sources.cc \
    stylescombobox.cc \
    termination.cc \
    translatebox.cc \
    treeview.cc \
    wordfinder.cc \
    wordlist.cc

FORMS += \
    res/about.ui \
    res/articleview.ui \
    res/authentication.ui \
    res/dictgroupwidget.ui \
    res/dictheadwords.ui \
    res/dictinfo.ui \
    res/editdictionaries.ui \
    res/fulltextsearch.ui \
    res/groups.ui \
    res/initializing.ui \
    res/mainwindow.ui \
    res/orderandprops.ui \
    res/preferences.ui \
    res/scanpopup.ui \
    res/sources.ui

include(dict/qmake.pri)

win32 {
    FORMS   += res/texttospeechsource.ui
    SOURCES += mouseover_win32/ThTypes.c \
               wordbyauto.cc \
               guids.c \
               x64.cc \
               speechclient_win.cc \
               texttospeechsource.cc \
               speechhlp.cc
    HEADERS += mouseover_win32/ThTypes.h \
               wordbyauto.hh \
               uiauto.hh \
               x64.hh \
               texttospeechsource.hh \
               sapi.hh \
               sphelper.hh \
               speechclient.hh \
               speechhlp.hh \
               hotkeys.h
}

mac {
    HEADERS += macmouseover.hh \
               texttospeechsource.hh \
               speechclient.hh
    FORMS   += res/texttospeechsource.ui
    SOURCES += texttospeechsource.cc
}

unix:!mac {
    HEADERS += scanflag.hh
    FORMS   += res/scanflag.ui
    SOURCES += scanflag.cc
}

RESOURCES += res/resources.qrc \
    res/scripts/scripts.qrc \
    res/flags.qrc
TRANSLATIONS += locale/ru_RU.ts \
    locale/zh_CN.ts \
    locale/cs_CZ.ts \
    locale/de_DE.ts \
    locale/el_GR.ts \
    locale/hu_HU.ts \
    locale/bg_BG.ts \
    locale/ar_SA.ts \
    locale/lt_LT.ts \
    locale/uk_UA.ts \
    locale/vi_VN.ts \
    locale/it_IT.ts \
    locale/pl_PL.ts \
    locale/ja_JP.ts \
    locale/zh_TW.ts \
    locale/sq_AL.ts \
    locale/pt_BR.ts \
    locale/es_AR.ts \
    locale/es_BO.ts \
    locale/es_ES.ts \
    locale/ca_CT.ts \
    locale/sk_SK.ts \
    locale/tr_TR.ts \
    locale/qu_WI.ts \
    locale/tg_TJ.ts \
    locale/ay_WI.ts \
    locale/be_BY.ts \
    locale/be_BY@latin.ts \
    locale/fr_FR.ts \
    locale/ko_KR.ts \
    locale/nl_NL.ts \
    locale/sr_SR.ts \
    locale/sv_SE.ts \
    locale/tk_TM.ts \
    locale/fa_IR.ts \
    locale/mk_MK.ts \
    locale/eo_EO.ts \
    locale/fi_FI.ts \
    locale/jb_JB.ts \
    locale/hi_IN.ts \
    locale/ie_001.ts

# This makes qmake generate translations

win32:# Windows doesn't seem to have *-qt4 symlinks
isEmpty(QMAKE_LRELEASE):QMAKE_LRELEASE = $$[QT_INSTALL_BINS]/lrelease
isEmpty(QMAKE_LRELEASE):QMAKE_LRELEASE = $$[QT_INSTALL_BINS]/lrelease-qt4

# The *.qm files might not exist when qmake is run for the first time,
# causing the standard install rule to be ignored, and no translations
# will be installed. With this, we create the qm files during qmake run.
!win32 {
  system($${QMAKE_LRELEASE} -silent $${_PRO_FILE_} 2> /dev/null)
}

updateqm.input = TRANSLATIONS
updateqm.output = locale/${QMAKE_FILE_BASE}.qm
updateqm.commands = $$QMAKE_LRELEASE \
    ${QMAKE_FILE_IN} \
    -qm \
    ${QMAKE_FILE_OUT}
updateqm.CONFIG += no_link
QMAKE_EXTRA_COMPILERS += updateqm
TS_OUT = $$TRANSLATIONS
TS_OUT ~= s/.ts/.qm/g
PRE_TARGETDEPS += $$TS_OUT

contains(CONFIG, debug_info) {
    QMAKE_CFLAGS += -g
    QMAKE_CXXFLAGS += -g
}

contains(CONFIG, use_lto) {
    QMAKE_CFLAGS += -flto
    QMAKE_CXXFLAGS += -flto
}

include( qtsingleapplication/src/qtsingleapplication.pri )

