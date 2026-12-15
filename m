Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98929.1797338463061484416
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:41:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=aEwNkQCf;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.43, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso7049885e9.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 04:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797338461; x=1797943261; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nQXRiNy7X0gLLIp9xwT6A6zq43cCrcnd/ZlxFLKh4Qc=;
        b=aEwNkQCf/utE3G5rFWbQizBrsbirDo6PwtKQVNyhrXxwx7xufCLgZpeG16TijEykvc
         xFqnxYSfILjI/Yn/0xMMVpxgwaRKku4J56LWDJU658ci7qQlrIrXyQjvawAMJYmLtVT4
         +CHR1CTrEvUzoMD8wtcaIXCCOkOa/5glrgYU8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338461; x=1797943261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nQXRiNy7X0gLLIp9xwT6A6zq43cCrcnd/ZlxFLKh4Qc=;
        b=xhWSRQRKWzqyvT5wLTmIfj5eIwUbN7yxZhSkldh48vfVr5hty85aUM9M5ToL52Hfrj
         TUmkey5saoBMozyh/9utzbpBHe5Th3k1mjprrdRsfh71dK2H6SMNg3xEiHrB2+R0v/Rr
         YGq1edt//WNIbBjbl2p4GKZKejxnTlw/h2vtjxXFX3LdiFJFv9cvUlNnoLJu8LA+3LXa
         g4/o8mwEtWHzFIWxPLkFdTbP4yx0IKdElRohQtv6ksMsNJMwfnqx/lnFnUyu+SDbom4l
         HfA7n8601TZ2qBi+zknlzOQ2IwhfqaVQ2a+oRHDXO7frNzcczE8d485JtJf/cVtOSxKp
         Wzaw==
X-Gm-Message-State: AB4q+uHcUtgT7DeNzzQzy4d//CxT8C60dD/WaTW33HpBFt3Sv4YR9FIp
	yOUqkzkZrTo/AmxRwho+oILmEGqgh68rQgkF/iCq1udMNJy48F5qggfefGHhdIlwV1iwlW5/bsB
	j6u6gV2w=
X-Gm-Gg: AZFdTZf4N3qB6zOLBznKKC6OxISYfxUHljcuetSNITy2oRLc7kgHxx08I9qg83lNErB
	cVAFcbIy1H5G0Aib9OxvzWule7Fum2rLz5+EdYUPLasS/fllJQkiUZDVaE1NJO4hvjC9dO0w9GD
	WWxUNNYjAFSO26EQaCx8UnmJy9Q3RIWLxigrVVIJldWiTa9JSdYuDgX2b4BmwLdkReLKUQrsVYI
	mhCpFpGk7evR4d45qon4leZh6k1YAn/0v9TqNV/Eor9BSjLzcE0kpkB58xKCJnndZW0r7JSdj7B
	umrJUqEwEIU7MzyBNfh9VbbR2OlpbeshEKi4doa16HVAt2/8hnD6Lp/fCs57zAriQNByZoABIBM
	ioVg6L+HMP3QXPRep9dCnlPxHBv7PcNHa96bG8Bb8R5rg3/Hn7RcfvLDE72OHf3ach1Z9YIW8Tg
	DDNY50A8cYSBBpMkCQeeizhZvMfYXb7+DcChnc3NMCl9Vdy8w+z6eDbqpIJ7H7L2mov/Th7d9n/
	OfklfxhJJmL5QN+5Vb7tYWx6xwzdS4NO13bPHTzth5hA3dO/TUKnjS+JtEW703JyWzZbgffqfuk
	fGPyte56t5XRylDHyhCveaBayLTZoAX9FVw91Y9nPPEZs1KbjLXE7ELl
X-Received: by 2002:a05:600c:3f08:b0:4bd:83a7:2fec with SMTP id 5b1f17b1804b1-4bd8c4ec3bemr33223345e9.25.1797338460332;
        Tue, 15 Dec 2026 04:41:00 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88446966sm75898515e9.0.2026.12.15.04.40.59
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:40:59 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 6/9] meta-oe: Use booleans for more variables
Date: Tue, 15 Dec 2026 12:40:47 +0000
Message-ID: <20261215124050.260560-6-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
References: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 12:41:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134463
Content-Type: text/plain; charset="utf-8"

Convert EXCLUDE_FROM_WORLD, INHIBIT_DEFAULT_DEPS, INHIBIT_PACKAGE_DEBUG_SPLIT,
SSTATE_SKIP_CREATION, CLEANBROKEN, UPSTREAM_CHECK_COMMITS and UPSTREAM_VERSION_UNKNOWN
to boolean values to match OE-Core/Bitbake changes.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-oe/classes/fitimage.bbclass                              | 4 ++--
 .../meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb         | 2 +-
 .../meta-oe-python/recipes-multimedia/kmsxx/kmsxx_git.bb      | 2 +-
 meta-oe/recipes-benchmark/coremark-pro/coremark-pro_git.bb    | 2 +-
 meta-oe/recipes-benchmark/coremark/coremark_git.bb            | 2 +-
 meta-oe/recipes-benchmark/cpuburn/cpuburn-arm_git.bb          | 2 +-
 meta-oe/recipes-benchmark/libc-bench/libc-bench_git.bb        | 2 +-
 meta-oe/recipes-benchmark/libhugetlbfs/libhugetlbfs_2.24.bb   | 2 +-
 meta-oe/recipes-benchmark/osbench/osbench_git.bb              | 2 +-
 meta-oe/recipes-benchmark/ramspeed-smp/ramspeed-smp_git.bb    | 2 +-
 meta-oe/recipes-benchmark/ramspeed/ramspeed_git.bb            | 2 +-
 meta-oe/recipes-benchmark/s-suite/s-suite_git.bb              | 2 +-
 meta-oe/recipes-benchmark/sockperf/sockperf_git.bb            | 2 +-
 meta-oe/recipes-benchmark/tinymembench/tinymembench_git.bb    | 2 +-
 meta-oe/recipes-benchmark/wrk2/wrk2_git.bb                    | 2 +-
 meta-oe/recipes-bsp/con2fbmap/con2fbmap_git.bb                | 2 +-
 meta-oe/recipes-bsp/firmwared/firmwared_git.bb                | 2 +-
 meta-oe/recipes-bsp/i2cdev/i2cdev_git.bb                      | 2 +-
 meta-oe/recipes-bsp/lm_sensors/lmsensors_3.6.2.bb             | 2 +-
 meta-oe/recipes-bsp/pointercal/pointercal_0.0.bb              | 2 +-
 meta-oe/recipes-connectivity/usbmuxd/usbmuxd_git.bb           | 2 +-
 .../wifi-test-suite/wifi-test-suite_10.10.1.bb                | 2 +-
 meta-oe/recipes-core/dbus/dbus-daemon-proxy_git.bb            | 2 +-
 meta-oe/recipes-core/images/meta-oe-image-ptest-all.bb        | 2 +-
 meta-oe/recipes-core/musl-rpmatch/musl-rpmatch_git.bb         | 2 +-
 meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb    | 2 +-
 meta-oe/recipes-core/pim435/pim435_git.bb                     | 2 +-
 .../recipes-core/uutils-coreutils/uutils-coreutils_0.13.0.bb  | 2 +-
 meta-oe/recipes-crypto/libmcrypt/libmcrypt_2.5.8.bb           | 2 +-
 meta-oe/recipes-devtools/aer-inject/aer-inject_1.0.bb         | 2 +-
 meta-oe/recipes-devtools/cppgenerate/cppgenerate_0.3.bb       | 2 +-
 meta-oe/recipes-devtools/ctags/ctags_6.2.20261206.0.bb        | 2 +-
 meta-oe/recipes-devtools/exprtk/exprtk_git.bb                 | 2 +-
 .../kconfig-frontends/kconfig-frontends_4.11.0.1.bb           | 2 +-
 meta-oe/recipes-devtools/lapack/lapack_3.12.1.bb              | 2 +-
 meta-oe/recipes-devtools/libubox/libubox_git.bb               | 2 +-
 meta-oe/recipes-devtools/luajit/luajit_git.bb                 | 2 +-
 meta-oe/recipes-devtools/musl/musl-nscd_git.bb                | 2 +-
 meta-oe/recipes-devtools/nlohmann-fifo/nlohmann-fifo_git.bb   | 2 +-
 meta-oe/recipes-devtools/octave/octave_11.3.0.bb              | 2 +-
 meta-oe/recipes-devtools/pcimem/pcimem_2.0.bb                 | 2 +-
 meta-oe/recipes-devtools/protobuf/protobuf_7.36.2.bb          | 2 +-
 meta-oe/recipes-devtools/serialcheck/serialcheck_1.0.0.bb     | 2 +-
 meta-oe/recipes-devtools/spdm-utils/spdm-utils_0.7.2.bb       | 2 +-
 meta-oe/recipes-devtools/ssd1306/ssd1306_git.bb               | 2 +-
 meta-oe/recipes-devtools/suitesparse/suitesparse_7.14.1.bb    | 2 +-
 meta-oe/recipes-devtools/xmlrpc-c/xmlrpc-c_1.64.0.bb          | 4 ++--
 meta-oe/recipes-extended/hplip/hplip_3.26.10.bb               | 2 +-
 meta-oe/recipes-extended/libbacktrace/libbacktrace_git.bb     | 2 +-
 meta-oe/recipes-extended/minifi-cpp/minifi-cpp_1.1.0.bb       | 2 +-
 meta-oe/recipes-extended/nana/nana_git.bb                     | 2 +-
 meta-oe/recipes-extended/newt/libnewt_0.52.25.bb              | 2 +-
 meta-oe/recipes-extended/pam/pam-plugin-ccreds_11.bb          | 2 +-
 meta-oe/recipes-extended/pam/pam-radius_3.0.0.bb              | 2 +-
 meta-oe/recipes-extended/qad/qad_git.bb                       | 2 +-
 meta-oe/recipes-extended/rarpd/rarpd_ss981107.bb              | 2 +-
 meta-oe/recipes-extended/socketcan/socketcand_git.bb          | 2 +-
 meta-oe/recipes-extended/tipcutils/tipcutils_3.0.7.bb         | 2 +-
 meta-oe/recipes-extended/zip/zip_3.0.bb                       | 2 +-
 meta-oe/recipes-extended/zsync/zsync-curl_git.bb              | 2 +-
 .../framebuffer-vncserver/framebuffer-vncserver_git.bb        | 2 +-
 meta-oe/recipes-graphics/ktx-software/ktx-software_5.0.0.bb   | 2 +-
 meta-oe/recipes-graphics/libmng/libmng_2.0.3.bb               | 2 +-
 meta-oe/recipes-graphics/lvgl/lvgl-demo-fb_9.6.0.bb           | 2 +-
 .../panel-mipi-dbi/panel-mipi-dbi-native_git.bb               | 2 +-
 .../parallel-deqp-runner/parallel-deqp-runner_git.bb          | 2 +-
 meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb         | 2 +-
 meta-oe/recipes-graphics/ttf-fonts/ttf-mplus_git.bb           | 2 +-
 meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_2.057.bb    | 2 +-
 meta-oe/recipes-graphics/ttf-fonts/ttf.inc                    | 2 +-
 meta-oe/recipes-graphics/xscreensaver/xscreensaver_6.15.bb    | 2 +-
 meta-oe/recipes-kernel/blktests/blktests.bb                   | 2 +-
 .../broadcom-bt-firmware_12.0.1.1105_p3.bb                    | 2 +-
 meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb     | 4 ++--
 meta-oe/recipes-multimedia/v4l2apps/yavta_git.bb              | 2 +-
 meta-oe/recipes-navigation/gpsd/gpsd_3.28.bb                  | 2 +-
 meta-oe/recipes-security/spdm-emu/spdm-emu_git.bb             | 2 +-
 .../spectre-meltdown-checker_26.36.0913490.bb                 | 2 +-
 .../recipes-support/ace-cloud-editor/ace-cloud-editor_git.bb  | 2 +-
 meta-oe/recipes-support/devmem2/devmem2_2.0.bb                | 2 +-
 meta-oe/recipes-support/epeg/epeg_git.bb                      | 2 +-
 meta-oe/recipes-support/gnulib/gnulib_202607.bb               | 2 +-
 meta-oe/recipes-support/hunspell/hunspell-dictionaries.bb     | 2 +-
 meta-oe/recipes-support/idevicerestore/idevicerestore_git.bb  | 2 +-
 meta-oe/recipes-support/libatasmart/libatasmart_0.19.bb       | 2 +-
 meta-oe/recipes-support/libmimetic/libmimetic_0.9.8.bb        | 2 +-
 meta-oe/recipes-support/mailcap/mailcap_2.1.54.bb             | 2 +-
 meta-oe/recipes-support/mcelog/mce-inject_git.bb              | 2 +-
 meta-oe/recipes-support/mcelog/mce-test_git.bb                | 2 +-
 meta-oe/recipes-support/media-types/media-types_14.0.0.bb     | 2 +-
 meta-oe/recipes-support/pidgin/funyahoo-plusplus_git.bb       | 2 +-
 meta-oe/recipes-support/pidgin/icyque_git.bb                  | 2 +-
 meta-oe/recipes-support/poppler/poppler-data_0.4.12.bb        | 2 +-
 meta-oe/recipes-support/re2/re2_2025.11.05.bb                 | 2 +-
 meta-oe/recipes-support/reboot-mode/reboot-mode_git.bb        | 2 +-
 meta-oe/recipes-support/serial-utils/pty-forward-native.bb    | 2 +-
 meta-oe/recipes-support/serial-utils/serial-forward_git.bb    | 2 +-
 meta-oe/recipes-support/smarty/smarty_5.9.1.bb                | 4 ++--
 meta-oe/recipes-support/usbids/usbids_2026.11.25.bb           | 2 +-
 meta-oe/recipes-support/utouch/utouch-evemu_git.bb            | 2 +-
 .../vboxguestdrivers/vboxguestdrivers_7.2.22.bb               | 2 +-
 .../websocketpp/websocketpp_0.8.4-cpprest-lts.bb              | 2 +-
 meta-oe/recipes-support/zile/zile_2.6.4.bb                    | 2 +-
 meta-oe/recipes-test/cunit/cunit_2.1-3.bb                     | 2 +-
 meta-oe/recipes-test/fbtest/fb-test_1.1.0.bb                  | 2 +-
 .../recipes-test/linux-serial-test/linux-serial-test_git.bb   | 2 +-
 meta-oe/recipes-test/pm-qa/pm-qa_git.bb                       | 2 +-
 meta-oe/recipes-test/syzkaller/syzkaller_git.bb               | 2 +-
 108 files changed, 112 insertions(+), 112 deletions(-)

diff --git a/meta-oe/classes/fitimage.bbclass b/meta-oe/classes/fitimage.bbclass
index 2cdc930ee6..f475efd57f 100644
--- a/meta-oe/classes/fitimage.bbclass
+++ b/meta-oe/classes/fitimage.bbclass
@@ -81,7 +81,7 @@ do_compile[noexec] = True
 do_install[noexec] = True
 deltask do_populate_sysroot
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 DEPENDS = "u-boot-mkimage-native dtc-native"
 
@@ -551,7 +551,7 @@ ITS_LINK_NAME ?= "${PN}-${KERNEL_ARTIFACT_LINK_NAME}"
 FITIMAGE_IMAGE_NAME ?= "fitImage-${PN}-${KERNEL_FIT_NAME}${KERNEL_FIT_BIN_EXT}"
 FITIMAGE_IMAGE_LINK_NAME ?= "fitImage-${PN}-${KERNEL_FIT_LINK_NAME}"
 
-SSTATE_SKIP_CREATION:task-deploy = '1'
+SSTATE_SKIP_CREATION:task-deploy = True
 
 do_deploy() {
     bbnote 'Copying fit-image.its source file...'
diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
index 40375ef6d9..db9a4a81ae 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
@@ -57,7 +57,7 @@ EXTRA_OECMAKE += "-DTEST_ASSET_DIR=${PTEST_PATH}/tests/cc"
 
 # Avoid stripping debuginfo.so to fix some tests.
 INHIBIT_PACKAGE_STRIP = "1"
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
 do_install:append() {
         sed -e 's@#!/usr/bin/env python@#!/usr/bin/env python3@g' \
diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-multimedia/kmsxx/kmsxx_git.bb b/meta-oe/dynamic-recipes/meta-oe-python/recipes-multimedia/kmsxx/kmsxx_git.bb
index 56d5d71b7d..5b647879f6 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-multimedia/kmsxx/kmsxx_git.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-multimedia/kmsxx/kmsxx_git.bb
@@ -13,7 +13,7 @@ SRC_URI = "git://github.com/tomba/kmsxx.git;protocol=https;branch=${BRANCH}"
 SRCREV = "e0d593d298a3590d306bdf850cf0295d078fbf73"
 
 # Upstream repo does not tag and publishes no releases
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 PACKAGES =+ "${PN}-python"
 
diff --git a/meta-oe/recipes-benchmark/coremark-pro/coremark-pro_git.bb b/meta-oe/recipes-benchmark/coremark-pro/coremark-pro_git.bb
index 545cc45e09..ae37e01f52 100644
--- a/meta-oe/recipes-benchmark/coremark-pro/coremark-pro_git.bb
+++ b/meta-oe/recipes-benchmark/coremark-pro/coremark-pro_git.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.md;md5=c84d8f508b20d579641ad151a79a8bf3"
 SRC_URI = "git://github.com/eembc/coremark-pro.git;branch=main;protocol=https"
 SRCREV = "4832cc67b0926c7a80a4b7ce0ce00f4640ea6bec"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 # Apply patch to allow cross-compilation
 SRC_URI += "file://0001-allow-toolchain-override.patch \
diff --git a/meta-oe/recipes-benchmark/coremark/coremark_git.bb b/meta-oe/recipes-benchmark/coremark/coremark_git.bb
index 39beebe468..97e20e0c4e 100644
--- a/meta-oe/recipes-benchmark/coremark/coremark_git.bb
+++ b/meta-oe/recipes-benchmark/coremark/coremark_git.bb
@@ -9,7 +9,7 @@ SRCREV = "1f483d5b8316753a742cbf5590caf5bd0a4e4777"
 
 # PV is just "git", so it can never be compared against the single upstream
 # release tag (v1.01). SRCREV is pinned to main HEAD, so track commits.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit pkgconfig
 
diff --git a/meta-oe/recipes-benchmark/cpuburn/cpuburn-arm_git.bb b/meta-oe/recipes-benchmark/cpuburn/cpuburn-arm_git.bb
index fc9c442c74..022c35ab03 100644
--- a/meta-oe/recipes-benchmark/cpuburn/cpuburn-arm_git.bb
+++ b/meta-oe/recipes-benchmark/cpuburn/cpuburn-arm_git.bb
@@ -15,7 +15,7 @@ SRC_URI = "git://github.com/ssvb/cpuburn-arm.git;branch=master;protocol=https \
            file://0003-burn.S-Remove-.func-.endfunc.patch \
            "
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 do_compile() {
 
diff --git a/meta-oe/recipes-benchmark/libc-bench/libc-bench_git.bb b/meta-oe/recipes-benchmark/libc-bench/libc-bench_git.bb
index 015ba7e275..ffb23aa1e5 100644
--- a/meta-oe/recipes-benchmark/libc-bench/libc-bench_git.bb
+++ b/meta-oe/recipes-benchmark/libc-bench/libc-bench_git.bb
@@ -14,7 +14,7 @@ SRC_URI = "git://git.musl-libc.org/git/libc-bench;protocol=https;branch=master \
            "
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 # i686-yoe-linux-ld.lld: error: undefined symbol: __addtf3
 LDFLAGS:append:libc-glibc:toolchain-clang:x86 = " --rtlib=libgcc --unwindlib=libgcc"
diff --git a/meta-oe/recipes-benchmark/libhugetlbfs/libhugetlbfs_2.24.bb b/meta-oe/recipes-benchmark/libhugetlbfs/libhugetlbfs_2.24.bb
index 10f0764236..adf7d15cb2 100644
--- a/meta-oe/recipes-benchmark/libhugetlbfs/libhugetlbfs_2.24.bb
+++ b/meta-oe/recipes-benchmark/libhugetlbfs/libhugetlbfs_2.24.bb
@@ -81,4 +81,4 @@ FILES:${PN}-tests += "${libdir}/libhugetlbfs/tests"
 INSANE_SKIP:${PN} = "dev-so"
 
 INHIBIT_PACKAGE_STRIP = "1"
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
diff --git a/meta-oe/recipes-benchmark/osbench/osbench_git.bb b/meta-oe/recipes-benchmark/osbench/osbench_git.bb
index 09ac33cece..a490e93a42 100644
--- a/meta-oe/recipes-benchmark/osbench/osbench_git.bb
+++ b/meta-oe/recipes-benchmark/osbench/osbench_git.bb
@@ -9,7 +9,7 @@ SRC_URI = "git://gitlab.com/mbitsnbites/osbench.git;protocol=https;branch=master
 SRCREV = "c59c7c58649162c33250a326ca8fa582b520a29e"
 
 # Upstream repo does not tag or publish releases
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit meson
 
diff --git a/meta-oe/recipes-benchmark/ramspeed-smp/ramspeed-smp_git.bb b/meta-oe/recipes-benchmark/ramspeed-smp/ramspeed-smp_git.bb
index e13ce26ae2..90897799e0 100644
--- a/meta-oe/recipes-benchmark/ramspeed-smp/ramspeed-smp_git.bb
+++ b/meta-oe/recipes-benchmark/ramspeed-smp/ramspeed-smp_git.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENCE;md5=92cffec6695a20eab8d0e4770f4e9353"
 SRC_URI = "git://github.com/cruvolo/ramspeed-smp.git;protocol=https;branch=master"
 SRCREV = "2011a256caa6a0ccdb88cb8c6b1e69c8f782b729"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 do_compile() {
     ${CC} ${CFLAGS} ${LDFLAGS} \
diff --git a/meta-oe/recipes-benchmark/ramspeed/ramspeed_git.bb b/meta-oe/recipes-benchmark/ramspeed/ramspeed_git.bb
index 5e1b59b812..e84f0fd1bb 100644
--- a/meta-oe/recipes-benchmark/ramspeed/ramspeed_git.bb
+++ b/meta-oe/recipes-benchmark/ramspeed/ramspeed_git.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENCE;md5=92cffec6695a20eab8d0e4770f4e9353"
 SRC_URI = "git://github.com/cruvolo/ramspeed.git;protocol=https;branch=master"
 SRCREV = "f3a766dc4f89cee97b5283d5c6bdf8b8e3474813"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 do_compile() {
     ${CC} ${CFLAGS} ${LDFLAGS} \
diff --git a/meta-oe/recipes-benchmark/s-suite/s-suite_git.bb b/meta-oe/recipes-benchmark/s-suite/s-suite_git.bb
index d7aa1cf166..7c8e07cae5 100644
--- a/meta-oe/recipes-benchmark/s-suite/s-suite_git.bb
+++ b/meta-oe/recipes-benchmark/s-suite/s-suite_git.bb
@@ -8,7 +8,7 @@ SRC_URI = "git://github.com/Algodev-github/S.git;protocol=https;branch=master"
 
 # Current PV is not a git tag but a Readme content, track commits to detect
 # upstream updates
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 # installing in /opt/S-suite since the package has
diff --git a/meta-oe/recipes-benchmark/sockperf/sockperf_git.bb b/meta-oe/recipes-benchmark/sockperf/sockperf_git.bb
index f4a113ee1c..554120df80 100644
--- a/meta-oe/recipes-benchmark/sockperf/sockperf_git.bb
+++ b/meta-oe/recipes-benchmark/sockperf/sockperf_git.bb
@@ -11,7 +11,7 @@ SRC_URI = "git://github.com/Mellanox/sockperf;branch=sockperf_v2;protocol=https
            "
 SRCREV = "3c65ad99cd385e18f8a2a655c19826e81a4d17e8"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 # musl lacks glibc's backtrace()/backtrace_symbols(); configure.ac uses
 # AC_SEARCH_LIBS([backtrace], [execinfo], ...) which errors out with
diff --git a/meta-oe/recipes-benchmark/tinymembench/tinymembench_git.bb b/meta-oe/recipes-benchmark/tinymembench/tinymembench_git.bb
index 1e6f642217..7e72181906 100644
--- a/meta-oe/recipes-benchmark/tinymembench/tinymembench_git.bb
+++ b/meta-oe/recipes-benchmark/tinymembench/tinymembench_git.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM = "file://main.c;endline=22;md5=879b9bbb60851454885b5fa47eb6b34
 PV = "0.4.9+git"
 
 SRCREV = "a2cf6d7e382e3aea1eb39173174d9fa28cad15f3"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 SRC_URI = "git://github.com/ssvb/tinymembench.git;branch=master;protocol=https \
            file://0001-asm-Delete-.func-.endfunc-directives.patch \
            file://0001-x86-sse2-Use-the-preprocessor-for-register-aliases.patch \
diff --git a/meta-oe/recipes-benchmark/wrk2/wrk2_git.bb b/meta-oe/recipes-benchmark/wrk2/wrk2_git.bb
index d928ed9c4a..3110b76244 100644
--- a/meta-oe/recipes-benchmark/wrk2/wrk2_git.bb
+++ b/meta-oe/recipes-benchmark/wrk2/wrk2_git.bb
@@ -9,7 +9,7 @@ SRC_URI = "git://github.com/AmpereTravis/wrk2-aarch64.git;protocol=https;branch=
            file://0001-load-wrk-lua-from-filesystem.patch"
 SRCREV = "59c09ad4442329ade4343e1ade683c4d12b0b370"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 do_configure() {
     sed -i \
diff --git a/meta-oe/recipes-bsp/con2fbmap/con2fbmap_git.bb b/meta-oe/recipes-bsp/con2fbmap/con2fbmap_git.bb
index 515c009ead..3b9ab51cbd 100644
--- a/meta-oe/recipes-bsp/con2fbmap/con2fbmap_git.bb
+++ b/meta-oe/recipes-bsp/con2fbmap/con2fbmap_git.bb
@@ -14,7 +14,7 @@ SRC_URI = "git://gitlab.com/pibox/con2fbmap.git;protocol=https;branch=master \
            "
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 inherit autotools
diff --git a/meta-oe/recipes-bsp/firmwared/firmwared_git.bb b/meta-oe/recipes-bsp/firmwared/firmwared_git.bb
index 7eb0c82be7..361d7e2ae5 100644
--- a/meta-oe/recipes-bsp/firmwared/firmwared_git.bb
+++ b/meta-oe/recipes-bsp/firmwared/firmwared_git.bb
@@ -14,7 +14,7 @@ PV = "0+git"
 SRCREV = "9ce5eaa216ad1fe9fab3af7c3b51fd48f4e33c6b"
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 DEPENDS = "glib-2.0 systemd"
diff --git a/meta-oe/recipes-bsp/i2cdev/i2cdev_git.bb b/meta-oe/recipes-bsp/i2cdev/i2cdev_git.bb
index 46baf50a35..0b8e9539ff 100644
--- a/meta-oe/recipes-bsp/i2cdev/i2cdev_git.bb
+++ b/meta-oe/recipes-bsp/i2cdev/i2cdev_git.bb
@@ -22,6 +22,6 @@ SRC_URI = "\
 SRCREV = "ed9ad777d842880e7ac6ca5e0de4bd2d3b4d02dc"
 
 # Upstream repo does not tag and publishes no releases
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit autotools
diff --git a/meta-oe/recipes-bsp/lm_sensors/lmsensors_3.6.2.bb b/meta-oe/recipes-bsp/lm_sensors/lmsensors_3.6.2.bb
index afbfb6d4f2..2b6629ffe0 100644
--- a/meta-oe/recipes-bsp/lm_sensors/lmsensors_3.6.2.bb
+++ b/meta-oe/recipes-bsp/lm_sensors/lmsensors_3.6.2.bb
@@ -20,7 +20,7 @@ SRCREV = "5c3ba50f806dea27c3b1e368966191c735459111"
 # "." (not "-"), so the parsed version stays dash-separated and cannot be
 # compared against the dotted PV; marked unknown until that can resolve.
 UPSTREAM_CHECK_GITTAGREGEX = "V(?P<pver>\d+(-\d+)+)"
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 inherit update-rc.d systemd
 
diff --git a/meta-oe/recipes-bsp/pointercal/pointercal_0.0.bb b/meta-oe/recipes-bsp/pointercal/pointercal_0.0.bb
index a0d8b08490..721b6dbfcc 100644
--- a/meta-oe/recipes-bsp/pointercal/pointercal_0.0.bb
+++ b/meta-oe/recipes-bsp/pointercal/pointercal_0.0.bb
@@ -19,6 +19,6 @@ do_install() {
 
 ALLOW_EMPTY:${PN} = "1"
 PACKAGE_ARCH = "${MACHINE_ARCH}"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 BBCLASSEXTEND = "native nativesdk"
diff --git a/meta-oe/recipes-connectivity/usbmuxd/usbmuxd_git.bb b/meta-oe/recipes-connectivity/usbmuxd/usbmuxd_git.bb
index 5c05ff679d..bd5b01c4dd 100644
--- a/meta-oe/recipes-connectivity/usbmuxd/usbmuxd_git.bb
+++ b/meta-oe/recipes-connectivity/usbmuxd/usbmuxd_git.bb
@@ -15,7 +15,7 @@ SRC_URI = "git://github.com/libimobiledevice/usbmuxd;protocol=https;branch=maste
 
 # The recipe deliberately tracks master ahead of the last release (1.1.1), so
 # tag-based checks always report a regression; track new commits instead.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 EXTRA_OECONF += "--without-preflight"
diff --git a/meta-oe/recipes-connectivity/wifi-test-suite/wifi-test-suite_10.10.1.bb b/meta-oe/recipes-connectivity/wifi-test-suite/wifi-test-suite_10.10.1.bb
index 26290b3684..91c230f93d 100644
--- a/meta-oe/recipes-connectivity/wifi-test-suite/wifi-test-suite_10.10.1.bb
+++ b/meta-oe/recipes-connectivity/wifi-test-suite/wifi-test-suite_10.10.1.bb
@@ -10,7 +10,7 @@ SECTION = "test"
 # Releases are not tagged (the only tag is v9.2.0); the version lives in
 # inc/wfa_ver.h. Upstream rewrote master in 2024 (now 10.22.0), so SRCREV is
 # no longer on it (nobranch=1); track new commits on master.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 SRCREV = "12e85fbeca8ca21a632d18e55089a8a7606d64aa"
 SRC_URI = "git://github.com/Wi-FiTestSuite/Wi-FiTestSuite-Linux-DUT.git;branch=master;nobranch=1;protocol=https \
diff --git a/meta-oe/recipes-core/dbus/dbus-daemon-proxy_git.bb b/meta-oe/recipes-core/dbus/dbus-daemon-proxy_git.bb
index e99bf28ce5..9a962faa18 100644
--- a/meta-oe/recipes-core/dbus/dbus-daemon-proxy_git.bb
+++ b/meta-oe/recipes-core/dbus/dbus-daemon-proxy_git.bb
@@ -10,7 +10,7 @@ SRC_URI = "git://github.com/alban/dbus-daemon-proxy;branch=master;protocol=https
            "
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 inherit pkgconfig
diff --git a/meta-oe/recipes-core/images/meta-oe-image-ptest-all.bb b/meta-oe/recipes-core/images/meta-oe-image-ptest-all.bb
index c29ea3c2e3..88750f2fb1 100644
--- a/meta-oe/recipes-core/images/meta-oe-image-ptest-all.bb
+++ b/meta-oe/recipes-core/images/meta-oe-image-ptest-all.bb
@@ -17,7 +17,7 @@ do_testimage[depends] = "${@' '.join(['meta-oe-image-ptest-'+x+':do_testimage' f
 do_build[depends] = "${@' '.join(['meta-oe-image-ptest-'+x+':do_build' for x in d.getVar('PTESTS_META_OE').split()])}"
 
 # normally image.bbclass would do this
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 python () {
     if bb.utils.contains('IMAGE_CLASSES', 'testimage', True, False, d):
diff --git a/meta-oe/recipes-core/musl-rpmatch/musl-rpmatch_git.bb b/meta-oe/recipes-core/musl-rpmatch/musl-rpmatch_git.bb
index 9c4db7efec..9184531e27 100644
--- a/meta-oe/recipes-core/musl-rpmatch/musl-rpmatch_git.bb
+++ b/meta-oe/recipes-core/musl-rpmatch/musl-rpmatch_git.bb
@@ -8,7 +8,7 @@ PV = "1.0+git"
 SRCREV = "46267b154987d3e1f25d3a75423faa62bb5ee342"
 
 # Upstream repo has not made releases/tags after 1.0
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit autotools
 
diff --git a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb b/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
index 74d6736543..f78ff8ecc7 100644
--- a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
+++ b/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
@@ -977,4 +977,4 @@ RDEPENDS:packagegroup-meta-oe-fortran-packages = "\
 
 # rsyslog conflicts with syslog-ng so its not included here
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-oe/recipes-core/pim435/pim435_git.bb b/meta-oe/recipes-core/pim435/pim435_git.bb
index a18e889683..be3abf1c66 100644
--- a/meta-oe/recipes-core/pim435/pim435_git.bb
+++ b/meta-oe/recipes-core/pim435/pim435_git.bb
@@ -13,7 +13,7 @@ SRC_URI = "git://gitlab.eclipse.org/eclipse/oniro-blueprints/core/pim435;protoco
 SRCREV = "445ed623ec8d3ecbb1d566900b4ef3fb3031d689"
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 DEPENDS = "i2c-tools"
diff --git a/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils_0.13.0.bb b/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils_0.13.0.bb
index 53fdb0ae9f..e1daa5c9ca 100644
--- a/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils_0.13.0.bb
+++ b/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils_0.13.0.bb
@@ -26,7 +26,7 @@ RPROVIDES:${PN} = "coreutils"
 # both recipes end up in the same task graph as explicit targets (PREFERRED_PROVIDER
 # only disambiguates dependencies, not targets) and bitbake warns that multiple
 # .bb files provide coreutils.
-EXCLUDE_FROM_WORLD = "${@'0' if d.getVar('PREFERRED_PROVIDER_coreutils') == 'uutils-coreutils' else '1'}"
+EXCLUDE_FROM_WORLD = "${@'False' if d.getVar('PREFERRED_PROVIDER_coreutils') == 'uutils-coreutils' else 'True'}"
 
 PACKAGECONFIG ?= "${@bb.utils.filter('DISTRO_FEATURES', 'selinux systemd', d)}"
 PACKAGECONFIG[selinux] = "--features feat_selinux,,clang-native libselinux-native libselinux"
diff --git a/meta-oe/recipes-crypto/libmcrypt/libmcrypt_2.5.8.bb b/meta-oe/recipes-crypto/libmcrypt/libmcrypt_2.5.8.bb
index fca29eed05..3dfce68612 100644
--- a/meta-oe/recipes-crypto/libmcrypt/libmcrypt_2.5.8.bb
+++ b/meta-oe/recipes-crypto/libmcrypt/libmcrypt_2.5.8.bb
@@ -31,6 +31,6 @@ do_configure() {
         oe_runconf
 }
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 MULTILIB_SCRIPTS = "${PN}-dev:${bindir}/libmcrypt-config"
diff --git a/meta-oe/recipes-devtools/aer-inject/aer-inject_1.0.bb b/meta-oe/recipes-devtools/aer-inject/aer-inject_1.0.bb
index 6bc5c1d994..80c9f3006b 100644
--- a/meta-oe/recipes-devtools/aer-inject/aer-inject_1.0.bb
+++ b/meta-oe/recipes-devtools/aer-inject/aer-inject_1.0.bb
@@ -16,7 +16,7 @@ SRC_URI = "git://git.kernel.org/pub/scm/linux/kernel/git/gong.chen/aer-inject.gi
 SRCREV = "9bd5e2c7886fca72f139cd8402488a2235957d41"
 
 # Upstream kernel.org repo carries no tags and publishes no release tarballs
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 DEPENDS = "bison-native"
diff --git a/meta-oe/recipes-devtools/cppgenerate/cppgenerate_0.3.bb b/meta-oe/recipes-devtools/cppgenerate/cppgenerate_0.3.bb
index d64ddafc77..6559e1f4fe 100644
--- a/meta-oe/recipes-devtools/cppgenerate/cppgenerate_0.3.bb
+++ b/meta-oe/recipes-devtools/cppgenerate/cppgenerate_0.3.bb
@@ -10,7 +10,7 @@ SRCREV = "c45f1c0231446f7634a6c521461a6585fa9959fe"
 
 # Upstream stopped tagging after cppgenerate-0.2; PV 0.3 comes from the version
 # in master's CMakeLists.txt, so tags can only ever look like a downgrade.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit cmake
 
diff --git a/meta-oe/recipes-devtools/ctags/ctags_6.2.20261206.0.bb b/meta-oe/recipes-devtools/ctags/ctags_6.2.20261206.0.bb
index 3f934e70ef..ba31b24427 100644
--- a/meta-oe/recipes-devtools/ctags/ctags_6.2.20261206.0.bb
+++ b/meta-oe/recipes-devtools/ctags/ctags_6.2.20261206.0.bb
@@ -36,4 +36,4 @@ PACKAGECONFIG[manpages] = ",,python3-docutils-native"
 BBCLASSEXTEND = "native"
 
 # calls sphinx-build during clean
-CLEANBROKEN = "1"
+CLEANBROKEN = True
diff --git a/meta-oe/recipes-devtools/exprtk/exprtk_git.bb b/meta-oe/recipes-devtools/exprtk/exprtk_git.bb
index 76a9221ece..5d4686ba8d 100644
--- a/meta-oe/recipes-devtools/exprtk/exprtk_git.bb
+++ b/meta-oe/recipes-devtools/exprtk/exprtk_git.bb
@@ -9,7 +9,7 @@ SRC_URI = "git://github.com/ArashPartow/exprtk.git;branch=release;protocol=https
 
 # PV is just "git", so it can never be compared against the upstream 0.0.x
 # tags. SRCREV is pinned to the release branch HEAD (== tag 0.0.3).
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 # other packages commonly reference the file directly as "exprtk.hpp"
diff --git a/meta-oe/recipes-devtools/kconfig-frontends/kconfig-frontends_4.11.0.1.bb b/meta-oe/recipes-devtools/kconfig-frontends/kconfig-frontends_4.11.0.1.bb
index a42a31d42f..3fd9ae1996 100644
--- a/meta-oe/recipes-devtools/kconfig-frontends/kconfig-frontends_4.11.0.1.bb
+++ b/meta-oe/recipes-devtools/kconfig-frontends/kconfig-frontends_4.11.0.1.bb
@@ -20,7 +20,7 @@ SRC_URI = "git://gitlab.com/ymorin/kconfig-frontends.git;protocol=https;branch=4
 SRCREV = "cc2bad430e271f036afb0c13d68190cf9b96ac54"
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 inherit autotools pkgconfig
diff --git a/meta-oe/recipes-devtools/lapack/lapack_3.12.1.bb b/meta-oe/recipes-devtools/lapack/lapack_3.12.1.bb
index 14945f51a8..2734330918 100644
--- a/meta-oe/recipes-devtools/lapack/lapack_3.12.1.bb
+++ b/meta-oe/recipes-devtools/lapack/lapack_3.12.1.bb
@@ -31,7 +31,7 @@ EXTRA_OECMAKE = " -DBUILD_SHARED_LIBS=ON \
 OECMAKE_GENERATOR = "Unix Makefiles"
 
 inherit cmake pkgconfig ptest
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 # The `xerbla.o` file contains an absolute path in `xerbla.f.o`, but the options
 # `-fdebug-prefix-map` and `-ffile-prefix-map` cannot be used because gfortran does
diff --git a/meta-oe/recipes-devtools/libubox/libubox_git.bb b/meta-oe/recipes-devtools/libubox/libubox_git.bb
index c59878f2b4..6c7bb83c22 100644
--- a/meta-oe/recipes-devtools/libubox/libubox_git.bb
+++ b/meta-oe/recipes-devtools/libubox/libubox_git.bb
@@ -24,7 +24,7 @@ SRCREV = "184418767364cacbab01525b533a8717d5e117e1"
 PV = "1.0.1+git"
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 inherit cmake pkgconfig
diff --git a/meta-oe/recipes-devtools/luajit/luajit_git.bb b/meta-oe/recipes-devtools/luajit/luajit_git.bb
index 6affc17260..3fcb0756b5 100644
--- a/meta-oe/recipes-devtools/luajit/luajit_git.bb
+++ b/meta-oe/recipes-devtools/luajit/luajit_git.bb
@@ -15,7 +15,7 @@ SRCREV = "b82d612fe6d4d9901e63cb9fb9d7ddd201b03180"
 SRCREV:riscv64 = "2c509ee67e20772bce3a11ce8f53b6b14b4980bb"
 
 # The v2.1 branch is rolling with no tags; track commits.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit pkgconfig binconfig siteinfo qemu
 
diff --git a/meta-oe/recipes-devtools/musl/musl-nscd_git.bb b/meta-oe/recipes-devtools/musl/musl-nscd_git.bb
index 94a404bb7e..ca155d6726 100644
--- a/meta-oe/recipes-devtools/musl/musl-nscd_git.bb
+++ b/meta-oe/recipes-devtools/musl/musl-nscd_git.bb
@@ -17,7 +17,7 @@ SRC_URI = "git://github.com/pikhq/musl-nscd;branch=master;protocol=https \
            file://0001-Makefile-Create-object-directories-before-generating.patch \
           "
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit autotools-brokensep
 
diff --git a/meta-oe/recipes-devtools/nlohmann-fifo/nlohmann-fifo_git.bb b/meta-oe/recipes-devtools/nlohmann-fifo/nlohmann-fifo_git.bb
index 1823db2ea1..bdb5fbe478 100644
--- a/meta-oe/recipes-devtools/nlohmann-fifo/nlohmann-fifo_git.bb
+++ b/meta-oe/recipes-devtools/nlohmann-fifo/nlohmann-fifo_git.bb
@@ -10,7 +10,7 @@ PV = "1.0.0+git"
 
 SRCREV = "6700631826d854881a946be7e7fb29cdc14f23eb"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 # nlohmann-fifo is a header only C++ library, so the main package will be empty.
diff --git a/meta-oe/recipes-devtools/octave/octave_11.3.0.bb b/meta-oe/recipes-devtools/octave/octave_11.3.0.bb
index 9f796e1f0f..dd29884058 100644
--- a/meta-oe/recipes-devtools/octave/octave_11.3.0.bb
+++ b/meta-oe/recipes-devtools/octave/octave_11.3.0.bb
@@ -66,4 +66,4 @@ FILES:${PN} += "${datadir}/metainfo"
 FILES:${PN}-dev += "${libdir}/${BPN}/${PV}/lib*${SOLIBSDEV}"
 
 # fortran is not enabled by default
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-oe/recipes-devtools/pcimem/pcimem_2.0.bb b/meta-oe/recipes-devtools/pcimem/pcimem_2.0.bb
index 130980b0cd..32f594127f 100644
--- a/meta-oe/recipes-devtools/pcimem/pcimem_2.0.bb
+++ b/meta-oe/recipes-devtools/pcimem/pcimem_2.0.bb
@@ -11,7 +11,7 @@ SRCREV = "09724edb1783a98da2b7ae53c5aaa87493aabc9b"
 SRC_URI = "git://github.com/billfarrow/pcimem.git;branch=master;protocol=https"
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 do_install() {
diff --git a/meta-oe/recipes-devtools/protobuf/protobuf_7.36.2.bb b/meta-oe/recipes-devtools/protobuf/protobuf_7.36.2.bb
index f200aff1d3..6cf50187a7 100644
--- a/meta-oe/recipes-devtools/protobuf/protobuf_7.36.2.bb
+++ b/meta-oe/recipes-devtools/protobuf/protobuf_7.36.2.bb
@@ -25,7 +25,7 @@ SRC_URI = "git://github.com/protocolbuffers/protobuf.git;branch=${PROTOC_BRANCH}
            "
 
 # Tags are vNN.N (protoc version, v36.2 == PV 7.36.2) but PV is the libprotobuf version, so tags never compare equal to PV.
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+\.\d+)$"
 
 CVE_PRODUCT = "google:protobuf protobuf:protobuf google-protobuf protobuf-cpp"
diff --git a/meta-oe/recipes-devtools/serialcheck/serialcheck_1.0.0.bb b/meta-oe/recipes-devtools/serialcheck/serialcheck_1.0.0.bb
index d8525ad6d0..729275c726 100644
--- a/meta-oe/recipes-devtools/serialcheck/serialcheck_1.0.0.bb
+++ b/meta-oe/recipes-devtools/serialcheck/serialcheck_1.0.0.bb
@@ -9,7 +9,7 @@ SRC_URI = " \
 
 SRCREV = "ebc86844b2db5fcc6a07958b6192650f989d0cd5"
 # Upstream repo has no tags/releases; track commits.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 inherit autotools
diff --git a/meta-oe/recipes-devtools/spdm-utils/spdm-utils_0.7.2.bb b/meta-oe/recipes-devtools/spdm-utils/spdm-utils_0.7.2.bb
index 4dbcb00f63..3b286b7db9 100644
--- a/meta-oe/recipes-devtools/spdm-utils/spdm-utils_0.7.2.bb
+++ b/meta-oe/recipes-devtools/spdm-utils/spdm-utils_0.7.2.bb
@@ -17,7 +17,7 @@ include spdm-utils-crates.inc
 
 SRCREV = "8805327c9ac0d354c6ef891ccdd0527bbecf80e0"
 # PV 0.7.2 is a snapshot after v0.7.1 on master; track master commits
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 PV .= "+git"
 
diff --git a/meta-oe/recipes-devtools/ssd1306/ssd1306_git.bb b/meta-oe/recipes-devtools/ssd1306/ssd1306_git.bb
index c8d90fca5b..d950cb509d 100644
--- a/meta-oe/recipes-devtools/ssd1306/ssd1306_git.bb
+++ b/meta-oe/recipes-devtools/ssd1306/ssd1306_git.bb
@@ -11,7 +11,7 @@ SRC_URI = " \
 "
 SRCREV = "7ea348e41accda62c9d5febb74812ac90e5e44cf"
 # Upstream repo has no tags/releases; track commits.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 # coreutils provides fmt which is used in the Makefile
diff --git a/meta-oe/recipes-devtools/suitesparse/suitesparse_7.14.1.bb b/meta-oe/recipes-devtools/suitesparse/suitesparse_7.14.1.bb
index 334f5bbf04..e1c0ba082e 100644
--- a/meta-oe/recipes-devtools/suitesparse/suitesparse_7.14.1.bb
+++ b/meta-oe/recipes-devtools/suitesparse/suitesparse_7.14.1.bb
@@ -45,4 +45,4 @@ do_install:append() {
     sed -i -e 's#${RECIPE_SYSROOT}${libdir}/lib\([^/ ]*\)\.so#-l\1#g' ${D}${libdir}/pkgconfig/*.pc
 }
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-oe/recipes-devtools/xmlrpc-c/xmlrpc-c_1.64.0.bb b/meta-oe/recipes-devtools/xmlrpc-c/xmlrpc-c_1.64.0.bb
index 077f3cd2c6..d6e9996d72 100644
--- a/meta-oe/recipes-devtools/xmlrpc-c/xmlrpc-c_1.64.0.bb
+++ b/meta-oe/recipes-devtools/xmlrpc-c/xmlrpc-c_1.64.0.bb
@@ -15,7 +15,7 @@ SRCREV = "8ce36bce2438df9b02fcaafd19efa90a56426601"
 
 # The github mirror carries no tags, and upstream releases on SourceForge use a
 # different (1.NN.PP) numbering than this recipe's PV, so track new commits.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 S = "${UNPACKDIR}/${BP}/advanced"
 
@@ -49,4 +49,4 @@ do_install:append:class-target() {
 
 BBCLASSEXTEND = "native"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
diff --git a/meta-oe/recipes-extended/hplip/hplip_3.26.10.bb b/meta-oe/recipes-extended/hplip/hplip_3.26.10.bb
index 5abeee5d30..0a013cc7fe 100644
--- a/meta-oe/recipes-extended/hplip/hplip_3.26.10.bb
+++ b/meta-oe/recipes-extended/hplip/hplip_3.26.10.bb
@@ -87,4 +87,4 @@ FILES:${PN}-hal = "${datadir}/hal"
 
 FILES:${PN} += "${PYTHON_SITEPACKAGES_DIR}/*.so"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
diff --git a/meta-oe/recipes-extended/libbacktrace/libbacktrace_git.bb b/meta-oe/recipes-extended/libbacktrace/libbacktrace_git.bb
index be351f474d..72258fd357 100644
--- a/meta-oe/recipes-extended/libbacktrace/libbacktrace_git.bb
+++ b/meta-oe/recipes-extended/libbacktrace/libbacktrace_git.bb
@@ -14,7 +14,7 @@ PV = "1.0+git"
 SRCREV = "0b9b49cf4a2c9229fc052d6716e1528b2f23e91a"
 
 # The current PV is not a git tag but a README content
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 inherit autotools
diff --git a/meta-oe/recipes-extended/minifi-cpp/minifi-cpp_1.1.0.bb b/meta-oe/recipes-extended/minifi-cpp/minifi-cpp_1.1.0.bb
index 46b4a96d66..f60e478f2e 100644
--- a/meta-oe/recipes-extended/minifi-cpp/minifi-cpp_1.1.0.bb
+++ b/meta-oe/recipes-extended/minifi-cpp/minifi-cpp_1.1.0.bb
@@ -242,4 +242,4 @@ FILES:${PN} += "${libdir}/libcore-minifi.so \
 
 INSANE_SKIP:${PN} += "dev-deps"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
diff --git a/meta-oe/recipes-extended/nana/nana_git.bb b/meta-oe/recipes-extended/nana/nana_git.bb
index 8c814e5305..a08dbf01f3 100644
--- a/meta-oe/recipes-extended/nana/nana_git.bb
+++ b/meta-oe/recipes-extended/nana/nana_git.bb
@@ -9,7 +9,7 @@ SRCREV = "6d70617db8b9972e6c1008265fc228aba91c2042"
 
 # Upstream git repo has no tags (2.5 was the last tarball release on Savannah),
 # so there is no version to compare against; track commits instead.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 SRC_URI = "git://github.com/pjmaker/nana;protocol=https;branch=master \
     file://0001-Makefile.am-fix-build-with-separate-build-dir.patch \
     file://0002-man-Makefile.am-we-seem-not-to-need-the-work-around-.patch \
diff --git a/meta-oe/recipes-extended/newt/libnewt_0.52.25.bb b/meta-oe/recipes-extended/newt/libnewt_0.52.25.bb
index e82ce8fe84..9fdbc1fa52 100644
--- a/meta-oe/recipes-extended/newt/libnewt_0.52.25.bb
+++ b/meta-oe/recipes-extended/newt/libnewt_0.52.25.bb
@@ -32,7 +32,7 @@ EXTRA_OECONF = "--without-tcl --with-python"
 
 EXTRA_OEMAKE += "PYTHONVERS=${PYTHON_DIR}"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 export CPPFLAGS
 
diff --git a/meta-oe/recipes-extended/pam/pam-plugin-ccreds_11.bb b/meta-oe/recipes-extended/pam/pam-plugin-ccreds_11.bb
index ab5a8ef342..f6214c9cf1 100644
--- a/meta-oe/recipes-extended/pam/pam-plugin-ccreds_11.bb
+++ b/meta-oe/recipes-extended/pam/pam-plugin-ccreds_11.bb
@@ -16,7 +16,7 @@ SRC_URI = "git://github.com/PADL/pam_ccreds;branch=master;protocol=https \
            "
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 inherit autotools
diff --git a/meta-oe/recipes-extended/pam/pam-radius_3.0.0.bb b/meta-oe/recipes-extended/pam/pam-radius_3.0.0.bb
index 32373129be..230823f1b1 100644
--- a/meta-oe/recipes-extended/pam/pam-radius_3.0.0.bb
+++ b/meta-oe/recipes-extended/pam/pam-radius_3.0.0.bb
@@ -19,7 +19,7 @@ REQUIRED_DISTRO_FEATURES = "pam"
 # The shipped Makefile errors out ("You must run './configure' before 'make'")
 # when Make.inc/src/config.h are missing, so the "make clean" run by
 # autotools_preconfigure fails before configure has run. Skip that clean.
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 EXTRA_OECONF = "--disable-developer"
 
diff --git a/meta-oe/recipes-extended/qad/qad_git.bb b/meta-oe/recipes-extended/qad/qad_git.bb
index 010febaaab..b88261d3f7 100644
--- a/meta-oe/recipes-extended/qad/qad_git.bb
+++ b/meta-oe/recipes-extended/qad/qad_git.bb
@@ -24,7 +24,7 @@ SRCREV_ivi = "469400ad40a3b4fbd2b61c9a092d8f30ed3fcb33"
 SRCREV_FORMAT = "qad"
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 PV = "0.0+git"
 
diff --git a/meta-oe/recipes-extended/rarpd/rarpd_ss981107.bb b/meta-oe/recipes-extended/rarpd/rarpd_ss981107.bb
index 2f8fc34da9..c8ed767317 100644
--- a/meta-oe/recipes-extended/rarpd/rarpd_ss981107.bb
+++ b/meta-oe/recipes-extended/rarpd/rarpd_ss981107.bb
@@ -13,7 +13,7 @@ SRC_URI = "https://pkgs.fedoraproject.org/repo/pkgs/${BPN}/${BP}.tar.gz/be2a88f8
 SRC_URI[sha256sum] = "4d6145d435a5d8b567b9798620f57f9b0a464078a1deba267958f168fbe776e6"
 # Snapshot ss981107 from the Fedora lookaside cache; upstream is long dead and
 # there is no release listing to check.
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 SRC_URI += "file://0001-rarpd.8-add-man-file.patch \
     file://0002-Makefile-modify-compile-parameters.patch \
diff --git a/meta-oe/recipes-extended/socketcan/socketcand_git.bb b/meta-oe/recipes-extended/socketcan/socketcand_git.bb
index 87deffa9e9..da78a2b31e 100644
--- a/meta-oe/recipes-extended/socketcan/socketcand_git.bb
+++ b/meta-oe/recipes-extended/socketcan/socketcand_git.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = " \
 
 SRC_URI = "git://github.com/linux-can/socketcand;branch=master;protocol=https"
 SRCREV = "343fad6ff62fb3dd1275c4e33a08dc382c987020"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit meson pkgconfig
 
diff --git a/meta-oe/recipes-extended/tipcutils/tipcutils_3.0.7.bb b/meta-oe/recipes-extended/tipcutils/tipcutils_3.0.7.bb
index 7809cc5a82..73f56c2cdf 100644
--- a/meta-oe/recipes-extended/tipcutils/tipcutils_3.0.7.bb
+++ b/meta-oe/recipes-extended/tipcutils/tipcutils_3.0.7.bb
@@ -10,7 +10,7 @@ SRC_URI = "git://git.code.sf.net/p/tipc/tipcutils;protocol=https;branch=master \
            "
 # 3.0.7 is untagged, README names this commit's version
 SRCREV = "103c971228a6ec05e40ea757c7283f961df66f71"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit autotools-brokensep pkgconfig systemd
 
diff --git a/meta-oe/recipes-extended/zip/zip_3.0.bb b/meta-oe/recipes-extended/zip/zip_3.0.bb
index fa85ed9699..c7f8e5c13d 100644
--- a/meta-oe/recipes-extended/zip/zip_3.0.bb
+++ b/meta-oe/recipes-extended/zip/zip_3.0.bb
@@ -22,7 +22,7 @@ SRC_URI = "${SOURCEFORGE_MIRROR}/infozip/Zip%203.x%20%28latest%29/3.0/zip30.tar.
            file://CVE-2018-13410.patch \
            file://CVE-2026-130335.patch \
            "
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 SRC_URI[sha256sum] = "f0e8bb1f9b7eb0b01285495a2699df3a4b766784c1765a8f1aeedf63c0806369"
 
diff --git a/meta-oe/recipes-extended/zsync/zsync-curl_git.bb b/meta-oe/recipes-extended/zsync/zsync-curl_git.bb
index 79b8ee18e7..29fc231964 100644
--- a/meta-oe/recipes-extended/zsync/zsync-curl_git.bb
+++ b/meta-oe/recipes-extended/zsync/zsync-curl_git.bb
@@ -11,7 +11,7 @@ SRCREV = "e0a7bbbcc137cf99d3cf05060496d57b72ce6a81"
 PV = "0.6.2+git"
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit autotools
 
diff --git a/meta-oe/recipes-graphics/framebuffer-vncserver/framebuffer-vncserver_git.bb b/meta-oe/recipes-graphics/framebuffer-vncserver/framebuffer-vncserver_git.bb
index 1e7df6a9cc..31c9f658f2 100644
--- a/meta-oe/recipes-graphics/framebuffer-vncserver/framebuffer-vncserver_git.bb
+++ b/meta-oe/recipes-graphics/framebuffer-vncserver/framebuffer-vncserver_git.bb
@@ -20,7 +20,7 @@ SRC_URI = "\
 SRCREV = "1963e57bebfde420baeecbb2c6848a2382488413"
 
 # Upstream repo carries no tags and publishes no GitHub releases
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit cmake systemd
 
diff --git a/meta-oe/recipes-graphics/ktx-software/ktx-software_5.0.0.bb b/meta-oe/recipes-graphics/ktx-software/ktx-software_5.0.0.bb
index 80793ed340..22200317d6 100644
--- a/meta-oe/recipes-graphics/ktx-software/ktx-software_5.0.0.bb
+++ b/meta-oe/recipes-graphics/ktx-software/ktx-software_5.0.0.bb
@@ -19,7 +19,7 @@ SRCREV = "6269d2752ed04446c2d4749f54f3aad4f94555b5"
 # above, and the checker skips rc/alpha/beta tags, so the newest resolvable
 # release (4.4.2) is always lower than PV until 5.0.0 final is tagged.
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 inherit cmake
 
diff --git a/meta-oe/recipes-graphics/libmng/libmng_2.0.3.bb b/meta-oe/recipes-graphics/libmng/libmng_2.0.3.bb
index 76b8078bb2..aab7b31d89 100644
--- a/meta-oe/recipes-graphics/libmng/libmng_2.0.3.bb
+++ b/meta-oe/recipes-graphics/libmng/libmng_2.0.3.bb
@@ -22,7 +22,7 @@ inherit autotools-brokensep pkgconfig
 # absolute build paths baked in (e.g. ${SHELL} /sources/LIB/MNG/.../missing),
 # so the "make clean" run by autotools_preconfigure fails before autoreconf
 # regenerates the build system. Skip that pre-configure clean.
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 PACKAGECONFIG ??= "jpeg"
 
diff --git a/meta-oe/recipes-graphics/lvgl/lvgl-demo-fb_9.6.0.bb b/meta-oe/recipes-graphics/lvgl/lvgl-demo-fb_9.6.0.bb
index c8e92601d2..9823db7f3d 100644
--- a/meta-oe/recipes-graphics/lvgl/lvgl-demo-fb_9.6.0.bb
+++ b/meta-oe/recipes-graphics/lvgl/lvgl-demo-fb_9.6.0.bb
@@ -17,7 +17,7 @@ SRC_URI = "\
 SRCREV_demo = "ccc86c5afd83797a8ab112d68471076d4877d13e"
 SRCREV_lvgl = "80ca777e37a2b176770726a02e07a6fb79ef0b39"
 SRCREV_FORMAT = "demo_lvgl"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit cmake pkgconfig
 
diff --git a/meta-oe/recipes-graphics/panel-mipi-dbi/panel-mipi-dbi-native_git.bb b/meta-oe/recipes-graphics/panel-mipi-dbi/panel-mipi-dbi-native_git.bb
index 81e8f9686e..76ff848b7d 100644
--- a/meta-oe/recipes-graphics/panel-mipi-dbi/panel-mipi-dbi-native_git.bb
+++ b/meta-oe/recipes-graphics/panel-mipi-dbi/panel-mipi-dbi-native_git.bb
@@ -14,7 +14,7 @@ LIC_FILES_CHKSUM = "file://mipi-dbi-cmd;beginline=4;endline=13;md5=5e3d3f14cc87a
 SRCREV = "1cbd40135a8c7f25d7b444a7fac77fd3c3ad471e"
 
 SRC_URI = "git://github.com/notro/panel-mipi-dbi.git;protocol=https;branch=main"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 inherit native
diff --git a/meta-oe/recipes-graphics/parallel-deqp-runner/parallel-deqp-runner_git.bb b/meta-oe/recipes-graphics/parallel-deqp-runner/parallel-deqp-runner_git.bb
index 9a05f50e68..49205bee9f 100644
--- a/meta-oe/recipes-graphics/parallel-deqp-runner/parallel-deqp-runner_git.bb
+++ b/meta-oe/recipes-graphics/parallel-deqp-runner/parallel-deqp-runner_git.bb
@@ -13,7 +13,7 @@ SRCREV = "7b210ecac9453682bc64d569c2a4f756b90f5e4e"
 # Upstream only has mesa-ci-YYYY-MM-DD tags, which the default tag regex
 # truncates to the year (e.g. "2020") and which use "-" separators that do not
 # compare against the dotted PV; track commits instead.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 inherit pkgconfig meson
diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb b/meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb
index 0c72438f3b..8af1fa5996 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb
@@ -27,7 +27,7 @@ S = "${UNPACKDIR}"
 
 # google/fonts is a rolling monorepo; its v0.x.y tags version the tooling, not
 # the fonts, so track new commits instead.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 do_install:append() {
     install -d ${D}${datadir}/fonts/truetype/
diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-mplus_git.bb b/meta-oe/recipes-graphics/ttf-fonts/ttf-mplus_git.bb
index 0ac5669a1d..8bd743be25 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-mplus_git.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-mplus_git.bb
@@ -9,7 +9,7 @@ SRC_URI = "git://github.com/coz-m/MPLUS_FONTS.git;protocol=https;branch=master"
 SRCREV = "30f3f37e5291142fc55e94e7a9597237c118f0f0"
 
 # Upstream publishes no tags or GitHub releases, so track new commits instead.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 PACKAGESPLITFUNCS:prepend = "split_ttf_mplus_packages "
 
diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_2.057.bb b/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_2.057.bb
index dd8eefe851..b575ea6d50 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_2.057.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_2.057.bb
@@ -10,7 +10,7 @@ SRCREV = "e20cbc2bbec1926686be9f9bee7d1d2cfa1fea0e"
 PE = "1"
 
 # Releases are tagged by date (vYYYY-MM-DD-unicodeNN_N) without the font version
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d{4}-\d{2}-\d{2})-unicode"
 
 PACKAGES =+ "${PN}-color ${PN}-color-noflags ${PN}-colrv1 ${PN}-colrv1-noflags"
diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf.inc b/meta-oe/recipes-graphics/ttf-fonts/ttf.inc
index c77af39937..1fcec86aa6 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf.inc
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf.inc
@@ -2,7 +2,7 @@ DESCRIPTION ?= "TrueType font package ${PN}"
 SECTION = "fonts"
 
 # we don't need a compiler nor a c library for these fonts
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 do_install() {
     install -d ${D}${datadir}/fonts/truetype/
diff --git a/meta-oe/recipes-graphics/xscreensaver/xscreensaver_6.15.bb b/meta-oe/recipes-graphics/xscreensaver/xscreensaver_6.15.bb
index 15ba9590b3..d385aa7bb5 100644
--- a/meta-oe/recipes-graphics/xscreensaver/xscreensaver_6.15.bb
+++ b/meta-oe/recipes-graphics/xscreensaver/xscreensaver_6.15.bb
@@ -61,4 +61,4 @@ SYSTEMD_SERVICE:${PN} = "xscreensaver.service"
 
 RDEPENDS:${PN}-perl = "perl"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
diff --git a/meta-oe/recipes-kernel/blktests/blktests.bb b/meta-oe/recipes-kernel/blktests/blktests.bb
index 235ca2c38b..31d4cd16c5 100644
--- a/meta-oe/recipes-kernel/blktests/blktests.bb
+++ b/meta-oe/recipes-kernel/blktests/blktests.bb
@@ -11,7 +11,7 @@ SRC_URI = " \
 	"
 
 # Upstream has no release tags, so check master for new commits
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 inherit autotools-brokensep
diff --git a/meta-oe/recipes-kernel/broadcom-bt-firmware/broadcom-bt-firmware_12.0.1.1105_p3.bb b/meta-oe/recipes-kernel/broadcom-bt-firmware/broadcom-bt-firmware_12.0.1.1105_p3.bb
index 3f26172acd..2cc973581d 100644
--- a/meta-oe/recipes-kernel/broadcom-bt-firmware/broadcom-bt-firmware_12.0.1.1105_p3.bb
+++ b/meta-oe/recipes-kernel/broadcom-bt-firmware/broadcom-bt-firmware_12.0.1.1105_p3.bb
@@ -18,7 +18,7 @@ PE = "1"
 
 inherit allarch
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 do_compile() {
     :
diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
index 2a0368d873..c6fe876645 100644
--- a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
@@ -156,7 +156,7 @@ EXTRA_OEMAKE:append:toolchain-clang = "\
     HOSTLD="clang ${BUILD_LDFLAGS} -unwindlib=libgcc -rtlib=libgcc -stdlib=libstdc++" \
 "
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 KERNEL_SELFTEST_SRC ?= "Makefile \
                         Documentation/netlink \
@@ -252,7 +252,7 @@ do_configure[dirs] = "${S}"
 
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 FILES:${PN} += "/usr/kernel-selftest"
 
 # coreutils provides timeout(1) with --foreground, which the kselftest runner
diff --git a/meta-oe/recipes-multimedia/v4l2apps/yavta_git.bb b/meta-oe/recipes-multimedia/v4l2apps/yavta_git.bb
index 49d0fb5ad5..671d59a550 100644
--- a/meta-oe/recipes-multimedia/v4l2apps/yavta_git.bb
+++ b/meta-oe/recipes-multimedia/v4l2apps/yavta_git.bb
@@ -9,6 +9,6 @@ SRCREV = "a6bb840d777a9a5aacce98112251aebd1b3e11f2"
 PV = "0.0"
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit meson
diff --git a/meta-oe/recipes-navigation/gpsd/gpsd_3.28.bb b/meta-oe/recipes-navigation/gpsd/gpsd_3.28.bb
index 376feec5b2..3426c8efee 100644
--- a/meta-oe/recipes-navigation/gpsd/gpsd_3.28.bb
+++ b/meta-oe/recipes-navigation/gpsd/gpsd_3.28.bb
@@ -26,7 +26,7 @@ SYSTEMD_OESCONS = "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'true', 'f
 export STAGING_INCDIR
 export STAGING_LIBDIR
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 PACKAGECONFIG ??= "${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth', 'bluez', '', d)} usb"
 PACKAGECONFIG[bluez] = "bluez='true',bluez='false',bluez5"
diff --git a/meta-oe/recipes-security/spdm-emu/spdm-emu_git.bb b/meta-oe/recipes-security/spdm-emu/spdm-emu_git.bb
index 74fbae0615..9d40375e46 100644
--- a/meta-oe/recipes-security/spdm-emu/spdm-emu_git.bb
+++ b/meta-oe/recipes-security/spdm-emu/spdm-emu_git.bb
@@ -11,7 +11,7 @@ SRC_URI = "gitsm://github.com/DMTF/spdm-emu;protocol=https;branch=main \
            "
 
 SRCREV = "dd4b4343020312722f803006370ed4942485fe8e"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 inherit cmake pkgconfig systemd
 
 # Use mbedtls until openssl build is fixed.
diff --git a/meta-oe/recipes-security/spectre-meltdown-checker/spectre-meltdown-checker_26.36.0913490.bb b/meta-oe/recipes-security/spectre-meltdown-checker/spectre-meltdown-checker_26.36.0913490.bb
index a8492d974d..c848ed5ae3 100644
--- a/meta-oe/recipes-security/spectre-meltdown-checker/spectre-meltdown-checker_26.36.0913490.bb
+++ b/meta-oe/recipes-security/spectre-meltdown-checker/spectre-meltdown-checker_26.36.0913490.bb
@@ -22,7 +22,7 @@ RRECOMMENDS:${PN} = "\
     perl \
 "
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
diff --git a/meta-oe/recipes-support/ace-cloud-editor/ace-cloud-editor_git.bb b/meta-oe/recipes-support/ace-cloud-editor/ace-cloud-editor_git.bb
index 81d690e289..131327e637 100644
--- a/meta-oe/recipes-support/ace-cloud-editor/ace-cloud-editor_git.bb
+++ b/meta-oe/recipes-support/ace-cloud-editor/ace-cloud-editor_git.bb
@@ -11,7 +11,7 @@ SRCREV = "c9ea63c0a0a436fbb477c918d6736644f77cab9f"
 
 # Upstream tags are v<major>.<minor>.<micro> (currently v1.44.0), which cannot be
 # compared with this recipe's zero-padded date-like PV, so track commits instead.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 FILES:${PN} = "${datadir}/ace-builds"
 
diff --git a/meta-oe/recipes-support/devmem2/devmem2_2.0.bb b/meta-oe/recipes-support/devmem2/devmem2_2.0.bb
index e601755af4..8b8e3db5d7 100644
--- a/meta-oe/recipes-support/devmem2/devmem2_2.0.bb
+++ b/meta-oe/recipes-support/devmem2/devmem2_2.0.bb
@@ -6,7 +6,7 @@ SRC_URI = "git://github.com/denix0/devmem2.git;protocol=https;branch=main"
 SRCREV = "5b395a946894eb4f4ef5d07c80a50a88573a541e"
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 CFLAGS += "-DFORCE_STRICT_ALIGNMENT"
diff --git a/meta-oe/recipes-support/epeg/epeg_git.bb b/meta-oe/recipes-support/epeg/epeg_git.bb
index 35352fcac8..7a2d2a3ba3 100644
--- a/meta-oe/recipes-support/epeg/epeg_git.bb
+++ b/meta-oe/recipes-support/epeg/epeg_git.bb
@@ -10,6 +10,6 @@ SRCREV = "17bbae0f0a0b777e5fb01e0d16891e07153a41eb"
 
 # PV is just "git", so it can never be compared against the upstream v0.9.x
 # tags. SRCREV is pinned to master HEAD (== tag v0.9.3), so track commits.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit autotools pkgconfig
diff --git a/meta-oe/recipes-support/gnulib/gnulib_202607.bb b/meta-oe/recipes-support/gnulib/gnulib_202607.bb
index 6a6335fbd1..cd82f37626 100644
--- a/meta-oe/recipes-support/gnulib/gnulib_202607.bb
+++ b/meta-oe/recipes-support/gnulib/gnulib_202607.bb
@@ -15,7 +15,7 @@ SRCREV = "bad518fc4268ca1cdae0a9f5385b2bfd8a0486c8"
 
 SRC_URI = "git://git.savannah.gnu.org/git/gnulib.git;branch=stable-${PV};protocol=https \
 "
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 do_install () {
diff --git a/meta-oe/recipes-support/hunspell/hunspell-dictionaries.bb b/meta-oe/recipes-support/hunspell/hunspell-dictionaries.bb
index 6c3bd7766b..4080336b61 100644
--- a/meta-oe/recipes-support/hunspell/hunspell-dictionaries.bb
+++ b/meta-oe/recipes-support/hunspell/hunspell-dictionaries.bb
@@ -201,7 +201,7 @@ SRCREV = "8cfea406b505e4d7df52d5a19bce525df98c54ab"
 SRC_URI = "git://github.com/wooorm/dictionaries.git;branch=main;protocol=https"
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 do_install() {
diff --git a/meta-oe/recipes-support/idevicerestore/idevicerestore_git.bb b/meta-oe/recipes-support/idevicerestore/idevicerestore_git.bb
index 510e8e9ea2..50cff9dcfd 100644
--- a/meta-oe/recipes-support/idevicerestore/idevicerestore_git.bb
+++ b/meta-oe/recipes-support/idevicerestore/idevicerestore_git.bb
@@ -15,6 +15,6 @@ SRC_URI = "git://github.com/libimobiledevice/idevicerestore;protocol=https;branc
 
 # PV tracks master, which is ahead of the only release tag (1.0.0), so a
 # tag-based check can never resolve >= PV.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit autotools pkgconfig
diff --git a/meta-oe/recipes-support/libatasmart/libatasmart_0.19.bb b/meta-oe/recipes-support/libatasmart/libatasmart_0.19.bb
index c8d3b2fb74..a433968da8 100644
--- a/meta-oe/recipes-support/libatasmart/libatasmart_0.19.bb
+++ b/meta-oe/recipes-support/libatasmart/libatasmart_0.19.bb
@@ -12,7 +12,7 @@ SRC_URI[sha256sum] = "61f0ea345f63d28ab2ff0dc352c22271661b66bf09642db3a4049ac9db
 # Upstream defunct: 0.19 (2012) is the last release. git.0pointer.net no longer
 # serves the repo and the 0pointer.de/public/ listing returns 403, so there is
 # nothing to check against.
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 inherit autotools lib_package pkgconfig
 
diff --git a/meta-oe/recipes-support/libmimetic/libmimetic_0.9.8.bb b/meta-oe/recipes-support/libmimetic/libmimetic_0.9.8.bb
index a2de42d946..779a37ab86 100644
--- a/meta-oe/recipes-support/libmimetic/libmimetic_0.9.8.bb
+++ b/meta-oe/recipes-support/libmimetic/libmimetic_0.9.8.bb
@@ -14,7 +14,7 @@ SRC_URI += "git://github.com/LadislavSopko/mimetic/;branch=master;protocol=https
             file://0001-mimetic-Check-for-MMAP_FAILED-return-from-mmap.patch \
            "
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 CXXFLAGS += "-Wno-narrowing -std=c++14"
diff --git a/meta-oe/recipes-support/mailcap/mailcap_2.1.54.bb b/meta-oe/recipes-support/mailcap/mailcap_2.1.54.bb
index 0e2cdef478..2adc2f1ca3 100644
--- a/meta-oe/recipes-support/mailcap/mailcap_2.1.54.bb
+++ b/meta-oe/recipes-support/mailcap/mailcap_2.1.54.bb
@@ -20,7 +20,7 @@ SRC_URI = "git://github.com/InfrastructureServices/mailcap.git;protocol=https;br
 SRCREV = "9699055a1b4dfb90f7594ee2e8dda705fa56d3b8"
 
 # Release tags are r2-1-54, which the git tag check cannot map to PV
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 inherit update-alternatives
 
diff --git a/meta-oe/recipes-support/mcelog/mce-inject_git.bb b/meta-oe/recipes-support/mcelog/mce-inject_git.bb
index 40b0406c7e..b1f9fd671f 100644
--- a/meta-oe/recipes-support/mcelog/mce-inject_git.bb
+++ b/meta-oe/recipes-support/mcelog/mce-inject_git.bb
@@ -8,7 +8,7 @@ SRC_URI = "git://git.kernel.org/pub/scm/utils/cpu/mce/mce-inject.git;protocol=ht
 
 SRCREV = "ca81c1dbed5c7e30fe79d44953ccfeaab98d2b4f"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 DEPENDS = "bison-native"
 
diff --git a/meta-oe/recipes-support/mcelog/mce-test_git.bb b/meta-oe/recipes-support/mcelog/mce-test_git.bb
index 3f1e9621f4..995d69304c 100644
--- a/meta-oe/recipes-support/mcelog/mce-test_git.bb
+++ b/meta-oe/recipes-support/mcelog/mce-test_git.bb
@@ -18,7 +18,7 @@ PV = "20230601+git"
 
 # Upstream has a single ancient tag (v1.0) which is older than the snapshot
 # date used as PV, so tag-based checking cannot work; track commits instead.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 RDEPENDS:${PN} = "mcelog mce-inject dialog bash"
 
diff --git a/meta-oe/recipes-support/media-types/media-types_14.0.0.bb b/meta-oe/recipes-support/media-types/media-types_14.0.0.bb
index 0f28a7aca4..8b05aad50b 100644
--- a/meta-oe/recipes-support/media-types/media-types_14.0.0.bb
+++ b/meta-oe/recipes-support/media-types/media-types_14.0.0.bb
@@ -31,7 +31,7 @@ ALTERNATIVE_PRIORITY = "90"
 ALTERNATIVE:${PN} = "mime.types"
 ALTERNATIVE_LINK_NAME[mime.types] = "${sysconfdir}/mime.types"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 # Debian used to have mime-support package which was media-types and
 # mailcap recipes in one.
diff --git a/meta-oe/recipes-support/pidgin/funyahoo-plusplus_git.bb b/meta-oe/recipes-support/pidgin/funyahoo-plusplus_git.bb
index c547b0532e..4acc77bbba 100644
--- a/meta-oe/recipes-support/pidgin/funyahoo-plusplus_git.bb
+++ b/meta-oe/recipes-support/pidgin/funyahoo-plusplus_git.bb
@@ -11,7 +11,7 @@ SRC_URI = "git://github.com/EionRobb/funyahoo-plusplus;branch=master;protocol=ht
 SRCREV = "fbbd9c591100aa00a0487738ec7b6acd3d924b3f"
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 do_compile() {
diff --git a/meta-oe/recipes-support/pidgin/icyque_git.bb b/meta-oe/recipes-support/pidgin/icyque_git.bb
index 6b7ee79b12..e4b03c3384 100644
--- a/meta-oe/recipes-support/pidgin/icyque_git.bb
+++ b/meta-oe/recipes-support/pidgin/icyque_git.bb
@@ -13,7 +13,7 @@ SRC_URI = "git://github.com/EionRobb/icyque;branch=master;protocol=https"
 SRCREV = "4d52dbec871b1857653335c0c4173f51806e6b72"
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 do_compile() {
diff --git a/meta-oe/recipes-support/poppler/poppler-data_0.4.12.bb b/meta-oe/recipes-support/poppler/poppler-data_0.4.12.bb
index 75e4c2e978..d0cead37d6 100644
--- a/meta-oe/recipes-support/poppler/poppler-data_0.4.12.bb
+++ b/meta-oe/recipes-support/poppler/poppler-data_0.4.12.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=96287d49ec274d9c3222b5f966c132fd \
 
 inherit allarch
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 CMAP_RESOURCES_BASE = "https://github.com/adobe-type-tools/cmap-resources/raw/0561ebca035813ed04c3485bca636a0aa7abdc1d/cmapresources_identity-0/CMap"
 
diff --git a/meta-oe/recipes-support/re2/re2_2025.11.05.bb b/meta-oe/recipes-support/re2/re2_2025.11.05.bb
index 21430a1f7f..e7f1aa4bfd 100644
--- a/meta-oe/recipes-support/re2/re2_2025.11.05.bb
+++ b/meta-oe/recipes-support/re2/re2_2025.11.05.bb
@@ -17,7 +17,7 @@ UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+(-\d+)+)"
 # parses "2025-11-05" as version "2025-11" + revision "05", so the two can never
 # compare equal. Flag the version as unknown rather than permanently broken: a
 # genuinely newer upstream tag still shows up as KNOWN_BROKEN.
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 DEPENDS = "abseil-cpp ${@bb.utils.contains('PTEST_ENABLED', '1', 'gtest googlebenchmark', '', d)}"
 
diff --git a/meta-oe/recipes-support/reboot-mode/reboot-mode_git.bb b/meta-oe/recipes-support/reboot-mode/reboot-mode_git.bb
index 0d4ad3116b..c253d3e469 100644
--- a/meta-oe/recipes-support/reboot-mode/reboot-mode_git.bb
+++ b/meta-oe/recipes-support/reboot-mode/reboot-mode_git.bb
@@ -8,7 +8,7 @@ SRCREV = "79ee4bec82a910a29967b8608ab6750bcb0736ad"
 
 
 # Upstream repo has not made releases/tags after 1.0.0
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 do_compile() {
     ${CC} ${CFLAGS} ${LDFLAGS} ${S}/reboot-mode.c -o ${B}/reboot-mode
diff --git a/meta-oe/recipes-support/serial-utils/pty-forward-native.bb b/meta-oe/recipes-support/serial-utils/pty-forward-native.bb
index 6f1695dd0d..8cd3951eaf 100644
--- a/meta-oe/recipes-support/serial-utils/pty-forward-native.bb
+++ b/meta-oe/recipes-support/serial-utils/pty-forward-native.bb
@@ -9,7 +9,7 @@ FILESEXTRAPATHS:prepend := "${THISDIR}/serial-forward:"
 SRC_URI = "git://github.com/freesmartphone/cornucopia.git;protocol=https;branch=master \
            file://0001-correct-the-typo-in-include-file-name-string.h.patch;striplevel=3 \
           "
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 S = "${UNPACKDIR}/${BP}/tools/serial_forward"
 
 inherit autotools native
diff --git a/meta-oe/recipes-support/serial-utils/serial-forward_git.bb b/meta-oe/recipes-support/serial-utils/serial-forward_git.bb
index aaa88b83e1..a01708d5de 100644
--- a/meta-oe/recipes-support/serial-utils/serial-forward_git.bb
+++ b/meta-oe/recipes-support/serial-utils/serial-forward_git.bb
@@ -9,7 +9,7 @@ SRC_URI = "git://github.com/freesmartphone/cornucopia.git;branch=master;protocol
            file://0001-serial_forward-Disable-default-static-linking.patch;striplevel=3 \
            file://0001-correct-the-typo-in-include-file-name-string.h.patch;striplevel=3 \
           "
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 S = "${UNPACKDIR}/${BP}/tools/serial_forward"
 
 inherit autotools
diff --git a/meta-oe/recipes-support/smarty/smarty_5.9.1.bb b/meta-oe/recipes-support/smarty/smarty_5.9.1.bb
index 91341a1649..44aef44942 100644
--- a/meta-oe/recipes-support/smarty/smarty_5.9.1.bb
+++ b/meta-oe/recipes-support/smarty/smarty_5.9.1.bb
@@ -15,10 +15,10 @@ SRC_URI = "git://github.com/smarty-php/smarty.git;protocol=https;branch=master;t
 SRCREV = "0bf498be1fa80e71de6c0ad4cfb4b724e59ad21e"
 
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 # `make clean` removes files, they can't be rebuild with `make all`
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 do_configure[noexec] = True
 do_compile[noexec] = True
diff --git a/meta-oe/recipes-support/usbids/usbids_2026.11.25.bb b/meta-oe/recipes-support/usbids/usbids_2026.11.25.bb
index a88d99bbf2..756f98cf5e 100644
--- a/meta-oe/recipes-support/usbids/usbids_2026.11.25.bb
+++ b/meta-oe/recipes-support/usbids/usbids_2026.11.25.bb
@@ -11,7 +11,7 @@ SRCREV = "ccc5a57d84913b05486abf86696d36f7574ba483"
 
 # The database is published as a rolling git repo with no tags or releases, so
 # track new commits instead.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 do_install() {
diff --git a/meta-oe/recipes-support/utouch/utouch-evemu_git.bb b/meta-oe/recipes-support/utouch/utouch-evemu_git.bb
index fdb717e8d9..fc4b3fa2a5 100644
--- a/meta-oe/recipes-support/utouch/utouch-evemu_git.bb
+++ b/meta-oe/recipes-support/utouch/utouch-evemu_git.bb
@@ -18,7 +18,7 @@ PV = "1.0.6+git"
 # development head, so tag comparison always looks like a regression. Upstream
 # development moved to gitlab.freedesktop.org/libevdev/evemu (2.x), which is a
 # different source; track new commits on the current remote instead.
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 PARALLEL_MAKE = ""
diff --git a/meta-oe/recipes-support/vboxguestdrivers/vboxguestdrivers_7.2.22.bb b/meta-oe/recipes-support/vboxguestdrivers/vboxguestdrivers_7.2.22.bb
index 7c11f560eb..b8db01fc53 100644
--- a/meta-oe/recipes-support/vboxguestdrivers/vboxguestdrivers_7.2.22.bb
+++ b/meta-oe/recipes-support/vboxguestdrivers/vboxguestdrivers_7.2.22.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://${UNPACKDIR}/${VBOX_NAME}/COPYING;md5=217590d3a513571
 
 DEPENDS = "virtual/kernel"
 # Besides the kernel modules, this recipe also builds a userspace utility
-# (utils/mount.vboxsf). module.bbclass sets INHIBIT_DEFAULT_DEPS=1, which drops
+# (utils/mount.vboxsf). module.bbclass sets INHIBIT_DEFAULT_DEPS = True, which drops
 # BASE_DEFAULT_DEPS ("virtual/cross-cc virtual/compilerlibs virtual/libc") and
 # only re-adds virtual/cross-cc + virtual/cross-binutils. As a result the target
 # libc headers/crt objects are never staged into recipe-sysroot, so the userspace
diff --git a/meta-oe/recipes-support/websocketpp/websocketpp_0.8.4-cpprest-lts.bb b/meta-oe/recipes-support/websocketpp/websocketpp_0.8.4-cpprest-lts.bb
index 8db348b228..a250e82582 100644
--- a/meta-oe/recipes-support/websocketpp/websocketpp_0.8.4-cpprest-lts.bb
+++ b/meta-oe/recipes-support/websocketpp/websocketpp_0.8.4-cpprest-lts.bb
@@ -21,7 +21,7 @@ RDEPENDS:${PN}-dev = ""
 SRCREV = "c011de4608e8221412f2ea9be5d755a68a4e5e29"
 
 # The fork has no release tags to compare PV with, so check for new commits
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 inherit cmake
diff --git a/meta-oe/recipes-support/zile/zile_2.6.4.bb b/meta-oe/recipes-support/zile/zile_2.6.4.bb
index eb677d1019..b1cc26f37e 100644
--- a/meta-oe/recipes-support/zile/zile_2.6.4.bb
+++ b/meta-oe/recipes-support/zile/zile_2.6.4.bb
@@ -17,7 +17,7 @@ inherit autotools pkgconfig vala
 # source tree, so build in-tree. The shipped maintainer GNUmakefile aborts on
 # "make clean" before configure, so skip the preconfigure clean.
 B = "${S}"
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 # zile ships a pre-generated aclocal.m4 with the pkg-config macros but does not
 # carry pkg.m4 in its m4/ macro dir. With newer autoconf/automake, autoreconf
diff --git a/meta-oe/recipes-test/cunit/cunit_2.1-3.bb b/meta-oe/recipes-test/cunit/cunit_2.1-3.bb
index fd51e024bb..2cf31d2ad7 100644
--- a/meta-oe/recipes-test/cunit/cunit_2.1-3.bb
+++ b/meta-oe/recipes-test/cunit/cunit_2.1-3.bb
@@ -38,4 +38,4 @@ BBCLASSEXTEND = "native"
 # NOTE: make clean
 # CDPATH="${ZSH_VERSION+.}:" && cd . && /bin/sh /Users/aks/code/os/cunit/cunit/missing autoconf
 # /bin/sh: 0: cannot open /Users/aks/code/os/cunit/cunit/missing: No such file
-CLEANBROKEN = "1"
+CLEANBROKEN = True
diff --git a/meta-oe/recipes-test/fbtest/fb-test_1.1.0.bb b/meta-oe/recipes-test/fbtest/fb-test_1.1.0.bb
index 98db76eda1..77e5ef5575 100644
--- a/meta-oe/recipes-test/fbtest/fb-test_1.1.0.bb
+++ b/meta-oe/recipes-test/fbtest/fb-test_1.1.0.bb
@@ -7,7 +7,7 @@ SRCREV = "063ec650960c2d79ac51f5c5f026cb05343a33e2"
 SRC_URI = "git://github.com//ponty/fb-test-app.git;branch=master;protocol=https"
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 do_install() {
diff --git a/meta-oe/recipes-test/linux-serial-test/linux-serial-test_git.bb b/meta-oe/recipes-test/linux-serial-test/linux-serial-test_git.bb
index 2837a1c7c5..51ec2bf753 100644
--- a/meta-oe/recipes-test/linux-serial-test/linux-serial-test_git.bb
+++ b/meta-oe/recipes-test/linux-serial-test/linux-serial-test_git.bb
@@ -8,7 +8,7 @@ PV = "0+git"
 SRCREV = "6a28493a29f7b941172bc58cf4fdabbf8109022f"
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 inherit cmake
diff --git a/meta-oe/recipes-test/pm-qa/pm-qa_git.bb b/meta-oe/recipes-test/pm-qa/pm-qa_git.bb
index 4bb3e60126..9a6429f4be 100644
--- a/meta-oe/recipes-test/pm-qa/pm-qa_git.bb
+++ b/meta-oe/recipes-test/pm-qa/pm-qa_git.bb
@@ -17,7 +17,7 @@ SRC_URI = " \
 
 # git.linaro.org no longer serves this repo (HTTP 504) and there is no
 # replacement upstream, so no version can be resolved.
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 
 CFLAGS += "-pthread"
diff --git a/meta-oe/recipes-test/syzkaller/syzkaller_git.bb b/meta-oe/recipes-test/syzkaller/syzkaller_git.bb
index 59e8efb371..d7e1376d22 100644
--- a/meta-oe/recipes-test/syzkaller/syzkaller_git.bb
+++ b/meta-oe/recipes-test/syzkaller/syzkaller_git.bb
@@ -14,7 +14,7 @@ SRCREV = "e1f06033b21b05580a0f70130bae79f56b54f31b"
 require ${BPN}-go-mods.inc
 
 # Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit go-mod
 
