# GoldenDict builder wrapper

SRC := src
OS := linux
CPU := amd64
APPDIR := _$(OS)-$(CPU)
INST_DIR := goldendict-slim

default: app

$(SRC)/Makefile: $(SRC)/goldendict.pro
	cd $(SRC) && \
	 qmake \
	 "CONFIG+=verbose_build_output" \
	 "CONFIG+=use_qtwebengine" \
	 "CONFIG+=no_ffmpeg_player" \
	 "CONFIG+=no_qtmultimedia_player" \
	 "CONFIG+=no_extra_tiff_handler" \
	 "CONFIG+=no_chinese_conversion_support" \
	 "CONFIG+=no_epwing_support" \
	 goldendict.pro

build: $(SRC)/Makefile
	$(MAKE) -C $(SRC)
	strip $(SRC)/goldendict

$(SRC)/goldendict.debug: $(SRC)/goldendict
	objcopy --only-keep-debug $< $@
	strip $<
	objcopy --add-gnu-debuglink=$@ $<
	touch $@

app: build
	mkdir -p $(APPDIR)
	mkdir -p $(APPDIR)/$(INST_DIR)
	cp -aru $(SRC)/goldendict \
	 $(SRC)/redist/icons \
	 $(SRC)/redist/org.goldendict.GoldenDict.desktop \
	 $(APPDIR)/$(INST_DIR)

PKG_VER := test
PKG_CMD := tar -c --owner=0 --group=0 --numeric-owner --zstd -f
package:
	cd $(APPDIR) && \
	 $(PKG_CMD) goldendict-slim-$(PKG_VER)-$(OS)-$(CPU).tar.zst \
	 $(INST_DIR)
