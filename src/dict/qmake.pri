
HEADERS += \
    dict/aard.hh \
    dict/belarusiantranslit.hh \
    dict/bgl.hh \
    dict/bgl_babylon.hh \
    dict/dictdfiles.hh \
    dict/dictserver.hh \
    dict/dsl.hh \
    dict/dsl_details.hh \
    dict/forvo.hh \
    dict/german.hh \
    dict/gls.hh \
    dict/greektranslit.hh \
    dict/hunspell.hh \
    dict/lsa.hh \
    dict/mdictparser.hh \
    dict/mdx.hh \
    dict/mediawiki.hh \
    dict/programs.hh \
    dict/ripemd.hh \
    dict/romaji.hh \
    dict/russiantranslit.hh \
    dict/sdict.hh \
    dict/slob.hh \
    dict/sounddir.hh \
    dict/stardict.hh \
    dict/voiceengines.hh \
    dict/website.hh \
    dict/xdxf.hh \
    dict/xdxf2html.hh \
    dict/zim.hh \
    dict/zipsounds.hh

HEADERS += \
    dict/base/audiolink.hh \
    dict/base/btreeidx.hh \
    dict/base/categorized_logging.hh \
    dict/base/chunkedstorage.hh \
    dict/base/country.hh \
    dict/base/cpp_features.hh \
    dict/base/decompress.hh \
    dict/base/dictionary.hh \
    dict/base/dictzip.h \
    dict/base/ex.hh \
    dict/base/file.hh \
    dict/base/filetype.hh \
    dict/base/folding.hh \
    dict/base/fsencoding.hh \
    dict/base/ftshelpers.hh \
    dict/base/fulltextsearch.hh \
    dict/base/gddebug.hh \
    dict/base/htmlescape.cc \
    dict/base/iconv.hh \
    dict/base/indexedzip.hh \
    dict/base/langcoder.hh \
    dict/base/language.hh \
    dict/base/mutex.hh \
    dict/base/qt4x5.hh \
    dict/base/splitfile.hh \
    dict/base/sptr.hh \
    dict/base/tiff.hh \
    dict/base/transliteration.hh \
    dict/base/ufile.hh \
    dict/base/utf8.hh \
    dict/base/wildcard.hh \
    dict/base/wstring.hh \
    dict/base/wstring_qt.hh \
    dict/base/xdxf2html.hh \
    dict/base/zipfile.hh

SOURCES += \
    dict/base/audiolink.cc \
    dict/base/btreeidx.cc \
    dict/base/chunkedstorage.cc \
    dict/base/country.cc \
    dict/base/dictionary.cc \
    dict/base/file.cc \
    dict/base/filetype.cc \
    dict/base/folding.cc \
    dict/base/fsencoding.cc \
    dict/base/ftshelpers.cc \
    dict/base/fulltextsearch.cc \
    dict/base/gddebug.cc \
    dict/base/htmlescape.cc \
    dict/base/iconv.cc \
    dict/base/indexedzip.cc \
    dict/base/langcoder.cc \
    dict/base/language.cc \
    dict/base/mutex.cc \
    dict/base/splitfile.cc \
    dict/base/tiff.cc \
    dict/base/ufile.cc \
    dict/base/utf8.cc \
    dict/base/wildcard.cc \
    dict/base/wstring.cc \
    dict/base/wstring_qt.cc \
    dict/base/zipfile.cc


!contains(CONFIG, no_dict_formats) {
    DEFINES += \
        GD_DICT_AARD \
        GD_DICT_BGL \
        GD_DICT_DICTDFILES \
        GD_DICT_DSL \
        GD_DICT_GLS \
        GD_DICT_LSA \
        GD_DICT_MDX \
        GD_DICT_SDICT \
        GD_DICT_SLOB \
        GD_DICT_STARDICT \
        GD_DICT_XDXF \
        GD_DICT_ZIM \
        GD_DICT_ZIPSOUNDS \
        \
        GD_DICT_HUNSPELL \
        GD_DICT_SOUNDDIR \
        \
        GD_DICT_BELARUSIANTRANSLIT \
        GD_DICT_GERMANTRANSLIT \
        GD_DICT_GREEKTRANSLIT \
        GD_DICT_ROMAJI \
        GD_DICT_RUSSIANTRANSLIT \
        \
        GD_DICT_DICTSERVER \
        GD_DICT_FORVO \
        GD_DICT_MEDIAWIKI \
        GD_DICT_PROGRAMS \
        GD_DICT_VOICEENGINES \
        GD_DICT_WEBSITE
}

contains(DEFINES, GD_DICT_AARD) {
    SOURCES += dict/aard.cc
    CONFIG += decompress
}
contains(DEFINES, GD_DICT_BGL) {
    SOURCES += dict/bgl.cc \
                dict/bgl_babylon.cc
}
contains(DEFINES, GD_DICT_DICTDFILES) {
    SOURCES += dict/dictdfiles.cc
    CONFIG += dictzip
}
contains(DEFINES, GD_DICT_DSL) {
    SOURCES += dict/dsl.cc \
                dict/dsl_details.cc
    CONFIG += dictzip
}
contains(DEFINES, GD_DICT_GLS) {
    SOURCES += dict/gls.cc
    CONFIG += dictzip
}
contains(DEFINES, GD_DICT_LSA) {
    SOURCES += dict/lsa.cc
}
contains(DEFINES, GD_DICT_MDX) {
    SOURCES += dict/mdx.cc \
                dict/mdictparser.cc \
                dict/ripemd.cc
    CONFIG += decompress
}
contains(DEFINES, GD_DICT_SDICT) {
    SOURCES += dict/sdict.cc
    CONFIG += decompress
}
contains(DEFINES, GD_DICT_SLOB) {
    SOURCES += dict/slob.cc
    CONFIG += decompress
}
contains(DEFINES, GD_DICT_STARDICT) {
    SOURCES += dict/stardict.cc
    CONFIG += xdxf2html dictzip
}
contains(DEFINES, GD_DICT_XDXF) {
    SOURCES += dict/xdxf.cc
    CONFIG += xdxf2html dictzip
}
contains(DEFINES, GD_DICT_ZIM) {
    SOURCES += dict/zim.cc
    CONFIG += decompress
}
contains(DEFINES, GD_DICT_ZIPSOUNDS) {
    SOURCES += dict/zipsounds.cc
}

contains(CONFIG, decompress): SOURCES += dict/base/decompress.cc
contains(CONFIG, dictzip): SOURCES += dict/base/dictzip.c
contains(CONFIG, xdxf2html): SOURCES += dict/base/xdxf2html.cc

contains(DEFINES, GD_DICT_HUNSPELL) {
    SOURCES += dict/hunspell.cc
    unix:!mac {
        PKGCONFIG += hunspell
    }
}
contains(DEFINES, GD_DICT_SOUNDDIR) {
    SOURCES += dict/sounddir.cc
}

contains(DEFINES, GD_DICT_BELARUSIANTRANSLIT) {
    SOURCES += dict/belarusiantranslit.cc
    CONFIG += translit
}
contains(DEFINES, GD_DICT_GERMANTRANSLIT) {
    SOURCES += dict/german.cc
    CONFIG += translit
}
contains(DEFINES, GD_DICT_GREEKTRANSLIT) {
    SOURCES += dict/greektranslit.cc
    CONFIG += translit
}
contains(DEFINES, GD_DICT_ROMAJI) {
    SOURCES += dict/romaji.cc
    CONFIG += translit
}
contains(DEFINES, GD_DICT_RUSSIANTRANSLIT) {
    SOURCES += dict/russiantranslit.cc
    CONFIG += translit
}

contains(DEFINES, GD_DICT_DICTSERVER):         SOURCES += dict/dictserver.cc
contains(DEFINES, GD_DICT_FORVO):              SOURCES += dict/forvo.cc
contains(DEFINES, GD_DICT_MEDIAWIKI):          SOURCES += dict/mediawiki.cc
contains(DEFINES, GD_DICT_PROGRAMS):           SOURCES += dict/programs.cc
contains(DEFINES, GD_DICT_VOICEENGINES):       SOURCES += dict/voiceengines.cc
contains(DEFINES, GD_DICT_WEBSITE):            SOURCES += dict/website.cc


CONFIG( zim_support ) {
  DEFINES += MAKE_ZIM_SUPPORT
  LIBS += -llzma -lzstd
}

!CONFIG( no_extra_tiff_handler ) {
  DEFINES += MAKE_EXTRA_TIFF_HANDLER
  LIBS += -ltiff
}

CONFIG( no_epwing_support ) {
  DEFINES += NO_EPWING_SUPPORT
}

!CONFIG( no_epwing_support ) {
  HEADERS += dict/epwing.hh \
             dict/epwing_book.hh \
             dict/epwing_charmap.hh
  SOURCES += dict/epwing.cc \
             dict/epwing_book.cc \
             dict/epwing_charmap.cc
  LIBS += -leb
}

CONFIG( chinese_conversion_support ) {
  DEFINES += MAKE_CHINESE_CONVERSION_SUPPORT
  FORMS   += res/chineseconversion.ui
  HEADERS += dict/chinese.hh \
             dict/chineseconversion.hh
  SOURCES += dict/chinese.cc \
             dict/chineseconversion.cc
  CONFIG += translit
  win32-msvc* {
    Debug:   LIBS += -lopenccd
    Release: LIBS += -lopencc
  } else {
    mac {
      LIBS += -lopencc.2
    } else {
      LIBS += -lopencc
    }
  }
}

contains(CONFIG, translit): SOURCES += dict/base/transliteration.cc

CONFIG( old_hunspell ) {
  DEFINES += OLD_HUNSPELL_INTERFACE
}


QMAKE_CFLAGS += -Idict -Idict/base
QMAKE_CXXFLAGS += -Idict -Idict/base
