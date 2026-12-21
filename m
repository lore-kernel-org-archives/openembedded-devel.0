Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.53860.1797871188111217508
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:39:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=bg26hcbT;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.50, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so33885125e9.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797871186; x=1798475986; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6OPgpjhKS+ikzb6aoam1T6jNheqApcIuQ+cv8EfsSeY=;
        b=bg26hcbTB5hzug8vbhbSgm/v0scSqioLnrID7nI2oQlv0mn93k+hoO3TEiI09U/BFq
         Y1WUQhFVTmJlAcr+9Ul/Nutpf6xgzgtak/+jPxcLSxi+Me0+DIkVFx+P8k3KTOHQpyK+
         OP3xyxx2f1j5pX6pdW8YRAC33+EWUqrpe/L/I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871186; x=1798475986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6OPgpjhKS+ikzb6aoam1T6jNheqApcIuQ+cv8EfsSeY=;
        b=EG7YBgd1lkgSuTvp1XTb1Gi3PlBA25UPt0tk/sXoQjgGzdSKSQmPkqhEOFxxmvUAa+
         G/mtsoWy2uKjvMOq6Qhs2799JlXhPAw2OQ/ucLNgIiltvSEFFT/9f2t6utrzXTYfYJ9z
         eCr4/E+OJsNRf18xGZpl8nmeu2HzA6XRcoiBoIdNonQBUyT2zSpfCLCqLIxMS16n26r4
         865+b+QaODPn4QUqFSU7QtVtSJD+wtbvpnGNy9V0HwIBnIwQboqZqU5E1RReWYqhi0C2
         rDvJMAAcIrOZt1BnjIcBKN37UnhpWjzI6QUyJttfiVwPYN7lAE+KZnF6hvb0y4/v+cxd
         aGxQ==
X-Gm-Message-State: AB4q+uFGx3IbdwfvvgbmCczADyNiTJXniOZ1zZ5bcMIu3OPWD/YsT88G
	DBsIFRjT97TXv+fmWZOQu+xGYn5AmtkeNYvw7BYw3eqdA21jRc17RlTvBx8akYTPiO9FbG+BjYI
	IIc5Tj+Q=
X-Gm-Gg: AZFdTZfuoolZWfw3+L+hadtvQll7BMVxafAfey3EOhIC16814qw9XY/6GT8xgusJP76
	vWpfrEZ8qdO52b7QDrQG6+oCU7YHHp1d0q7H+7M08EiR07Lh7CCQ6JoghWl7vM+A8nUkmJ/Yxou
	JIQyEfNRxm5c1eDO6KpP5rMkONw2cgqypDa5j8uNbN8pok4fB85utGvrVc3LeeXLe/BWWlLJEZK
	D4xYoogEfk7SNS/9vPzSW2R2EChqEonO45ngFT0k5yToUut0fz4sFQoKpTklpgAFZGiViaKtdJA
	/uaDdTQJLS8fyaoCUFG1rr7VRYLwovRJRkzq4cUR+fo60wqGE+ejQRJX+15jPlWzyyFYGflNent
	9b7hPbgNK7wBgQubf47tNwfqtZAAfKPuj2NwXO2cjwhEyw//YTLRoeA8WTwxsOxk6VDlP6gANtk
	+8JJkn4Gv6XHenRZ5TX95kYSw2j7c5p4rI4mdBpXkAYlAqka0TQkyYHcNL6FbDcyiypPeVhEbeX
	5iA3/V2DjR+BmZseiMFkff3iy3JYtxYmYdsYYDrwllBrrhfTau3e9okQs3SQYD3F0cs1uMlCc6A
	YsFLgrdehZfILAH69KUD9GEneUAlDV5mAf+LmjFHjywi2mL2VFRx/dKmCbBBmX9WLqGPL/GCBbe
	J7A==
X-Received: by 2002:a05:600c:800c:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdb28c27b8mr119125815e9.20.1797871185965;
        Mon, 21 Dec 2026 08:39:45 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5f8e:b058:c86:3e2f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm115636105e9.10.2026.12.21.08.39.44
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:39:44 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 5/7] meta-oe: Use booleans for boolean variables
Date: Mon, 21 Dec 2026 16:39:37 +0000
Message-ID: <20261221163939.1258362-5-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221163939.1258362-1-richard.purdie@linuxfoundation.org>
References: <20261221163939.1258362-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 16:39:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134794
Content-Type: text/plain; charset="utf-8"

ALLOW_EMPTY, DEBIAN_NOAUTONAME, INHIBIT_PACKAGE_STRIP,
INHIBIT_UPDATERCD_BBCLASS, ENABLE_VERSION_MISMATCH_CHECK and
DEBUG_VERSION_MISMATCH_CHECK are read with bb.utils.to_boolean(), so
convert to use True/False values.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-oe/classes/check-version-mismatch.bbclass         |  4 ++--
 .../meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb  |  2 +-
 .../libhugetlbfs/libhugetlbfs_2.24.bb                  |  2 +-
 meta-oe/recipes-bsp/lm_sensors/lmsensors_3.6.2.bb      |  2 +-
 meta-oe/recipes-bsp/nvme-cli/nvme-cli_3.3.bb           |  2 +-
 meta-oe/recipes-bsp/pointercal/pointercal_0.0.bb       |  2 +-
 meta-oe/recipes-connectivity/obex/openobex_1.7.2.bb    |  2 +-
 meta-oe/recipes-connectivity/thrift/thrift_0.25.0.bb   |  2 +-
 meta-oe/recipes-connectivity/zeromq/cppzmq_4.11.0.bb   |  2 +-
 .../recipes-core/opencl/opencl-headers_2026.05.29.bb   |  2 +-
 meta-oe/recipes-dbs/influxdb/libflux_0.200.0.bb        |  2 +-
 meta-oe/recipes-dbs/mysql/mariadb.inc                  |  4 ++--
 .../abseil-cpp/abseil-cpp_20260817.0.bb                |  2 +-
 meta-oe/recipes-devtools/geany/geany-plugins_2.0.bb    |  2 +-
 .../microsoft-gsl/microsoft-gsl_5.0.1.bb               |  2 +-
 .../nlohmann-json/nlohmann-json_3.12.0.bb              |  2 +-
 meta-oe/recipes-devtools/php/php_8.6.1.bb              |  2 +-
 meta-oe/recipes-devtools/rapidjson/rapidjson_git.bb    |  2 +-
 meta-oe/recipes-devtools/tclap/tclap_1.6.0.bb          |  2 +-
 meta-oe/recipes-devtools/uw-imap/uw-imap_2007f.bb      |  2 +-
 meta-oe/recipes-extended/7zip/bit7z_4.1.0.bb           |  2 +-
 meta-oe/recipes-extended/etcd/etcd_3.5.7.bb            |  2 +-
 meta-oe/recipes-graphics/aml/aml_1.0.0.bb              |  2 +-
 meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.4.bb      |  2 +-
 .../recipes-graphics/tesseract/tesseract-lang_4.1.0.bb |  2 +-
 meta-oe/recipes-graphics/tslib/tslib_1.24.bb           |  8 ++++----
 .../whisper-cpp/whisper-cpp_1.9.6.bb                   | 10 +++++-----
 .../whisper-cpp/whisper-models_20241029.bb             |  2 +-
 .../whisper-cpp/whisper-vad-models_20251117.bb         |  2 +-
 meta-oe/recipes-navigation/geos/geos_3.15.1.bb         |  2 +-
 .../recipes-navigation/gpsd/gpsd-machine-conf_1.0.bb   |  2 +-
 meta-oe/recipes-support/asio/asio_1.38.2.bb            |  2 +-
 meta-oe/recipes-support/boost-sml/boost-sml_1.2.0.bb   |  2 +-
 meta-oe/recipes-support/fuse/fuse3_3.18.3.bb           |  4 ++--
 meta-oe/recipes-support/glaze/glaze_9.1.0.bb           |  2 +-
 meta-oe/recipes-support/libcereal/libcereal_1.3.2.bb   |  2 +-
 meta-oe/recipes-support/libusbgx/libusbgx_git.bb       |  2 +-
 meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb   |  8 ++++----
 .../recipes-support/media-types/media-types_14.0.0.bb  |  2 +-
 .../memory-control-config/memory-control-config_1.0.bb |  2 +-
 meta-oe/recipes-support/opencv/opencv4_4.14.0.bb       |  2 +-
 meta-oe/recipes-support/opencv/opencv_5.1.0.bb         |  6 +++---
 meta-oe/recipes-support/openldap/openldap_2.7.2.bb     |  2 +-
 meta-oe/recipes-support/poco/poco_1.15.4.bb            |  6 +++---
 meta-oe/recipes-test/googletest/googletest_1.18.0.bb   |  4 ++--
 45 files changed, 63 insertions(+), 63 deletions(-)

diff --git a/meta-oe/classes/check-version-mismatch.bbclass b/meta-oe/classes/check-version-mismatch.bbclass
index f735280d7a..7d0e36d060 100644
--- a/meta-oe/classes/check-version-mismatch.bbclass
+++ b/meta-oe/classes/check-version-mismatch.bbclass
@@ -1,8 +1,8 @@
 QEMU_OPTIONS = "-r ${OLDEST_KERNEL} ${@d.getVar("QEMU_EXTRAOPTIONS:tune-%s" % d.getVar('TUNE_PKGARCH')) or ""}"
 QEMU_OPTIONS[vardeps] += "QEMU_EXTRAOPTIONS:tune-${TUNE_PKGARCH}"
 
-ENABLE_VERSION_MISMATCH_CHECK ?= "${@'1' if bb.utils.contains('MACHINE_FEATURES', 'qemu-usermode', True, False, d) else '0'}"
-DEBUG_VERSION_MISMATCH_CHECK ?= "1"
+ENABLE_VERSION_MISMATCH_CHECK ?= "${@'True' if bb.utils.contains('MACHINE_FEATURES', 'qemu-usermode', True, False, d) else 'False'}"
+DEBUG_VERSION_MISMATCH_CHECK ?= True
 CHECK_VERSION_PV ?= ""
 
 DEPENDS:append:class-target = "${@' qemu-native' if bb.utils.to_boolean(d.getVar('ENABLE_VERSION_MISMATCH_CHECK')) else ''}"
diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
index db9a4a81ae..4d4251b10b 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
@@ -56,7 +56,7 @@ EXTRA_OECMAKE = " \
 EXTRA_OECMAKE += "-DTEST_ASSET_DIR=${PTEST_PATH}/tests/cc"
 
 # Avoid stripping debuginfo.so to fix some tests.
-INHIBIT_PACKAGE_STRIP = "1"
+INHIBIT_PACKAGE_STRIP = True
 INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
 do_install:append() {
diff --git a/meta-oe/recipes-benchmark/libhugetlbfs/libhugetlbfs_2.24.bb b/meta-oe/recipes-benchmark/libhugetlbfs/libhugetlbfs_2.24.bb
index adf7d15cb2..fe49db276b 100644
--- a/meta-oe/recipes-benchmark/libhugetlbfs/libhugetlbfs_2.24.bb
+++ b/meta-oe/recipes-benchmark/libhugetlbfs/libhugetlbfs_2.24.bb
@@ -80,5 +80,5 @@ FILES:${PN}-tests += "${libdir}/libhugetlbfs/tests"
 
 INSANE_SKIP:${PN} = "dev-so"
 
-INHIBIT_PACKAGE_STRIP = "1"
+INHIBIT_PACKAGE_STRIP = True
 INHIBIT_PACKAGE_DEBUG_SPLIT = True
diff --git a/meta-oe/recipes-bsp/lm_sensors/lmsensors_3.6.2.bb b/meta-oe/recipes-bsp/lm_sensors/lmsensors_3.6.2.bb
index 2b6629ffe0..56b3a6c4c7 100644
--- a/meta-oe/recipes-bsp/lm_sensors/lmsensors_3.6.2.bb
+++ b/meta-oe/recipes-bsp/lm_sensors/lmsensors_3.6.2.bb
@@ -91,7 +91,7 @@ do_install() {
 
 RPROVIDES:${PN}-dbg += "${PN}-libsensors-dbg ${PN}-sensors-dbg ${PN}-sensord-dbg ${PN}-isatools-dbg"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 RDEPENDS:${PN} += " \
     ${PN}-libsensors \
     ${PN}-sensors \
diff --git a/meta-oe/recipes-bsp/nvme-cli/nvme-cli_3.3.bb b/meta-oe/recipes-bsp/nvme-cli/nvme-cli_3.3.bb
index 7944806d87..678118ea33 100644
--- a/meta-oe/recipes-bsp/nvme-cli/nvme-cli_3.3.bb
+++ b/meta-oe/recipes-bsp/nvme-cli/nvme-cli_3.3.bb
@@ -48,6 +48,6 @@ FILES:${PN} += "${systemd_system_unitdir} ${nonarch_libdir}/NetworkManager ${non
 FILES:${PN}-dbg += "${libdir}/${BPN}/*/plugins/.debug"
 FILES:${PN}-dracut = "${nonarch_libdir}/dracut/dracut.conf.d"
 FILES:${PN}-zsh-completion = "${datadir}/zsh/site-functions"
-ALLOW_EMPTY:${PN}-user = "1"
+ALLOW_EMPTY:${PN}-user = True
 
 RDEPENDS:${PN}-user = "util-linux-uuidgen"
diff --git a/meta-oe/recipes-bsp/pointercal/pointercal_0.0.bb b/meta-oe/recipes-bsp/pointercal/pointercal_0.0.bb
index 721b6dbfcc..85c8755af9 100644
--- a/meta-oe/recipes-bsp/pointercal/pointercal_0.0.bb
+++ b/meta-oe/recipes-bsp/pointercal/pointercal_0.0.bb
@@ -17,7 +17,7 @@ do_install() {
     fi
 }
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 INHIBIT_DEFAULT_DEPS = True
 
diff --git a/meta-oe/recipes-connectivity/obex/openobex_1.7.2.bb b/meta-oe/recipes-connectivity/obex/openobex_1.7.2.bb
index 1c66054d53..c80f5363bd 100644
--- a/meta-oe/recipes-connectivity/obex/openobex_1.7.2.bb
+++ b/meta-oe/recipes-connectivity/obex/openobex_1.7.2.bb
@@ -36,6 +36,6 @@ PACKAGES =+ "openobex-apps"
 FILES:${PN}-apps = "${bindir}/*"
 FILES:${PN} += "${libdir}/lib*.so.*"
 FILES:${PN}-dev += "${bindir}/openobex-config"
-DEBIAN_NOAUTONAME:${PN}-apps = "1"
+DEBIAN_NOAUTONAME:${PN}-apps = True
 
 BBCLASSEXTEND = "native"
diff --git a/meta-oe/recipes-connectivity/thrift/thrift_0.25.0.bb b/meta-oe/recipes-connectivity/thrift/thrift_0.25.0.bb
index dc7b4c6c02..e5177da19b 100644
--- a/meta-oe/recipes-connectivity/thrift/thrift_0.25.0.bb
+++ b/meta-oe/recipes-connectivity/thrift/thrift_0.25.0.bb
@@ -67,6 +67,6 @@ FILES:${PN}-compiler = "${bindir}/*"
 
 # The thrift packages just pulls in some default dependencies but is otherwise empty
 RRECOMMENDS:${PN} = "${PN}-compiler lib${BPN}"
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 RRECOMMENDS:${PN}:class-native = ""
 RRECOMMENDS:${PN}:class-nativesdk = ""
diff --git a/meta-oe/recipes-connectivity/zeromq/cppzmq_4.11.0.bb b/meta-oe/recipes-connectivity/zeromq/cppzmq_4.11.0.bb
index 012dbe5f57..55f07971ea 100644
--- a/meta-oe/recipes-connectivity/zeromq/cppzmq_4.11.0.bb
+++ b/meta-oe/recipes-connectivity/zeromq/cppzmq_4.11.0.bb
@@ -13,6 +13,6 @@ inherit cmake
 
 EXTRA_OECMAKE = "-DCPPZMQ_BUILD_TESTS=OFF"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 BBCLASSEXTEND = "native nativesdk"
diff --git a/meta-oe/recipes-core/opencl/opencl-headers_2026.05.29.bb b/meta-oe/recipes-core/opencl/opencl-headers_2026.05.29.bb
index fbfa9ee3d3..a74d6c7d6f 100644
--- a/meta-oe/recipes-core/opencl/opencl-headers_2026.05.29.bb
+++ b/meta-oe/recipes-core/opencl/opencl-headers_2026.05.29.bb
@@ -12,6 +12,6 @@ inherit cmake
 
 EXTRA_OECMAKE = "-DBUILD_TESTING=OFF"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 BBCLASSEXTEND = "native nativesdk"
diff --git a/meta-oe/recipes-dbs/influxdb/libflux_0.200.0.bb b/meta-oe/recipes-dbs/influxdb/libflux_0.200.0.bb
index 876a4d9364..76f4758b61 100644
--- a/meta-oe/recipes-dbs/influxdb/libflux_0.200.0.bb
+++ b/meta-oe/recipes-dbs/influxdb/libflux_0.200.0.bb
@@ -41,4 +41,4 @@ EOF
 }
 
 # Only a static library is installed; the main package would be empty.
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
diff --git a/meta-oe/recipes-dbs/mysql/mariadb.inc b/meta-oe/recipes-dbs/mysql/mariadb.inc
index 08cf5d9eb5..ec87d54057 100644
--- a/meta-oe/recipes-dbs/mysql/mariadb.inc
+++ b/meta-oe/recipes-dbs/mysql/mariadb.inc
@@ -54,7 +54,7 @@ SYSTEMD_AUTO_ENABLE:${PN}-server ?= "disable"
 
 SYSTEMD_SERVICE:${PN}-setupdb = "install_db.service"
 SYSTEMD_AUTO_ENABLE:${PN}-setupdb ?= "enable"
-ALLOW_EMPTY:${PN}-setupdb ?= "1"
+ALLOW_EMPTY:${PN}-setupdb ?= True
 FILES:${PN}-setupdb = "${sysconfdir}/init.d/install_db \
                        ${bindir}/mariadb-install-db \
                        ${bindir}/my_print_defaults \
@@ -209,7 +209,7 @@ RPROVIDES:${PN}-dbg += "libmysqlclient-r-dbg libmysqlclient-dbg"
 
 FILES:${PN} = " "
 RDEPENDS:${PN} = "${PN}-client ${PN}-server"
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 RDEPENDS:${PN}-client = "perl perl-module-getopt-long perl-module-file-temp \
     perl-module-fcntl perl-module-sys-hostname perl-module-ipc-open3 \
diff --git a/meta-oe/recipes-devtools/abseil-cpp/abseil-cpp_20260817.0.bb b/meta-oe/recipes-devtools/abseil-cpp/abseil-cpp_20260817.0.bb
index c255394f5d..dbd2d5e3fd 100644
--- a/meta-oe/recipes-devtools/abseil-cpp/abseil-cpp_20260817.0.bb
+++ b/meta-oe/recipes-devtools/abseil-cpp/abseil-cpp_20260817.0.bb
@@ -50,7 +50,7 @@ python split_dynamic_packages() {
         d.appendVar('RDEPENDS:' + d.getVar('PN'), ' ' + ' '.join(libpackages))
 }
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 BBCLASSEXTEND = "native nativesdk"
 
diff --git a/meta-oe/recipes-devtools/geany/geany-plugins_2.0.bb b/meta-oe/recipes-devtools/geany/geany-plugins_2.0.bb
index bd91a8056e..c759ec79f0 100644
--- a/meta-oe/recipes-devtools/geany/geany-plugins_2.0.bb
+++ b/meta-oe/recipes-devtools/geany/geany-plugins_2.0.bb
@@ -241,4 +241,4 @@ FILES:${PN}-common = "${libdir}/libgeanypluginutils${SOLIBS}"
 
 # geany-plugins is meta package for all plugins
 RDEPENDS:${PN} = "${PLUGINS}"
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
diff --git a/meta-oe/recipes-devtools/microsoft-gsl/microsoft-gsl_5.0.1.bb b/meta-oe/recipes-devtools/microsoft-gsl/microsoft-gsl_5.0.1.bb
index d15056a3cb..bf925b6148 100644
--- a/meta-oe/recipes-devtools/microsoft-gsl/microsoft-gsl_5.0.1.bb
+++ b/meta-oe/recipes-devtools/microsoft-gsl/microsoft-gsl_5.0.1.bb
@@ -18,7 +18,7 @@ inherit cmake pkgconfig ptest
 EXTRA_OECMAKE += "-DGSL_CXX_STANDARD=17"
 
 # this is header-only library
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 PACKAGECONFIG ??= "${@'ptest' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[ptest] = "-DGSL_TEST=ON,-DGSL_TEST=OFF,googletest"
diff --git a/meta-oe/recipes-devtools/nlohmann-json/nlohmann-json_3.12.0.bb b/meta-oe/recipes-devtools/nlohmann-json/nlohmann-json_3.12.0.bb
index 349720b05d..3081493ebe 100644
--- a/meta-oe/recipes-devtools/nlohmann-json/nlohmann-json_3.12.0.bb
+++ b/meta-oe/recipes-devtools/nlohmann-json/nlohmann-json_3.12.0.bb
@@ -22,7 +22,7 @@ inherit cmake ptest
 EXTRA_OECMAKE += "${@'-DJSON_BuildTests=ON -DJSON_TestDataDirectory=${PTEST_PATH}/json_test_data' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else '-DJSON_BuildTests=OFF'}"
 
 # nlohmann-json is a header only C++ library, so the main package will be empty.
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 RDEPENDS:${PN}-dev = ""
 RDEPENDS:${PN}-ptest = "perl locale-base-de-de"
 
diff --git a/meta-oe/recipes-devtools/php/php_8.6.1.bb b/meta-oe/recipes-devtools/php/php_8.6.1.bb
index 30e5295c40..3a1bc359d8 100644
--- a/meta-oe/recipes-devtools/php/php_8.6.1.bb
+++ b/meta-oe/recipes-devtools/php/php_8.6.1.bb
@@ -240,7 +240,7 @@ RDEPENDS:${PN}-pear = "${PN}"
 RDEPENDS:${PN}-cli = "${PN}"
 RDEPENDS:${PN}-modphp = "${PN} apache2"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 INITSCRIPT_PACKAGES = "${PN}-fpm"
 inherit update-rc.d
diff --git a/meta-oe/recipes-devtools/rapidjson/rapidjson_git.bb b/meta-oe/recipes-devtools/rapidjson/rapidjson_git.bb
index fa20b4d448..0681a960b6 100644
--- a/meta-oe/recipes-devtools/rapidjson/rapidjson_git.bb
+++ b/meta-oe/recipes-devtools/rapidjson/rapidjson_git.bb
@@ -18,6 +18,6 @@ EXTRA_OECMAKE += "-DLIB_INSTALL_DIR=${libdir}"
 
 # RapidJSON is a header-only C++ library, so the main package will be empty.
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 BBCLASSEXTEND = "native nativesdk"
diff --git a/meta-oe/recipes-devtools/tclap/tclap_1.6.0.bb b/meta-oe/recipes-devtools/tclap/tclap_1.6.0.bb
index 44ff41357f..6e5396c205 100644
--- a/meta-oe/recipes-devtools/tclap/tclap_1.6.0.bb
+++ b/meta-oe/recipes-devtools/tclap/tclap_1.6.0.bb
@@ -19,6 +19,6 @@ UPSTREAM_CHECK_REGEX = "/files/v(?P<pver>\d+(\.\d+)+)/"
 
 inherit cmake
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 BBCLASSEXTEND = "native nativesdk"
diff --git a/meta-oe/recipes-devtools/uw-imap/uw-imap_2007f.bb b/meta-oe/recipes-devtools/uw-imap/uw-imap_2007f.bb
index 877f1d57f6..c5aa02ecc6 100644
--- a/meta-oe/recipes-devtools/uw-imap/uw-imap_2007f.bb
+++ b/meta-oe/recipes-devtools/uw-imap/uw-imap_2007f.bb
@@ -49,7 +49,7 @@ RPROVIDES:${PN} = "libc-client"
 RREPLACES:${PN} = "libc-client"
 RCONFLICTS:${PN} = "libc-client"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 PARALLEL_MAKE = ""
 
diff --git a/meta-oe/recipes-extended/7zip/bit7z_4.1.0.bb b/meta-oe/recipes-extended/7zip/bit7z_4.1.0.bb
index 29d3f2d5be..5251da9bc1 100644
--- a/meta-oe/recipes-extended/7zip/bit7z_4.1.0.bb
+++ b/meta-oe/recipes-extended/7zip/bit7z_4.1.0.bb
@@ -97,7 +97,7 @@ do_install_ptest() {
 }
 
 # this package contains static library so main package is empty, but ptest package rdepends on it
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 # these are loaded via dlopen, so need explicit rdepends
 RDEPENDS:${PN}-ptest += "libstdc++ 7zip"
 # test data contains various file types with different architectures
diff --git a/meta-oe/recipes-extended/etcd/etcd_3.5.7.bb b/meta-oe/recipes-extended/etcd/etcd_3.5.7.bb
index effee3a9bb..3bccdde313 100644
--- a/meta-oe/recipes-extended/etcd/etcd_3.5.7.bb
+++ b/meta-oe/recipes-extended/etcd/etcd_3.5.7.bb
@@ -28,7 +28,7 @@ export GO111MODULE = "on"
 inherit go systemd pkgconfig features_check
 
 # Go based binaries do not handle being stripped
-INHIBIT_PACKAGE_STRIP = "1"
+INHIBIT_PACKAGE_STRIP = True
 INHIBIT_SYSROOT_STRIP = True
 
 # network is required by go to get dependent packages
diff --git a/meta-oe/recipes-graphics/aml/aml_1.0.0.bb b/meta-oe/recipes-graphics/aml/aml_1.0.0.bb
index c88591f114..e6324b9cd3 100644
--- a/meta-oe/recipes-graphics/aml/aml_1.0.0.bb
+++ b/meta-oe/recipes-graphics/aml/aml_1.0.0.bb
@@ -12,7 +12,7 @@ PACKAGECONFIG ??= ""
 PACKAGECONFIG[examples] = "-Dexamples=true,-Dexamples=false"
 
 PACKAGE_BEFORE_PN += "${PN}-examples"
-ALLOW_EMPTY:${PN}-examples = "1"
+ALLOW_EMPTY:${PN}-examples = True
 FILES:${PN}-examples = "${bindir}"
 
 inherit meson pkgconfig
diff --git a/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.4.bb b/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.4.bb
index 470a80f115..b996ce8d2e 100644
--- a/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.4.bb
+++ b/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.4.bb
@@ -24,7 +24,7 @@ PACKAGECONFIG[examples] = "-Dexamples=true,-Dexamples=false,libpng"
 PACKAGECONFIG[benchmarks] = "-Dbenchmarks=true,-Dbenchmarks=false,libpng"
 
 PACKAGE_BEFORE_PN += "${PN}-examples"
-ALLOW_EMPTY:${PN}-examples = "1"
+ALLOW_EMPTY:${PN}-examples = True
 FILES:${PN}-examples = "${bindir}"
 
 NEATVNC_EXAMPLES = "draw png-server"
diff --git a/meta-oe/recipes-graphics/tesseract/tesseract-lang_4.1.0.bb b/meta-oe/recipes-graphics/tesseract/tesseract-lang_4.1.0.bb
index f4923f3f00..8eaf34d340 100644
--- a/meta-oe/recipes-graphics/tesseract/tesseract-lang_4.1.0.bb
+++ b/meta-oe/recipes-graphics/tesseract/tesseract-lang_4.1.0.bb
@@ -22,4 +22,4 @@ python populate_packages:prepend () {
 }
 
 PACKAGES_DYNAMIC += "^${BPN}-.*"
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
diff --git a/meta-oe/recipes-graphics/tslib/tslib_1.24.bb b/meta-oe/recipes-graphics/tslib/tslib_1.24.bb
index 8955ea40a2..aa0681ba87 100644
--- a/meta-oe/recipes-graphics/tslib/tslib_1.24.bb
+++ b/meta-oe/recipes-graphics/tslib/tslib_1.24.bb
@@ -64,10 +64,10 @@ do_install:append() {
 RPROVIDES:tslib-conf = "libts-0.0-conf"
 
 PACKAGES =+ "tslib-conf tslib-tests tslib-calibrate tslib-uinput"
-DEBIAN_NOAUTONAME:tslib-conf = "1"
-DEBIAN_NOAUTONAME:tslib-tests = "1"
-DEBIAN_NOAUTONAME:tslib-calibrate = "1"
-DEBIAN_NOAUTONAME:tslib-uinput = "1"
+DEBIAN_NOAUTONAME:tslib-conf = True
+DEBIAN_NOAUTONAME:tslib-tests = True
+DEBIAN_NOAUTONAME:tslib-calibrate = True
+DEBIAN_NOAUTONAME:tslib-uinput = True
 
 RDEPENDS:${PN} = "tslib-conf"
 RRECOMMENDS:${PN} = "pointercal"
diff --git a/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
index a6f8acbbff..d27630e292 100644
--- a/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
+++ b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
@@ -53,10 +53,10 @@ FILES:${PN}-tools = "${bindir}/whisper-bench ${bindir}/whisper-quantize"
 FILES:${PN}-parakeet = "${bindir}/parakeet-* ${libdir}/libparakeet${SOLIBS}"
 FILES:${PN}-stream = "${bindir}/whisper-stream ${bindir}/whisper-command ${bindir}/whisper-lsp"
 
-DEBIAN_NOAUTONAME:${PN}-cli = "1"
-DEBIAN_NOAUTONAME:${PN}-server = "1"
-DEBIAN_NOAUTONAME:${PN}-tools = "1"
-DEBIAN_NOAUTONAME:${PN}-parakeet = "1"
-DEBIAN_NOAUTONAME:${PN}-stream = "1"
+DEBIAN_NOAUTONAME:${PN}-cli = True
+DEBIAN_NOAUTONAME:${PN}-server = True
+DEBIAN_NOAUTONAME:${PN}-tools = True
+DEBIAN_NOAUTONAME:${PN}-parakeet = True
+DEBIAN_NOAUTONAME:${PN}-stream = True
 
 RDEPENDS:${PN}-ptest += "${PN}-cli"
diff --git a/meta-oe/recipes-multimedia/whisper-cpp/whisper-models_20241029.bb b/meta-oe/recipes-multimedia/whisper-cpp/whisper-models_20241029.bb
index b336360559..ed034bbfdd 100644
--- a/meta-oe/recipes-multimedia/whisper-cpp/whisper-models_20241029.bb
+++ b/meta-oe/recipes-multimedia/whisper-cpp/whisper-models_20241029.bb
@@ -80,4 +80,4 @@ do_install() {
 }
 
 FILES:${PN} = ""
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
diff --git a/meta-oe/recipes-multimedia/whisper-cpp/whisper-vad-models_20251117.bb b/meta-oe/recipes-multimedia/whisper-cpp/whisper-vad-models_20251117.bb
index 2d9c63d3dd..12e32d1afb 100644
--- a/meta-oe/recipes-multimedia/whisper-cpp/whisper-vad-models_20251117.bb
+++ b/meta-oe/recipes-multimedia/whisper-cpp/whisper-vad-models_20251117.bb
@@ -47,4 +47,4 @@ do_install() {
 }
 
 FILES:${PN} = ""
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
diff --git a/meta-oe/recipes-navigation/geos/geos_3.15.1.bb b/meta-oe/recipes-navigation/geos/geos_3.15.1.bb
index 7bb40a9cef..6771b17b1f 100644
--- a/meta-oe/recipes-navigation/geos/geos_3.15.1.bb
+++ b/meta-oe/recipes-navigation/geos/geos_3.15.1.bb
@@ -21,5 +21,5 @@ FILES:${PN}lib += "${libdir}/libgeos.so.*"
 DESCRIPTION:${PN}-c1 = "Geometry engine for Geographic Information Systems - C Library"
 FILES:${PN}-c1 += "${libdir}/libgeos_c.so.*"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 RDEPENDS:${PN} += "geoslib ${PN}-c1"
diff --git a/meta-oe/recipes-navigation/gpsd/gpsd-machine-conf_1.0.bb b/meta-oe/recipes-navigation/gpsd/gpsd-machine-conf_1.0.bb
index 4ced1c98db..2066de374a 100644
--- a/meta-oe/recipes-navigation/gpsd/gpsd-machine-conf_1.0.bb
+++ b/meta-oe/recipes-navigation/gpsd/gpsd-machine-conf_1.0.bb
@@ -5,4 +5,4 @@ LIC_FILES_CHKSUM = "file://${COREBASE}/meta/files/common-licenses/BSD-3-Clause;m
 # empty by default
 # BSP layers can add stuff like meta-openmoko example:
 #
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
diff --git a/meta-oe/recipes-support/asio/asio_1.38.2.bb b/meta-oe/recipes-support/asio/asio_1.38.2.bb
index ef2341a67a..5cb7e7a08a 100644
--- a/meta-oe/recipes-support/asio/asio_1.38.2.bb
+++ b/meta-oe/recipes-support/asio/asio_1.38.2.bb
@@ -15,7 +15,7 @@ SRC_URI = "${SOURCEFORGE_MIRROR}/asio/${BP}.tar.bz2 \
 
 inherit autotools ptest
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=068306999fcd4c4f2ba32622dae406ac"
 
diff --git a/meta-oe/recipes-support/boost-sml/boost-sml_1.2.0.bb b/meta-oe/recipes-support/boost-sml/boost-sml_1.2.0.bb
index 55c5410f40..82c061c1be 100644
--- a/meta-oe/recipes-support/boost-sml/boost-sml_1.2.0.bb
+++ b/meta-oe/recipes-support/boost-sml/boost-sml_1.2.0.bb
@@ -19,6 +19,6 @@ inherit cmake
 EXTRA_OECMAKE:append = " -DSML_BUILD_BENCHMARKS:bool=OFF -DSML_BUILD_EXAMPLES=OFF"
 
 # [boost::ext].XML is a header only C++ library, so the main package will be empty.
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 BBCLASSEXTEND = "nativesdk"
diff --git a/meta-oe/recipes-support/fuse/fuse3_3.18.3.bb b/meta-oe/recipes-support/fuse/fuse3_3.18.3.bb
index d20c9021d8..907d67877c 100644
--- a/meta-oe/recipes-support/fuse/fuse3_3.18.3.bb
+++ b/meta-oe/recipes-support/fuse/fuse3_3.18.3.bb
@@ -95,8 +95,8 @@ FILES:${PN}-dev += "${libdir}/libfuse3*.la"
 
 # Forbid auto-renaming to libfuse3-utils
 FILES:fuse3-utils = "${bindir} ${base_sbindir}"
-DEBIAN_NOAUTONAME:fuse3-utils = "1"
-DEBIAN_NOAUTONAME:${PN}-dbg = "1"
+DEBIAN_NOAUTONAME:fuse3-utils = True
+DEBIAN_NOAUTONAME:${PN}-dbg = True
 
 SYSTEMD_SERVICE:${PN} = ""
 
diff --git a/meta-oe/recipes-support/glaze/glaze_9.1.0.bb b/meta-oe/recipes-support/glaze/glaze_9.1.0.bb
index 266dbfad69..68ef24d86f 100644
--- a/meta-oe/recipes-support/glaze/glaze_9.1.0.bb
+++ b/meta-oe/recipes-support/glaze/glaze_9.1.0.bb
@@ -23,6 +23,6 @@ EXTRA_OECMAKE = " \
 "
 
 # Glaze is a header-only C++ library, so the main package will be empty.
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 BBCLASSEXTEND = "native"
diff --git a/meta-oe/recipes-support/libcereal/libcereal_1.3.2.bb b/meta-oe/recipes-support/libcereal/libcereal_1.3.2.bb
index f5c020d380..8c9e9bc529 100644
--- a/meta-oe/recipes-support/libcereal/libcereal_1.3.2.bb
+++ b/meta-oe/recipes-support/libcereal/libcereal_1.3.2.bb
@@ -47,7 +47,7 @@ do_install_ptest() {
     cp ${B}/unittests/test_*  ${D}${PTEST_PATH}/tests
 }
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 RDEPENDS:${PN}-dev = ""
 
diff --git a/meta-oe/recipes-support/libusbgx/libusbgx_git.bb b/meta-oe/recipes-support/libusbgx/libusbgx_git.bb
index 8e2f07db63..f0893d6741 100644
--- a/meta-oe/recipes-support/libusbgx/libusbgx_git.bb
+++ b/meta-oe/recipes-support/libusbgx/libusbgx_git.bb
@@ -32,7 +32,7 @@ SYSTEMD_AUTO_ENABLE:${PN}-examples = "${@bb.utils.contains('PACKAGECONFIG', 'exa
 INITSCRIPT_PACKAGES = "${@bb.utils.contains('PACKAGECONFIG', 'examples', '${PN}-examples', '', d)}"
 INITSCRIPT_NAME = "usbgx"
 INITSCRIPT_PARAMS = "defaults"
-INHIBIT_UPDATERCD_BBCLASS = "${@bb.utils.contains('PACKAGECONFIG', 'examples', '', '1', d)}"
+INHIBIT_UPDATERCD_BBCLASS = "${@bb.utils.contains('PACKAGECONFIG', 'examples', 'False', 'True', d)}"
 
 do_install:append() {
     install -Dm 0755 ${UNPACKDIR}/gadget-start ${D}${bindir}/gadget-start
diff --git a/meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb b/meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb
index 5de2698d42..5be2a1954d 100644
--- a/meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb
+++ b/meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb
@@ -38,7 +38,7 @@ FILES:${PN}-server = "${bindir}/llama-server"
 FILES:${PN}-tools = "${bindir}/llama-*"
 FILES:${PN}-impl = "${libdir}/libllama-*-impl.so"
 
-DEBIAN_NOAUTONAME:${PN}-cli = "1"
-DEBIAN_NOAUTONAME:${PN}-server = "1"
-DEBIAN_NOAUTONAME:${PN}-tools = "1"
-DEBIAN_NOAUTONAME:${PN}-impl = "1"
+DEBIAN_NOAUTONAME:${PN}-cli = True
+DEBIAN_NOAUTONAME:${PN}-server = True
+DEBIAN_NOAUTONAME:${PN}-tools = True
+DEBIAN_NOAUTONAME:${PN}-impl = True
diff --git a/meta-oe/recipes-support/media-types/media-types_14.0.0.bb b/meta-oe/recipes-support/media-types/media-types_14.0.0.bb
index 8b05aad50b..1005a35e9b 100644
--- a/meta-oe/recipes-support/media-types/media-types_14.0.0.bb
+++ b/meta-oe/recipes-support/media-types/media-types_14.0.0.bb
@@ -38,4 +38,4 @@ INHIBIT_DEFAULT_DEPS = True
 PACKAGES += "mime-support"
 RPROVIDES:${PN} += "mime-support"
 RDEPENDS:mime-support += "${PN} mailcap"
-ALLOW_EMPTY:mime-support = "1"
+ALLOW_EMPTY:mime-support = True
diff --git a/meta-oe/recipes-support/memory-control-config/memory-control-config_1.0.bb b/meta-oe/recipes-support/memory-control-config/memory-control-config_1.0.bb
index 7856a25c9b..aa7e875b0b 100644
--- a/meta-oe/recipes-support/memory-control-config/memory-control-config_1.0.bb
+++ b/meta-oe/recipes-support/memory-control-config/memory-control-config_1.0.bb
@@ -22,7 +22,7 @@ RDEPENDS:${PN} = "systemd"
 
 # Always produce a package, even when no services are configured, so an image
 # or packagegroup can depend on it unconditionally.
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 # Nothing is fetched, unpacked, configured or compiled: every file is generated
 # in do_install from MEMORY_CONTROL_SERVICES.
diff --git a/meta-oe/recipes-support/opencv/opencv4_4.14.0.bb b/meta-oe/recipes-support/opencv/opencv4_4.14.0.bb
index 82c5279ab4..6c68649331 100644
--- a/meta-oe/recipes-support/opencv/opencv4_4.14.0.bb
+++ b/meta-oe/recipes-support/opencv/opencv4_4.14.0.bb
@@ -185,7 +185,7 @@ python populate_packages:prepend () {
     do_split_packages(d, cv_libdir, r'^libopencv_(.*)\.so\..*', 'libopencv4-%s', 'OpenCV 4 %s library', extra_depends='', allow_links=True)
 
     pn = d.getVar('PN')
-    d.setVar('ALLOW_EMPTY:' + pn, "1")
+    d.setVar('ALLOW_EMPTY:' + pn, True)
     metapkg_rdepends = []
     for pkg in d.getVar('PACKAGES').split():
         if pkg.startswith('libopencv4-') or pkg == pn + '-data':
diff --git a/meta-oe/recipes-support/opencv/opencv_5.1.0.bb b/meta-oe/recipes-support/opencv/opencv_5.1.0.bb
index d2b7a2651c..7c359f6148 100644
--- a/meta-oe/recipes-support/opencv/opencv_5.1.0.bb
+++ b/meta-oe/recipes-support/opencv/opencv_5.1.0.bb
@@ -154,7 +154,7 @@ python populate_packages:prepend () {
 
     pn = d.getVar('PN')
     metapkg =  pn + '-dev'
-    d.setVar('ALLOW_EMPTY:' + metapkg, "1")
+    d.setVar('ALLOW_EMPTY:' + metapkg, True)
     blacklist = [ metapkg ]
     metapkg_rdepends = [ ]
     packages = d.getVar('PACKAGES').split()
@@ -164,7 +164,7 @@ python populate_packages:prepend () {
     d.setVar('RRECOMMENDS:' + metapkg, ' '.join(metapkg_rdepends))
 
     metapkg =  pn
-    d.setVar('ALLOW_EMPTY:' + metapkg, "1")
+    d.setVar('ALLOW_EMPTY:' + metapkg, True)
     blacklist = [ metapkg ]
     metapkg_rdepends = [ ]
     for pkg in packages[1:]:
@@ -191,7 +191,7 @@ FILES:${PN}-samples = "${datadir}/opencv5/samples/"
 INSANE_SKIP:${PN}-java = "libdir"
 INSANE_SKIP:${PN}-dbg = "libdir"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 SUMMARY:python3-opencv = "Python bindings to opencv"
 FILES:python3-opencv = "${PYTHON_SITEPACKAGES_DIR}/*"
diff --git a/meta-oe/recipes-support/openldap/openldap_2.7.2.bb b/meta-oe/recipes-support/openldap/openldap_2.7.2.bb
index 2b5f341ac8..c5cd1c7257 100644
--- a/meta-oe/recipes-support/openldap/openldap_2.7.2.bb
+++ b/meta-oe/recipes-support/openldap/openldap_2.7.2.bb
@@ -205,7 +205,7 @@ python populate_packages:prepend () {
     do_split_packages(d, backend_dir, r'back_([a-z]*)\.so\..*$', 'openldap-backend-%s', 'OpenLDAP %s backend', extra_depends='', allow_links=True)
 
     metapkg = "${PN}-backends"
-    d.setVar('ALLOW_EMPTY:' + metapkg, "1")
+    d.setVar('ALLOW_EMPTY:' + metapkg, True)
     d.setVar('FILES:' + metapkg, "")
     metapkg_rdepends = []
     packages = d.getVar('PACKAGES').split()
diff --git a/meta-oe/recipes-support/poco/poco_1.15.4.bb b/meta-oe/recipes-support/poco/poco_1.15.4.bb
index 84d37f91ff..a8aab9cc8a 100644
--- a/meta-oe/recipes-support/poco/poco_1.15.4.bb
+++ b/meta-oe/recipes-support/poco/poco_1.15.4.bb
@@ -126,14 +126,14 @@ do_install_ptest () {
 PACKAGES_DYNAMIC = "poco-.*"
 
 # "poco" is a metapackage which pulls in all Poco components
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 # cppunit and datatest is only built if tests are enabled
 PACKAGES =+ "${PN}-cppunit ${PN}-datatest"
 FILES:${PN}-cppunit += "${libdir}/libCppUnit.so*"
-ALLOW_EMPTY:${PN}-cppunit = "1"
+ALLOW_EMPTY:${PN}-cppunit = True
 FILES:${PN}-datatest += "${libdir}/libPocoDataTest.so*"
-ALLOW_EMPTY:${PN}-datatest = "1"
+ALLOW_EMPTY:${PN}-datatest = True
 FILES:${PN}-ptest += "${bindir}/TestApp ${libdir}/TestLibrary.so"
 
 RDEPENDS:${PN}-ptest += "${PN}-cppunit ${PN}-datatest"
diff --git a/meta-oe/recipes-test/googletest/googletest_1.18.0.bb b/meta-oe/recipes-test/googletest/googletest_1.18.0.bb
index 7153d28341..fece3104f1 100644
--- a/meta-oe/recipes-test/googletest/googletest_1.18.0.bb
+++ b/meta-oe/recipes-test/googletest/googletest_1.18.0.bb
@@ -23,8 +23,8 @@ DEPENDS += "${@'rsync-native' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'),
 
 CXXFLAGS:append = " -fPIC"
 
-ALLOW_EMPTY:${PN} = "1"
-ALLOW_EMPTY:${PN}-dbg = "1"
+ALLOW_EMPTY:${PN} = True
+ALLOW_EMPTY:${PN}-dbg = True
 
 # -staticdev will not be implicitly put into an SDK, so we add an rdepend
 # if we are not building shared libraries
