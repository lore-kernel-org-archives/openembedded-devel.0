Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.173.1797524500905280884
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:21:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ko8jNVO3;
 spf=pass (domain: konsulko.com, ip: 209.85.221.52, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a9be758734so585550f8f.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 08:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797524499; x=1798129299; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+QgqUVVrxFDTVmDc3Z97nU9MPzIZyGXeD8mEfrYHPg=;
        b=ko8jNVO3C91YdoxSKVpg239W33DBVuZBmiYfwWRR37PvDUvGcJZl1vsjo6qPfqM5M9
         t74ukUvTvn16sKrZb+xGcd/LDqmS9344dji9ovnnkodE3E4vSLUGuWBwuCew8E9XUlPH
         07KvwROEnOLsbXFssIiLdGswWBB1pALjhjMfI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524499; x=1798129299;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+QgqUVVrxFDTVmDc3Z97nU9MPzIZyGXeD8mEfrYHPg=;
        b=MNHRPMy6LFiZxEsjTDAkpcnfbXnU8sQJ2HovmAk13vLPY82UdrM5ZlvOn6ePr6gv1v
         3a9Xq0wteH6rJkiJvVc/JnkxT6T8YYFv41uG9YRyNr6oS7V8Jlqo/tyY/wrnNO3jit0P
         ld8J3aXP60ei9gj4ezfpbGHDlUhdFczGOUGbU0y4DI/ISph2ogikhxAmDlPTm86Ntwak
         jkxWuTRMLYLB7Qb+ZgguBR+1thT/3JEaHsbY6r+n4egiB8974dmFt5FEPfNdDv11YcU3
         tts/Z5EBvN0CKr5MmjxCLLAnd0NCJYJRN3W2svy5tmxqfzWa+fo8mDRzQauX4NQI//7t
         arOQ==
X-Gm-Message-State: AB4q+uGnJSheZGReUt2We6CmrbVR7JD47eVriQYF7wbAPlsSzRvdIouf
	8vU3f5QtPKDrBddm8kuJQcd/LMGkCtafM5hAimCfOsbeEj970sPJW94l9RRfs9O6QPwCJBbYxrY
	cXDj1X20=
X-Gm-Gg: AZFdTZfM8Jdsd1TwMZA+yRt12vtKz1WBLi5JZPPGiBV9yOLWC35ZA4V1XhGFg3i7aqi
	xhTNaR2xk5cserb8MCsSPjfiNXpf6KxvkYqYOOLsDV1sCxpeMltj30jDwRvFL3rXJK+Mu58vQPH
	njRdtSpSHqWLk0M/D/EyJFd37D5TGhmIGqlAvKtrqaDMJhyPNYzS7ELL/mlPdmZhIpn0gjCVVmH
	KrO4BcMpxtkTiDVk8Vh4JLK92NDfbJnEIe/Vs/QqcTOyowOlTYa5UWmkTs68+KtWnOxmkKWSGRS
	4mXLRE/K8nGTZ7/I5bYhGpa4leTEfu3TVxwp++H0CRLuoYiY/5sl8JJFB6SF/npO6/k1re9bc5p
	ve7brkeZtXSKUqd1pYBrRUyEsrKBoLG8GzxOiTN5LgnK2LWFlxrrmMGWxcfn31nSSUjwjlwZn17
	1KBkwfWFpG5JEnzP9Yw8UvFfIXqevJanSVs+OfaUZyi1Z/U+J9tkTXgcZhxtGTdTLjEMEaXYVSz
	ED/QeGr66JY4KUznnEgVox+EkbGLBjHicRmTU7epq8wZNwOUWScrNnElxYZTUPGKOQkp78QKxpB
	CpSKVJ0yHy4DXmqlchoqMfx3fg3ggbk1EtB8Vip8yvK/XXirntRVhnXuK1CDlCDfk41e+vlip7H
	1Fz0su3Rz/duzOFjkR88winLe2F8bWFghC8d21ZoVevpzJOq2csMoNHvx5nRUbgGJ4W0eLp+pfV
	M=
X-Received: by 2002:a05:6000:4301:b0:4c7:d25a:640f with SMTP id ffacd0b85a97d-4ec1d79d85amr4874172f8f.17.1797524495043;
        Thu, 17 Dec 2026 08:21:35 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm16648398f8f.29.2026.12.17.08.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:21:34 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH] meta-oe: Use booleans for PTEST_ENABLED
Date: Thu, 17 Dec 2026 18:21:30 +0200
Message-ID: <20261217162130.524645-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 16:21:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134610
Content-Type: text/plain; charset="utf-8"

Convert PTEST_ENABLED checks to use to_boolean(), following the
same change in openembedded-core:
https://git.openembedded.org/openembedded-core/commit/?id=325845f5b5d8c3b3f5266986c85accef7f5db05d

Affects: bpftrace, fwupd, zeromq, dbus-broker, libxml++-5.0,
sdbus-c++, mariadb, jsoncpp, lapack, microsoft-gsl, nlohmann-json,
protobuf, bit7z, libyang, gcab, libjcat, openjpeg, minicoredumper,
whisper-cpp, c-ares, double-conversion, exiv2, freerdp3, freerdp,
libcereal, libgpiod, libmanette, libssh, libtinyxml2,
libusb-compat, poco, re2, tbb, uriparser, utf8proc, xdg-dbus-proxy,
xmlsec1, xrdp, cmocka, cunit, googletest.

AI-Generated: Uses Claude Code
Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../recipes-devtools/bpftrace/bpftrace_0.27.1.bb          | 8 ++++----
 meta-oe/recipes-bsp/fwupd/fwupd_2.1.10.bb                 | 2 +-
 meta-oe/recipes-connectivity/zeromq/zeromq_4.3.5.bb       | 2 +-
 meta-oe/recipes-core/dbus/dbus-broker_37.bb               | 4 ++--
 meta-oe/recipes-core/libxml/libxml++-5.0_5.4.0.bb         | 2 +-
 meta-oe/recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb         | 4 ++--
 meta-oe/recipes-dbs/mysql/mariadb_12.3.4.bb               | 4 ++--
 meta-oe/recipes-devtools/jsoncpp/jsoncpp_1.9.8.bb         | 4 ++--
 meta-oe/recipes-devtools/lapack/lapack_3.12.1.bb          | 8 ++++----
 .../recipes-devtools/microsoft-gsl/microsoft-gsl_5.0.1.bb | 2 +-
 .../nlohmann-json/nlohmann-json_3.12.0.bb                 | 2 +-
 meta-oe/recipes-devtools/protobuf/protobuf_7.36.2.bb      | 2 +-
 meta-oe/recipes-extended/7zip/bit7z_4.1.0.bb              | 8 ++++----
 meta-oe/recipes-extended/libyang/libyang_6.5.2.bb         | 6 +++---
 meta-oe/recipes-gnome/gcab/gcab_1.6.bb                    | 2 +-
 meta-oe/recipes-gnome/libjcat/libjcat_0.2.6.bb            | 2 +-
 meta-oe/recipes-graphics/openjpeg/openjpeg_2.5.4.bb       | 2 +-
 .../recipes-kernel/minicoredumper/minicoredumper_2.1.0.bb | 2 +-
 .../recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb   | 2 +-
 meta-oe/recipes-support/c-ares/c-ares_1.34.9.bb           | 2 +-
 meta-oe/recipes-support/dc/double-conversion_3.4.0.bb     | 2 +-
 meta-oe/recipes-support/exiv2/exiv2_0.28.9.bb             | 2 +-
 meta-oe/recipes-support/freerdp/freerdp3_3.34.2.bb        | 2 +-
 meta-oe/recipes-support/freerdp/freerdp_2.11.8.bb         | 2 +-
 meta-oe/recipes-support/libcereal/libcereal_1.3.2.bb      | 8 ++++----
 meta-oe/recipes-support/libgpiod/libgpiod.inc             | 2 +-
 meta-oe/recipes-support/libgpiod/libgpiod_1.6.5.bb        | 2 +-
 meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb        | 2 +-
 meta-oe/recipes-support/libmanette/libmanette_0.2.13.bb   | 2 +-
 meta-oe/recipes-support/libssh/libssh_0.12.2.bb           | 4 ++--
 meta-oe/recipes-support/libtinyxml2/libtinyxml2_11.0.0.bb | 2 +-
 meta-oe/recipes-support/libusb/libusb-compat_0.1.9.bb     | 2 +-
 meta-oe/recipes-support/poco/poco_1.15.4.bb               | 2 +-
 meta-oe/recipes-support/re2/re2_2025.11.05.bb             | 6 +++---
 meta-oe/recipes-support/tbb/tbb_2023.2.0.bb               | 2 +-
 meta-oe/recipes-support/uriparser/uriparser_1.0.3.bb      | 2 +-
 meta-oe/recipes-support/utf8proc/utf8proc_2.12.0.bb       | 2 +-
 .../xdg-dbus-proxy/xdg-dbus-proxy_0.1.9.bb                | 2 +-
 meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb         | 2 +-
 meta-oe/recipes-support/xrdp/xrdp_0.10.6.1.bb             | 2 +-
 meta-oe/recipes-test/cmocka/cmocka_2.0.5.bb               | 2 +-
 meta-oe/recipes-test/cunit/cunit_2.1-3.bb                 | 2 +-
 meta-oe/recipes-test/googletest/googletest_1.18.0.bb      | 4 ++--
 43 files changed, 65 insertions(+), 65 deletions(-)

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bpftrace/bpftrace_0.27.1.bb b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bpftrace/bpftrace_0.27.1.bb
index 7eaeaf72dc..c64759aa9c 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bpftrace/bpftrace_0.27.1.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bpftrace/bpftrace_0.27.1.bb
@@ -11,7 +11,7 @@ DEPENDS += "gzip-native \
             libbpf \
             xxd-native \
             "
-DEPENDS += "${@bb.utils.contains('PTEST_ENABLED', '1', 'pahole-native llvm-native zip-native', '', d)}"
+DEPENDS += "${@'pahole-native llvm-native zip-native' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 SRC_URI = "git://github.com/iovisor/bpftrace;branch=release/0.27.x;protocol=https;tag=v${PV} \
            file://run-ptest \
@@ -40,7 +40,7 @@ export DEBUG_PREFIX_MAP
 DEBUG_PREFIX_MAP:remove = "-fcanon-prefix-map"
 
 PACKAGECONFIG ?= " \
-        ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)} \
+        ${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
         ${@bb.utils.contains("DISTRO_FEATURES", "systemd", "systemd", "", d)} \
         "
 
@@ -90,5 +90,5 @@ INHIBIT_PACKAGE_STRIP_FILES += "\
     ${PKGD}${PTEST_PATH}/tests/testprogs/uprobe_test \
 "
 
-WARN_QA:append = "${@bb.utils.contains('PTEST_ENABLED', '1', ' buildpaths', '', d)}"
-ERROR_QA:remove = "${@bb.utils.contains('PTEST_ENABLED', '1', 'buildpaths', '', d)}"
+WARN_QA:append = "${@' buildpaths' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
+ERROR_QA:remove = "${@'buildpaths' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
diff --git a/meta-oe/recipes-bsp/fwupd/fwupd_2.1.10.bb b/meta-oe/recipes-bsp/fwupd/fwupd_2.1.10.bb
index 9b78dedc66..c156a77886 100644
--- a/meta-oe/recipes-bsp/fwupd/fwupd_2.1.10.bb
+++ b/meta-oe/recipes-bsp/fwupd/fwupd_2.1.10.bb
@@ -41,7 +41,7 @@ USERADD_PARAM:${PN} = "--system --no-create-home --user-group --home-dir ${local
 
 PACKAGECONFIG ??= "\
     ${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'systemd', '', d)} \
-    ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)} \
+    ${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
     ${@bb.utils.filter('DISTRO_FEATURES', 'bluetooth polkit', d)} \
     ${@bb.utils.contains_any('TARGET_ARCH', 'i386 i486 i586 i686 x86_64', 'hsi', '', d)} \
     gnutls \
diff --git a/meta-oe/recipes-connectivity/zeromq/zeromq_4.3.5.bb b/meta-oe/recipes-connectivity/zeromq/zeromq_4.3.5.bb
index 34c336afee..50ab11f848 100644
--- a/meta-oe/recipes-connectivity/zeromq/zeromq_4.3.5.bb
+++ b/meta-oe/recipes-connectivity/zeromq/zeromq_4.3.5.bb
@@ -19,7 +19,7 @@ UPSTREAM_CHECK_REGEX = "releases/tag/v(?P<pver>\d+\.\d+\.\d+)"
 
 inherit cmake ptest pkgconfig
 
-EXTRA_OECMAKE = "${@bb.utils.contains('PTEST_ENABLED', '1', '-DBUILD_TESTS=ON', '-DBUILD_TESTS=OFF', d)} \
+EXTRA_OECMAKE = "${@'-DBUILD_TESTS=ON' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else '-DBUILD_TESTS=OFF'} \
                  -DCMAKE_SKIP_RPATH=ON \
 "
 
diff --git a/meta-oe/recipes-core/dbus/dbus-broker_37.bb b/meta-oe/recipes-core/dbus/dbus-broker_37.bb
index 8691afb90b..577baf2781 100644
--- a/meta-oe/recipes-core/dbus/dbus-broker_37.bb
+++ b/meta-oe/recipes-core/dbus/dbus-broker_37.bb
@@ -22,7 +22,7 @@ SYSTEMD_SERVICE:${PN} = "${BPN}.service"
 inherit meson pkgconfig systemd features_check ptest
 
 PACKAGECONFIG ??= "${@bb.utils.contains('DISTRO_FEATURES', 'selinux', 'audit selinux', '', d)} \
-                   ${@bb.utils.contains('PTEST_ENABLED', '1', 'test', '', d)}"
+                   ${@'test' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[audit] = "-Daudit=true, -Daudit=false, audit (>= 3.0)"
 PACKAGECONFIG[selinux] = "-Dselinux=true, -Dselinux=false, libselinux (>= 3.2)"
 PACKAGECONFIG[test] = "-Dtests=true, -Dtests=false"
@@ -43,4 +43,4 @@ FILES:${PN} += "${systemd_user_unitdir}"
 FILES:${PN}-ptest += "${nonarch_libdir}/${PN}/tests"
 
 # test-sockopt fails to compile with musl without this flag
-CFLAGS:append:libc-musl = "${@bb.utils.contains('PTEST_ENABLED', '1', ' -Wno-error=incompatible-pointer-types ', '', d)}"
+CFLAGS:append:libc-musl = "${@' -Wno-error=incompatible-pointer-types ' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
diff --git a/meta-oe/recipes-core/libxml/libxml++-5.0_5.4.0.bb b/meta-oe/recipes-core/libxml/libxml++-5.0_5.4.0.bb
index cd16ec862f..b21966c1bb 100644
--- a/meta-oe/recipes-core/libxml/libxml++-5.0_5.4.0.bb
+++ b/meta-oe/recipes-core/libxml/libxml++-5.0_5.4.0.bb
@@ -18,7 +18,7 @@ SRC_URI[archive.sha256sum] = "e9a23c436686a94698d2138e6bcbaf849121d63bfa0f50dc34
 
 UPSTREAM_CHECK_REGEX = "(?P<pver>\d+(\.\d+)+)"
 
-PACKAGECONFIG ??= "${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)}"
+PACKAGECONFIG ??= "${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[tests] = "-Dbuild-tests=true, -Dbuild-tests=false"
 
 do_install_ptest(){
diff --git a/meta-oe/recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb b/meta-oe/recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb
index 647a08f830..8ffea1ddce 100644
--- a/meta-oe/recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb
+++ b/meta-oe/recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=1803fa9c2c3ce8cb06b4861d75310742"
 inherit cmake pkgconfig systemd ptest
 
 PACKAGECONFIG ??= "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'with-external-libsystemd', 'with-builtin-libsystemd', d)} \
-                   ${@bb.utils.contains('PTEST_ENABLED', '1', 'with-tests', '', d)}"
+                   ${@'with-tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[with-builtin-libsystemd] = ",,sdbus-c++-libsystemd,libcap,basu"
 PACKAGECONFIG[with-external-libsystemd] = ",,systemd,libsystemd"
 PACKAGECONFIG[with-tests] = "-DSDBUSCPP_BUILD_TESTS=ON -DSDBUSCPP_INSTALL_TESTS=ON -DSDBUSCPP_TESTS_INSTALL_PATH=${PTEST_PATH},-DSDBUSCPP_BUILD_TESTS=OFF,googletest gmock"
@@ -36,7 +36,7 @@ LDFLAGS:append:powerpc = " -Wl,--no-as-needed -latomic -Wl,--as-needed"
 LDFLAGS:append:riscv32 = " -Wl,--no-as-needed -latomic -Wl,--as-needed"
 
 do_install:append() {
-    if ! ${@bb.utils.contains('PTEST_ENABLED', '1', 'true', 'false', d)}; then
+    if ! ${@'true' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else 'false'}; then
         rm -rf ${D}${sysconfdir}/dbus-1
     fi
 }
diff --git a/meta-oe/recipes-dbs/mysql/mariadb_12.3.4.bb b/meta-oe/recipes-dbs/mysql/mariadb_12.3.4.bb
index 71c91f0b2f..3acbaa3f48 100644
--- a/meta-oe/recipes-dbs/mysql/mariadb_12.3.4.bb
+++ b/meta-oe/recipes-dbs/mysql/mariadb_12.3.4.bb
@@ -5,8 +5,8 @@ CVE_PRODUCT = "mariadb:mariadb"
 inherit ptest
 inherit useradd
 
-SRC_URI += "${@bb.utils.contains('PTEST_ENABLED', '1', 'file://run-ptest', '', d)}"
-DEPENDS += "${@bb.utils.contains('PTEST_ENABLED', '1', 'rsync-native', '', d)}"
+SRC_URI += "${@'file://run-ptest' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
+DEPENDS += "${@'rsync-native' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 RDEPENDS:${PN}-ptest += "cmake sed perl-module-test-more"
 
 do_install_ptest () {
diff --git a/meta-oe/recipes-devtools/jsoncpp/jsoncpp_1.9.8.bb b/meta-oe/recipes-devtools/jsoncpp/jsoncpp_1.9.8.bb
index 849c5c5a25..34c393d8b4 100644
--- a/meta-oe/recipes-devtools/jsoncpp/jsoncpp_1.9.8.bb
+++ b/meta-oe/recipes-devtools/jsoncpp/jsoncpp_1.9.8.bb
@@ -21,10 +21,10 @@ SRC_URI = "git://github.com/open-source-parsers/jsoncpp;branch=master;protocol=h
 inherit cmake ptest
 
 EXTRA_OECMAKE += "-DBUILD_SHARED_LIBS=ON -DBUILD_OBJECT_LIBS=OFF \
-                  ${@bb.utils.contains('PTEST_ENABLED', '1', '-DJSONCPP_WITH_TESTS=ON -DJSONCPP_WITH_POST_BUILD_UNITTEST=OFF', '-DJSONCPP_WITH_TESTS=OFF', d)} \
+                  ${@'-DJSONCPP_WITH_TESTS=ON -DJSONCPP_WITH_POST_BUILD_UNITTEST=OFF' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else '-DJSONCPP_WITH_TESTS=OFF'} \
                   "
 
-DEPENDS += "${@bb.utils.contains('PTEST_ENABLED', '1', 'rsync-native', '', d)}"
+DEPENDS += "${@'rsync-native' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 RDEPENDS:${PN}-ptest += "cmake python3-core"
 
 do_install_ptest () {
diff --git a/meta-oe/recipes-devtools/lapack/lapack_3.12.1.bb b/meta-oe/recipes-devtools/lapack/lapack_3.12.1.bb
index 2734330918..2bbf09df2f 100644
--- a/meta-oe/recipes-devtools/lapack/lapack_3.12.1.bb
+++ b/meta-oe/recipes-devtools/lapack/lapack_3.12.1.bb
@@ -12,13 +12,13 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=d0e7a458f9fcbf0a3ba97cef3128b85d"
 #RUNTIMETARGET:append:pn-gcc-runtime = " libquadmath"
 
 DEPENDS = "libgfortran \
-           ${@bb.utils.contains('PTEST_ENABLED', '1', 'rsync-native', '', d)} \
+           ${@'rsync-native' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
           "
 RDEPENDS:${PN}-ptest += "cmake"
 
 SRCREV = "5ebe92156143a341ab7b14bf76560d30093cfc54"
 SRC_URI = "git://github.com/Reference-LAPACK/lapack.git;protocol=https;branch=master \
-           ${@bb.utils.contains('PTEST_ENABLED', '1', 'file://run-ptest', '', d)} \
+           ${@'file://run-ptest' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
           "
 
 PACKAGECONFIG ?= ""
@@ -26,7 +26,7 @@ PACKAGECONFIG[lapacke] = "-DLAPACKE=ON,-DLAPACKE=OFF"
 PACKAGECONFIG[cblas] = "-DCBLAS=ON,-DCBLAS=OFF"
 
 EXTRA_OECMAKE = " -DBUILD_SHARED_LIBS=ON \
-                  ${@bb.utils.contains('PTEST_ENABLED', '1', ' -DBUILD_TESTING=ON', '', d)} \
+                  ${@' -DBUILD_TESTING=ON' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
                 "
 OECMAKE_GENERATOR = "Unix Makefiles"
 
@@ -68,7 +68,7 @@ do_configure:append(){
                 while read src obj; do echo "$(realpath --relative-to="$src" "$obj")"; done)\2#g" $file
          done
     done
-    if ${@bb.utils.contains('PTEST_ENABLED', '1', 'true', 'false', d)} ; then
+    if ${@'true' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else 'false'} ; then
         for file in `find . -name build.make -path '*TESTING*' -not -path '*MATGEN*'`; do
             sed -i -e "s#\(.*-c \)\(${WORKDIR}\)\(.*.[f|F] \)#\1../../..\3#g" $file
         done
diff --git a/meta-oe/recipes-devtools/microsoft-gsl/microsoft-gsl_5.0.1.bb b/meta-oe/recipes-devtools/microsoft-gsl/microsoft-gsl_5.0.1.bb
index ccb230f959..d15056a3cb 100644
--- a/meta-oe/recipes-devtools/microsoft-gsl/microsoft-gsl_5.0.1.bb
+++ b/meta-oe/recipes-devtools/microsoft-gsl/microsoft-gsl_5.0.1.bb
@@ -20,7 +20,7 @@ EXTRA_OECMAKE += "-DGSL_CXX_STANDARD=17"
 # this is header-only library
 ALLOW_EMPTY:${PN} = "1"
 
-PACKAGECONFIG ??= "${@bb.utils.contains('PTEST_ENABLED', '1', 'ptest','', d)}"
+PACKAGECONFIG ??= "${@'ptest' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[ptest] = "-DGSL_TEST=ON,-DGSL_TEST=OFF,googletest"
 
 # clang disagrees with https://github.com/google/googletest/pull/3457
diff --git a/meta-oe/recipes-devtools/nlohmann-json/nlohmann-json_3.12.0.bb b/meta-oe/recipes-devtools/nlohmann-json/nlohmann-json_3.12.0.bb
index 1dfcc6ad75..349720b05d 100644
--- a/meta-oe/recipes-devtools/nlohmann-json/nlohmann-json_3.12.0.bb
+++ b/meta-oe/recipes-devtools/nlohmann-json/nlohmann-json_3.12.0.bb
@@ -19,7 +19,7 @@ SRCREV_FORMAT .= "_json-test-data"
 
 inherit cmake ptest
 
-EXTRA_OECMAKE += "${@bb.utils.contains('PTEST_ENABLED', '1', '-DJSON_BuildTests=ON -DJSON_TestDataDirectory=${PTEST_PATH}/json_test_data', '-DJSON_BuildTests=OFF', d)}"
+EXTRA_OECMAKE += "${@'-DJSON_BuildTests=ON -DJSON_TestDataDirectory=${PTEST_PATH}/json_test_data' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else '-DJSON_BuildTests=OFF'}"
 
 # nlohmann-json is a header only C++ library, so the main package will be empty.
 ALLOW_EMPTY:${PN} = "1"
diff --git a/meta-oe/recipes-devtools/protobuf/protobuf_7.36.2.bb b/meta-oe/recipes-devtools/protobuf/protobuf_7.36.2.bb
index 6cf50187a7..4b878f6664 100644
--- a/meta-oe/recipes-devtools/protobuf/protobuf_7.36.2.bb
+++ b/meta-oe/recipes-devtools/protobuf/protobuf_7.36.2.bb
@@ -57,7 +57,7 @@ CXXFLAGS:append:mipsarcho32 = " -latomic"
 CXXFLAGS:append:riscv32 = " -latomic"
 
 # The ptests are not buildable now that pkgconf is being used, disable until fixed.
-PTEST_ENABLED = "0"
+PTEST_ENABLED = False
 
 do_compile_ptest() {
 	mkdir -p "${B}/${TEST_SRC_DIR}"
diff --git a/meta-oe/recipes-extended/7zip/bit7z_4.1.0.bb b/meta-oe/recipes-extended/7zip/bit7z_4.1.0.bb
index 77f82c743e..29d3f2d5be 100644
--- a/meta-oe/recipes-extended/7zip/bit7z_4.1.0.bb
+++ b/meta-oe/recipes-extended/7zip/bit7z_4.1.0.bb
@@ -7,7 +7,7 @@ SRC_URI = " \
     git://github.com/rikyoz/bit7z.git;protocol=https;branch=master;tag=v${PV} \
     file://0003-internal-replace-glibc-LFS64-names-with-portable-PO.patch \
     file://0004-bufferqueue-Use-size_t-for-the-memory-usage-counter.patch \
-    ${@bb.utils.contains('PTEST_ENABLED', '1', d.getVar('SRC_URI_PTEST'), 'file://0001-cmake-disable-dependency-inclusion.patch', d)} \
+    ${@d.getVar('SRC_URI_PTEST') if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else 'file://0001-cmake-disable-dependency-inclusion.patch'} \
 "
 
 SRCREV = "c81c6c1cbf44e148cd4b06f4bb69d7ea1e299742"
@@ -22,7 +22,7 @@ SRC_URI_PTEST = " \
     file://0001-cmake-disable-filesystem-gitclone.patch \
     file://0002-tests-CMakeLists.txt-Remove-reference-to-TMPDIR.patch \
 "
-SRCREV_FORMAT = "${@bb.utils.contains('PTEST_ENABLED', '1', 'default_filesystem_testdata_catch2', 'default', d)}"
+SRCREV_FORMAT = "${@'default_filesystem_testdata_catch2' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else 'default'}"
 SRCREV_filesystem = "b99c2aebd5ddd6fb2f190731ba80b949fc3842b5"
 SRCREV_testdata = "4a24af69edf59cd6e737e84e6477ce752ef77bdd"
 TAG_testdata = "1.18.2"
@@ -47,7 +47,7 @@ CXXFLAGS:append:toolchain-gcc = " -Wno-sfinae-incomplete"
 # ghc/filesystem.hpp are reported and the testsuite build enables -Werror.
 CXXFLAGS:append = " -isystem ${B}/cpm_cache/ghc_filesystem/include"
 
-PACKAGECONFIG ??= "${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)}"
+PACKAGECONFIG ??= "${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[tests] = " \
     -DBIT7Z_BUILD_TESTS=ON -DBIT7Z_DISABLE_USE_STD_FILESYSTEM=ON \
     -DBIT7Z_TESTS_USE_SYSTEM_7ZIP=OFF -DBIT7Z_TESTS_7Z_LIBRARY_PATH=${libdir}/lib7z.so \
@@ -71,7 +71,7 @@ do_configure:prepend() {
         bbfatal "ERROR: dependency version mismatch, please update 'TAG_CPM'!"
     fi
 
-    if ${@bb.utils.contains('PTEST_ENABLED', '1', 'true', 'false', d)}; then
+    if ${@'true' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else 'false'}; then
         # use cache instead of download for CPM (CMake's missing package manager)
         mkdir -p ${B}/cpm_cache/cpm/
         cp ${UNPACKDIR}/CPM_${TAG_CPM}.cmake ${B}/cpm_cache/cpm/
diff --git a/meta-oe/recipes-extended/libyang/libyang_6.5.2.bb b/meta-oe/recipes-extended/libyang/libyang_6.5.2.bb
index 7b9cba46a0..8f942c49c3 100644
--- a/meta-oe/recipes-extended/libyang/libyang_6.5.2.bb
+++ b/meta-oe/recipes-extended/libyang/libyang_6.5.2.bb
@@ -21,16 +21,16 @@ DEPENDS = " \
     libpcre2 \
     xxhash \
 "
-DEPENDS += "${@bb.utils.contains('PTEST_ENABLED', '1', 'cmocka', '', d)}"
+DEPENDS += "${@'cmocka' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 PACKAGECONFIG ??= ""
 PACKAGECONFIG[cbor] = "-DCMAKE_DISABLE_FIND_PACKAGE_CBOR=OFF,-DCMAKE_DISABLE_FIND_PACKAGE_CBOR=ON,libcbor"
 
 EXTRA_OECMAKE = "-DCMAKE_BUILD_TYPE=Release"
-EXTRA_OECMAKE += " ${@bb.utils.contains('PTEST_ENABLED', '1', '-DENABLE_TESTS=ON -DENABLE_VALGRIND_TESTS=OFF', '', d)}"
+EXTRA_OECMAKE += " ${@'-DENABLE_TESTS=ON -DENABLE_VALGRIND_TESTS=OFF' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 do_compile:prepend () {
-    if [ ${PTEST_ENABLED} = "1" ]; then
+    if ${@'true' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else 'false'}; then
         sed -i -e 's|${S}|${PTEST_PATH}|g' ${B}/tests/tests_config.h
         sed -i -e 's|${B}|${PTEST_PATH}|g' ${B}/tests/tests_config.h
     fi
diff --git a/meta-oe/recipes-gnome/gcab/gcab_1.6.bb b/meta-oe/recipes-gnome/gcab/gcab_1.6.bb
index 503d25271f..167e3ba6c7 100644
--- a/meta-oe/recipes-gnome/gcab/gcab_1.6.bb
+++ b/meta-oe/recipes-gnome/gcab/gcab_1.6.bb
@@ -16,7 +16,7 @@ inherit gobject-introspection gtk-doc manpages meson ptest-gnome vala
 
 PACKAGECONFIG ??= "\
     ${@bb.utils.contains('USE_NLS', 'yes', 'nls', '', d)} \
-    ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)} \
+    ${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
 "
 PACKAGECONFIG[manpages] = ""
 PACKAGECONFIG[nls] = "-Dnls=true,-Dnls=false"
diff --git a/meta-oe/recipes-gnome/libjcat/libjcat_0.2.6.bb b/meta-oe/recipes-gnome/libjcat/libjcat_0.2.6.bb
index ee49834524..8360b44793 100644
--- a/meta-oe/recipes-gnome/libjcat/libjcat_0.2.6.bb
+++ b/meta-oe/recipes-gnome/libjcat/libjcat_0.2.6.bb
@@ -18,7 +18,7 @@ inherit gobject-introspection gtk-doc meson ptest-gnome vala lib_package
 PACKAGECONFIG ??= "\
     gpg \
     gnutls_pkcs7 \
-    ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)} \
+    ${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
 "
 PACKAGECONFIG[gpg] = "-Dgpg=true,-Dgpg=false,gpgme"
 PACKAGECONFIG[gnutls_pkcs7] = "-Dgnutls_pkcs7=true,-Dgnutls_pkcs7=false,gnutls gnutls-native"
diff --git a/meta-oe/recipes-graphics/openjpeg/openjpeg_2.5.4.bb b/meta-oe/recipes-graphics/openjpeg/openjpeg_2.5.4.bb
index 0fe7a75e52..e6e0f34a8c 100644
--- a/meta-oe/recipes-graphics/openjpeg/openjpeg_2.5.4.bb
+++ b/meta-oe/recipes-graphics/openjpeg/openjpeg_2.5.4.bb
@@ -18,7 +18,7 @@ inherit cmake ptest
 # for multilib
 EXTRA_OECMAKE += "-DOPENJPEG_INSTALL_LIB_DIR=${@d.getVar('baselib').replace('/', '')}"
 
-EXTRA_OECMAKE += "${@bb.utils.contains('PTEST_ENABLED', '1', '-DBUILD_TESTING=ON', '', d)}"
+EXTRA_OECMAKE += "${@'-DBUILD_TESTING=ON' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 FILES:${PN} += "${libdir}/openjpeg*"
 
diff --git a/meta-oe/recipes-kernel/minicoredumper/minicoredumper_2.1.0.bb b/meta-oe/recipes-kernel/minicoredumper/minicoredumper_2.1.0.bb
index 088909b9a2..453935e370 100644
--- a/meta-oe/recipes-kernel/minicoredumper/minicoredumper_2.1.0.bb
+++ b/meta-oe/recipes-kernel/minicoredumper/minicoredumper_2.1.0.bb
@@ -27,7 +27,7 @@ INITSCRIPT_NAME:${PN} = "minicoredumper"
 INITSCRIPT_PARAMS:${PN} = "defaults 89"
 
 EXTRA_OECONF:append = " \
-    ${@bb.utils.contains('PTEST_ENABLED', '1', '--with-minicoredumper_demo', '--without-libminicoredumper', d)} \
+    ${@'--with-minicoredumper_demo' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else '--without-libminicoredumper'} \
 "
 do_install:append() {
     rmdir ${D}${localstatedir}/run
diff --git a/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
index 8086130ad1..a6f8acbbff 100644
--- a/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
+++ b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
@@ -20,7 +20,7 @@ EXTRA_OECMAKE = " \
     -DBUILD_SHARED_LIBS=ON \
     -DWHISPER_USE_SYSTEM_GGML=ON \
     -DWHISPER_BUILD_IS_DEV=OFF \
-    -DWHISPER_BUILD_TESTS=${@bb.utils.contains('PTEST_ENABLED', '1', 'ON', 'OFF', d)} \
+    -DWHISPER_BUILD_TESTS=${@'ON' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else 'OFF'} \
 "
 
 PACKAGECONFIG[ffmpeg] = "-DWHISPER_COMMON_FFMPEG=ON,-DWHISPER_COMMON_FFMPEG=OFF,ffmpeg"
diff --git a/meta-oe/recipes-support/c-ares/c-ares_1.34.9.bb b/meta-oe/recipes-support/c-ares/c-ares_1.34.9.bb
index ae045bc25d..a601e94ed9 100644
--- a/meta-oe/recipes-support/c-ares/c-ares_1.34.9.bb
+++ b/meta-oe/recipes-support/c-ares/c-ares_1.34.9.bb
@@ -9,7 +9,7 @@ SRC_URI = "https://github.com/c-ares/c-ares/releases/download/v${PV}/${BPN}-${PV
            file://run-ptest"
 SRC_URI[sha256sum] = "9364b70a12eb59a06830fb488d9357f90100dff0d98b23ea3593a183d43e6f2f"
 
-PACKAGECONFIG ?= "${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)}"
+PACKAGECONFIG ?= "${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[manpages] = ""
 PACKAGECONFIG[tests] = "-DCARES_BUILD_TESTS=ON,-DCARES_BUILD_TESTS=OFF,googletest"
 
diff --git a/meta-oe/recipes-support/dc/double-conversion_3.4.0.bb b/meta-oe/recipes-support/dc/double-conversion_3.4.0.bb
index be2d531d02..ea91a3ddbc 100644
--- a/meta-oe/recipes-support/dc/double-conversion_3.4.0.bb
+++ b/meta-oe/recipes-support/dc/double-conversion_3.4.0.bb
@@ -18,7 +18,7 @@ EXTRA_OECMAKE = "-DBUILD_SHARED_LIBS=ON"
 # These ptest use ctest (provided by cmake)
 RDEPENDS:${PN}-ptest += "cmake"
 # Build tests only if ptest is enabled
-EXTRA_OECMAKE += "${@bb.utils.contains('PTEST_ENABLED', '1', '-DBUILD_TESTING=ON', '', d)}"
+EXTRA_OECMAKE += "${@'-DBUILD_TESTING=ON' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 do_install_ptest() {
     install -d ${D}${PTEST_PATH}/test
diff --git a/meta-oe/recipes-support/exiv2/exiv2_0.28.9.bb b/meta-oe/recipes-support/exiv2/exiv2_0.28.9.bb
index 287007b3dc..d4c8a496d2 100644
--- a/meta-oe/recipes-support/exiv2/exiv2_0.28.9.bb
+++ b/meta-oe/recipes-support/exiv2/exiv2_0.28.9.bb
@@ -14,7 +14,7 @@ UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit cmake gettext ptest
 
-PACKAGECONFIG ??= "${@bb.utils.contains('PTEST_ENABLED', '1', 'test unittest', '', d)}"
+PACKAGECONFIG ??= "${@'test unittest' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[test] = "-DEXIV2_BUILD_SAMPLES=ON -DEXIV2_ENABLE_WEBREADY=ON"
 PACKAGECONFIG[unittest] = "-DEXIV2_BUILD_UNIT_TESTS=ON -DTEST_FOLDER=${PTEST_PATH},,googletest"
 
diff --git a/meta-oe/recipes-support/freerdp/freerdp3_3.34.2.bb b/meta-oe/recipes-support/freerdp/freerdp3_3.34.2.bb
index a472316646..322878d049 100644
--- a/meta-oe/recipes-support/freerdp/freerdp3_3.34.2.bb
+++ b/meta-oe/recipes-support/freerdp/freerdp3_3.34.2.bb
@@ -20,7 +20,7 @@ PACKAGECONFIG ??= " \
     ${@bb.utils.filter('DISTRO_FEATURES', 'pam pulseaudio wayland x11', d)} \
     ${@bb.utils.contains('LICENSE_FLAGS_ACCEPTED', 'commercial', 'ffmpeg', '', d)} \
     gstreamer cups pcsc \
-    ${@bb.utils.contains('PTEST_ENABLED', '1', 'test', '', d)} \
+    ${@'test' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
 "
 
 EXTRA_OECMAKE = " \
diff --git a/meta-oe/recipes-support/freerdp/freerdp_2.11.8.bb b/meta-oe/recipes-support/freerdp/freerdp_2.11.8.bb
index ffb6deaaa4..3248e4c073 100644
--- a/meta-oe/recipes-support/freerdp/freerdp_2.11.8.bb
+++ b/meta-oe/recipes-support/freerdp/freerdp_2.11.8.bb
@@ -45,7 +45,7 @@ EXTRA_OECMAKE += " \
 
 PACKAGECONFIG ??= " \
     ${@bb.utils.filter('DISTRO_FEATURES', 'directfb pam pulseaudio wayland x11', d)}\
-    ${@bb.utils.contains('PTEST_ENABLED', '1', 'test', '', d)} \
+    ${@'test' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
     alsa gstreamer cups pcsc server \
 "
 
diff --git a/meta-oe/recipes-support/libcereal/libcereal_1.3.2.bb b/meta-oe/recipes-support/libcereal/libcereal_1.3.2.bb
index 55caad8f6e..f5c020d380 100644
--- a/meta-oe/recipes-support/libcereal/libcereal_1.3.2.bb
+++ b/meta-oe/recipes-support/libcereal/libcereal_1.3.2.bb
@@ -33,11 +33,11 @@ inherit cmake pkgconfig ptest
 
 CXXFLAGS:append:toolchain-clang = " -Wno-error=c++11-narrowing-const-reference"
 
-LIBATOMIC:mips = "${@bb.utils.contains('PTEST_ENABLED', '1', '-DCEREAL_THREAD_LIBS="-latomic"', '', d)}"
-LIBATOMIC:riscv32 = "${@bb.utils.contains('PTEST_ENABLED', '1', '-DCEREAL_THREAD_LIBS="-latomic"', '', d)}"
-LIBATOMIC:powerpc = "${@bb.utils.contains('PTEST_ENABLED', '1', '-DCEREAL_THREAD_LIBS="-latomic"', '', d)}"
+LIBATOMIC:mips = "${@'-DCEREAL_THREAD_LIBS="-latomic"' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
+LIBATOMIC:riscv32 = "${@'-DCEREAL_THREAD_LIBS="-latomic"' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
+LIBATOMIC:powerpc = "${@'-DCEREAL_THREAD_LIBS="-latomic"' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
-PACKAGECONFIG ??= "${@bb.utils.contains('PTEST_ENABLED', '1', 'with-tests', '', d)}"
+PACKAGECONFIG ??= "${@'with-tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[with-tests] = "-DWITH_WERROR=OFF -DBUILD_TESTS=ON ${LIBATOMIC},,"
 EXTRA_OECMAKE = "${@bb.utils.contains('DISTRO_FEATURES', 'ptest', '', '-DJUST_INSTALL_CEREAL=ON', d)} \
                  ${@['','-DSKIP_PORTABILITY_TEST=ON'][d.getVar('SITEINFO_BITS') != '32']}"
diff --git a/meta-oe/recipes-support/libgpiod/libgpiod.inc b/meta-oe/recipes-support/libgpiod/libgpiod.inc
index 7559a2c336..0705158af5 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod.inc
+++ b/meta-oe/recipes-support/libgpiod/libgpiod.inc
@@ -12,7 +12,7 @@ SRC_URI += " \
 # Enable cxx bindings by default.
 PACKAGECONFIG ?= " \
     cxx \
-    ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)} \
+    ${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
 "
 
 PACKAGES =+ "${PN}-tools libgpiodcxx"
diff --git a/meta-oe/recipes-support/libgpiod/libgpiod_1.6.5.bb b/meta-oe/recipes-support/libgpiod/libgpiod_1.6.5.bb
index c28483ff7a..d38e4f5dd2 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod_1.6.5.bb
+++ b/meta-oe/recipes-support/libgpiod/libgpiod_1.6.5.bb
@@ -44,7 +44,7 @@ RRECOMMENDS:${PN}-ptest += " \
 "
 RDEPENDS:${PN}-ptest += " \
     python3-packaging \
-    ${@bb.utils.contains('PTEST_ENABLED', '1', 'bats', '', d)} \
+    ${@'bats' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
 "
 
 do_install_ptest:append() {
diff --git a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
index f83dc15eb1..23cac14c5b 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
+++ b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
@@ -116,7 +116,7 @@ GROUPADD_PARAM:${PN}-manager = "--system gpio"
 USERADD_PARAM:${PN}-manager = "--system -M -s /bin/nologin -g gpio gpio-manager"
 
 RDEPENDS:${PN}-ptest += " \
-    ${@bb.utils.contains('PTEST_ENABLED', '1', 'bash ${VIRTUAL-RUNTIME_dbus} glib-2.0-utils libgpiod-manager-cfg shunit2', '', d)} \
+    ${@'bash ${VIRTUAL-RUNTIME_dbus} glib-2.0-utils libgpiod-manager-cfg shunit2' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
 "
 RRECOMMENDS:${PN}-gpiosim += "kernel-module-gpio-sim kernel-module-configfs"
 INSANE_SKIP:${PN}-ptest += "buildpaths"
diff --git a/meta-oe/recipes-support/libmanette/libmanette_0.2.13.bb b/meta-oe/recipes-support/libmanette/libmanette_0.2.13.bb
index ce12760f54..0867759730 100644
--- a/meta-oe/recipes-support/libmanette/libmanette_0.2.13.bb
+++ b/meta-oe/recipes-support/libmanette/libmanette_0.2.13.bb
@@ -16,5 +16,5 @@ inherit meson pkgconfig gobject-introspection ptest vala
 FILES:${PN}-dev =+ "${libdir}/girepository-1.0"
 FILES:${PN}-ptest += "${libexecdir}/installed-tests"
 
-PACKAGECONFIG ??= "${@bb.utils.contains('PTEST_ENABLED', '1', 'test', '', d)}"
+PACKAGECONFIG ??= "${@'test' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[test] = "-Dbuild-tests=true -Dinstall-tests=true,-Dbuild-tests=false -Dinstall-tests=false"
diff --git a/meta-oe/recipes-support/libssh/libssh_0.12.2.bb b/meta-oe/recipes-support/libssh/libssh_0.12.2.bb
index 7126559901..79fb4011ae 100644
--- a/meta-oe/recipes-support/libssh/libssh_0.12.2.bb
+++ b/meta-oe/recipes-support/libssh/libssh_0.12.2.bb
@@ -19,7 +19,7 @@ CVE_PRODUCT = "libssh:libssh"
 
 inherit cmake ptest
 
-PACKAGECONFIG ??= "gcrypt ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)}"
+PACKAGECONFIG ??= "gcrypt ${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[gssapi] = "-DWITH_GSSAPI=1, -DWITH_GSSAPI=0, krb5, "
 PACKAGECONFIG[gcrypt] = "-DWITH_GCRYPT=1, -DWITH_GCRYPT=0, libgcrypt, "
 PACKAGECONFIG[tests] = "-DUNIT_TESTING=1, -DUNIT_TESTING=0, cmocka"
@@ -34,7 +34,7 @@ EXTRA_OECMAKE = " \
     "
 
 do_compile:prepend () {
-    if [ ${PTEST_ENABLED} = "1" ]; then
+    if ${@'true' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else 'false'}; then
         sed -i -e 's|${B}|${PTEST_PATH}|g' ${B}/config.h
         sed -i -e 's|${S}|${PTEST_PATH}|g' ${B}/config.h
     fi
diff --git a/meta-oe/recipes-support/libtinyxml2/libtinyxml2_11.0.0.bb b/meta-oe/recipes-support/libtinyxml2/libtinyxml2_11.0.0.bb
index 009cbaa43d..6917a40873 100644
--- a/meta-oe/recipes-support/libtinyxml2/libtinyxml2_11.0.0.bb
+++ b/meta-oe/recipes-support/libtinyxml2/libtinyxml2_11.0.0.bb
@@ -11,7 +11,7 @@ SRC_URI = "git://github.com/leethomason/tinyxml2.git;branch=master;protocol=http
 
 inherit cmake ptest
 
-EXTRA_OECMAKE += "${@bb.utils.contains('PTEST_ENABLED', '1', '-Dtinyxml2_BUILD_TESTING=ON', '', d)}"
+EXTRA_OECMAKE += "${@'-Dtinyxml2_BUILD_TESTING=ON' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 PACKAGECONFIG ?= "shared-libs"
 PACKAGECONFIG[shared-libs] = "-DBUILD_SHARED_LIBS=ON,-DBUILD_SHARED_LIBS=OFF"
diff --git a/meta-oe/recipes-support/libusb/libusb-compat_0.1.9.bb b/meta-oe/recipes-support/libusb/libusb-compat_0.1.9.bb
index 424e5cce3b..08190f7d79 100644
--- a/meta-oe/recipes-support/libusb/libusb-compat_0.1.9.bb
+++ b/meta-oe/recipes-support/libusb/libusb-compat_0.1.9.bb
@@ -36,7 +36,7 @@ BINCONFIG = "${bindir}/libusb-config"
 inherit autotools pkgconfig binconfig-disabled lib_package ptest
 
 # examples are used as ptest so enable them at configuration if needed
-EXTRA_OECONF += "${@bb.utils.contains('PTEST_ENABLED', '1', '--enable-examples-build', '', d)}"
+EXTRA_OECONF += "${@'--enable-examples-build' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 # Move test binaries out of bindir to avoid clashing with a "real" lsusb.
 do_install_ptest() {
diff --git a/meta-oe/recipes-support/poco/poco_1.15.4.bb b/meta-oe/recipes-support/poco/poco_1.15.4.bb
index 43151a0095..84d37f91ff 100644
--- a/meta-oe/recipes-support/poco/poco_1.15.4.bb
+++ b/meta-oe/recipes-support/poco/poco_1.15.4.bb
@@ -74,7 +74,7 @@ PACKAGECONFIG[SevenZip] = "-DENABLE_SEVENZIP=ON,-DENABLE_SEVENZIP=OFF"
 
 EXTRA_OECMAKE = "-DCMAKE_BUILD_TYPE=RelWithDebInfo -DPOCO_UNBUNDLED=ON \
                   -DLIB_SUFFIX=${@d.getVar('baselib').replace('lib', '')} \
-                 ${@bb.utils.contains('PTEST_ENABLED', '1', '-DENABLE_TESTS=ON ', '', d)}"
+                 ${@'-DENABLE_TESTS=ON ' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 # For the native build we want to use the bundled version
 EXTRA_OECMAKE:append:class-native = " -DPOCO_UNBUNDLED=OFF"
diff --git a/meta-oe/recipes-support/re2/re2_2025.11.05.bb b/meta-oe/recipes-support/re2/re2_2025.11.05.bb
index e7f1aa4bfd..9b60dc5e34 100644
--- a/meta-oe/recipes-support/re2/re2_2025.11.05.bb
+++ b/meta-oe/recipes-support/re2/re2_2025.11.05.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=3b5c31eb512bdf3cb11ffd5713963760"
 SRCREV = "927f5d53caf8111721e734cf24724686bb745f55"
 
 SRC_URI = "git://github.com/google/re2.git;branch=main;protocol=https;tag=2025-11-05 \
-           ${@bb.utils.contains('PTEST_ENABLED', '1', 'file://run-ptest', '', d)} \
+           ${@'file://run-ptest' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
           "
 
 UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+(-\d+)+)"
@@ -19,14 +19,14 @@ UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+(-\d+)+)"
 # genuinely newer upstream tag still shows up as KNOWN_BROKEN.
 UPSTREAM_VERSION_UNKNOWN = True
 
-DEPENDS = "abseil-cpp ${@bb.utils.contains('PTEST_ENABLED', '1', 'gtest googlebenchmark', '', d)}"
+DEPENDS = "abseil-cpp ${@'gtest googlebenchmark' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 inherit cmake ptest
 RDEPENDS:${PN}-ptest += "cmake sed"
 
 EXTRA_OECMAKE += " \
 	-DBUILD_SHARED_LIBS=ON \
-	${@bb.utils.contains('PTEST_ENABLED', '1', '-DRE2_BUILD_TESTING=ON', '-DRE2_BUILD_TESTING=OFF', d)} \
+	${@'-DRE2_BUILD_TESTING=ON' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else '-DRE2_BUILD_TESTING=OFF'} \
 "
 # | riscv32-yoe-linux-ld.lld: error: undefined reference: __atomic_load_8
 # | >>> referenced by libtesting.so (disallowed by --no-allow-shlib-undefined)
diff --git a/meta-oe/recipes-support/tbb/tbb_2023.2.0.bb b/meta-oe/recipes-support/tbb/tbb_2023.2.0.bb
index 7958fe956d..d35d22e59d 100644
--- a/meta-oe/recipes-support/tbb/tbb_2023.2.0.bb
+++ b/meta-oe/recipes-support/tbb/tbb_2023.2.0.bb
@@ -27,7 +27,7 @@ inherit cmake pkgconfig ptest
 
 # test build fails, error: 'mallinfo mallinfo()' is deprecated
 EXTRA_OECMAKE += " \
-                    -DTBB_TEST=${@bb.utils.contains('PTEST_ENABLED', '1', 'ON', 'OFF', d)} \
+                    -DTBB_TEST=${@'ON' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else 'OFF'} \
                     -DCMAKE_BUILD_TYPE=Release \
                     -DTBB_STRICT=OFF \
                     -DTBB_DISABLE_HWLOC_AUTOMATIC_SEARCH=OFF \
diff --git a/meta-oe/recipes-support/uriparser/uriparser_1.0.3.bb b/meta-oe/recipes-support/uriparser/uriparser_1.0.3.bb
index 1ef8b15553..2982194ced 100644
--- a/meta-oe/recipes-support/uriparser/uriparser_1.0.3.bb
+++ b/meta-oe/recipes-support/uriparser/uriparser_1.0.3.bb
@@ -16,7 +16,7 @@ inherit cmake github-releases ptest
 
 UPSTREAM_CHECK_REGEX = "releases/tag/${BPN}-(?P<pver>\d+(\.\d+)+)"
 
-PACKAGECONFIG = "${@bb.utils.contains('PTEST_ENABLED', '1', 'test', '', d)} "
+PACKAGECONFIG = "${@'test' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} "
 PACKAGECONFIG[test] = "-DURIPARSER_BUILD_TESTS:BOOL=ON, -DURIPARSER_BUILD_TESTS:BOOL=OFF, googletest"
 
 EXTRA_OECMAKE += " \
diff --git a/meta-oe/recipes-support/utf8proc/utf8proc_2.12.0.bb b/meta-oe/recipes-support/utf8proc/utf8proc_2.12.0.bb
index b151550c34..f153dceedf 100644
--- a/meta-oe/recipes-support/utf8proc/utf8proc_2.12.0.bb
+++ b/meta-oe/recipes-support/utf8proc/utf8proc_2.12.0.bb
@@ -18,7 +18,7 @@ inherit cmake ptest
 
 EXTRA_OECMAKE = "\
     -DBUILD_SHARED_LIBS=ON \
-    ${@bb.utils.contains('PTEST_ENABLED', '1', '-DBUILD_TESTING=ON -DUTF8PROC_ENABLE_TESTING=ON ', '', d)} \
+    ${@'-DBUILD_TESTING=ON -DUTF8PROC_ENABLE_TESTING=ON ' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
 "
 
 do_install_ptest() {
diff --git a/meta-oe/recipes-support/xdg-dbus-proxy/xdg-dbus-proxy_0.1.9.bb b/meta-oe/recipes-support/xdg-dbus-proxy/xdg-dbus-proxy_0.1.9.bb
index 1a65874155..dab807daab 100644
--- a/meta-oe/recipes-support/xdg-dbus-proxy/xdg-dbus-proxy_0.1.9.bb
+++ b/meta-oe/recipes-support/xdg-dbus-proxy/xdg-dbus-proxy_0.1.9.bb
@@ -20,7 +20,7 @@ SRCREV = "72b40c8f6d9d585cfbdb249690724f740d207087"
 
 CVE_STATUS[CVE-2026-34080] = "fixed-version: fixed in 0.1.7"
 
-PACKAGECONFIG = "${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)}"
+PACKAGECONFIG = "${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[tests] = "-Dtests=true -Dinstalled_tests=true,-Dtests=false -Dinstalled_tests=false"
 
 RDEPENDS:${PN}-ptest += "${VIRTUAL-RUNTIME_dbus}"
diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
index bf5d0a09c1..93a9c0cfcd 100644
--- a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
+++ b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
@@ -52,7 +52,7 @@ RDEPENDS:${PN}-ptest += "${PN}-dev"
 INSANE_SKIP:${PN}-ptest += "dev-deps"
 
 # The ptests are not buildable now that pkgconf is being used, disable until fixed.
-PTEST_ENABLED = "0"
+PTEST_ENABLED = False
 
 PTEST_EXTRA_ARGS = "top_srcdir=${S} top_builddir=${B}"
 
diff --git a/meta-oe/recipes-support/xrdp/xrdp_0.10.6.1.bb b/meta-oe/recipes-support/xrdp/xrdp_0.10.6.1.bb
index 396d769d1f..fd9576b4ee 100644
--- a/meta-oe/recipes-support/xrdp/xrdp_0.10.6.1.bb
+++ b/meta-oe/recipes-support/xrdp/xrdp_0.10.6.1.bb
@@ -24,7 +24,7 @@ UPSTREAM_CHECK_REGEX = "releases/tag/v(?P<pver>\d+(\.\d+)+)"
 
 CFLAGS += " -Wno-deprecated-declarations"
 
-PACKAGECONFIG ??= "fuse ${@bb.utils.contains('PTEST_ENABLED', '1', 'test', '', d)}"
+PACKAGECONFIG ??= "fuse ${@'test' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[fuse] = " --enable-fuse, --disable-fuse, fuse3"
 PACKAGECONFIG[test] = " --enable-tests, , libcheck cmocka"
 
diff --git a/meta-oe/recipes-test/cmocka/cmocka_2.0.5.bb b/meta-oe/recipes-test/cmocka/cmocka_2.0.5.bb
index cf9e3043d0..89e2e40ded 100644
--- a/meta-oe/recipes-test/cmocka/cmocka_2.0.5.bb
+++ b/meta-oe/recipes-test/cmocka/cmocka_2.0.5.bb
@@ -15,7 +15,7 @@ UPSTREAM_CHECK_GITTAGREGEX = "${BPN}-(?P<pver>\d+(\.\d+)+)"
 
 inherit cmake ptest
 
-EXTRA_OECMAKE += "${@bb.utils.contains('PTEST_ENABLED', '1', '-DCMAKE_BUILD_TYPE=Debug -DUNIT_TESTING=ON', '', d)}"
+EXTRA_OECMAKE += "${@'-DCMAKE_BUILD_TYPE=Debug -DUNIT_TESTING=ON' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 # Use -Wl,wrap linker flag, which does not work with LTO
 LTO = ""
 
diff --git a/meta-oe/recipes-test/cunit/cunit_2.1-3.bb b/meta-oe/recipes-test/cunit/cunit_2.1-3.bb
index 2cf31d2ad7..40c129d5c0 100644
--- a/meta-oe/recipes-test/cunit/cunit_2.1-3.bb
+++ b/meta-oe/recipes-test/cunit/cunit_2.1-3.bb
@@ -20,7 +20,7 @@ EXTRA_OECONF = "--enable-memtrace --enable-automated --enable-basic --enable-con
 
 TESTBIN = "/CUnit/Sources/Test/test_cunit"
 
-PACKAGECONFIG ?= "${@bb.utils.contains('PTEST_ENABLED', '1', 'test','', d)} \
+PACKAGECONFIG ?= "${@'test' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
                  "
 
 PACKAGECONFIG[test] = "--enable-test,,,"
diff --git a/meta-oe/recipes-test/googletest/googletest_1.18.0.bb b/meta-oe/recipes-test/googletest/googletest_1.18.0.bb
index 3be3e37f72..7153d28341 100644
--- a/meta-oe/recipes-test/googletest/googletest_1.18.0.bb
+++ b/meta-oe/recipes-test/googletest/googletest_1.18.0.bb
@@ -17,9 +17,9 @@ inherit cmake pkgconfig ptest
 #
 PACKAGECONFIG[shared] = "-DBUILD_SHARED_LIBS=ON,-DBUILD_SHARED_LIBS=OFF,,"
 
-EXTRA_OECMAKE += "${@bb.utils.contains('PTEST_ENABLED', '1', '-Dgtest_build_tests=ON -Dgmock_build_tests=ON', '', d)}"
+EXTRA_OECMAKE += "${@'-Dgtest_build_tests=ON -Dgmock_build_tests=ON' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
-DEPENDS += "${@bb.utils.contains('PTEST_ENABLED', '1', 'rsync-native', '', d)}"
+DEPENDS += "${@'rsync-native' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 CXXFLAGS:append = " -fPIC"
 
-- 
2.47.3

