Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98933.1797338470203279783
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:41:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=cWfFLHuR;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.167.45, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c344258d79so1141206e87.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 04:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797338468; x=1797943268; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eiJjHrVBd50DUxHkfTQaQcM2Li5IsTsKRVWGB8NWQUU=;
        b=cWfFLHuRSXE7AGJVDLIS7OWOWAvqtCP/8ENeP+fshpodWqJErq00n1XgO6NQMZH6Al
         apBzWqNZFHwbLJSovPLGn2y/o005tbcdYg3guA8nGC+Q6lSMBqUEPRBEShbQWGAf00gx
         vPH4MOrlGZ5TxsIyx1B7DjuButThA6pmaAwKQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338468; x=1797943268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eiJjHrVBd50DUxHkfTQaQcM2Li5IsTsKRVWGB8NWQUU=;
        b=mflgSMTReqCUjdq0W6+Jv/YCXFISPsJ5tpD92tNB91ENcejqvbK/O8U73/BvDBYUFk
         FyNxPpItB5bQc59BAeyc6TLG6Xh7AWgPVAmx11NdRaUKcM5bWDtLnDumfD5QP+jKBMzY
         EAEaF0HdpiIrrX22JcmJBO1ZhkARA11iKhBRVNJ0+Wq/SGXQsldSiIc9EPFcXNnENiK/
         cihKKb40ZoqKgBQsTWojK7xJ8g/cLXHJgju2kVUMWa97DeZyqo6NJihTl8mnLDd0uSdK
         TycbsdCS1wX7Qu1EvMKO21eLDngnS6QPf+NuxEATl9/p/10yb36G9Sbx/u57rYWyYqG9
         U0/g==
X-Gm-Message-State: AB4q+uEKFQWj6opOHpPFaZaQu5W17GrVoknb/aJ7JVRWqZlrpAWOCHT8
	O28AvCwFWf5cQdX85v6t3QzoV08aXrurG0zbjwMh/SfiimnPKLLTsz69hoPzKPA/amv1s+Raxin
	92AF+PsY=
X-Gm-Gg: AZFdTZdjwP9L/Kr+4m+FrMb+IDWZEIDSe5NIhrtcVNuK6xV1idOpTDrCSR1Xhl4LTyQ
	wj3Wz7ym7J1w6ocqmyhKLL+eOrxMvydFMVrjXS3/y2TZ1O+agW09nWML6Z+QLk+miFm9sbe6Y8C
	wnyvpV8iBuu95+pwHR27E1NEdNOY6Im3tirRtPoJ3NoV+VqBJJVLohL0xwh2UN8YemtRv1Kl6pa
	IaVbGdB2C7hm7midTxVByw1ACoI+ASSTJ3lM2vG2eiMG3q8azmlzu8YatosZ/HekiXsrAQUD61Y
	+aWb7ojjlrGgm41kKA0TzkKPJFCH4d/WnLpR+bdMeosV3t2PSIwPjFWZgSROwadcHH/EscfMsfh
	vK9Aeom1Ej93wiKLRyZ4Ia0DL3VYLUuGu9VT2QwRS2ieo51Am1MZb90WmyX6t7q19EKynw8z972
	jr4N150c2nPo1GiRs71H2JlOPDNZ9wWptT+FRhcPTOeWhIZdScgkQP7dbWw9huAKewhlGgg7wM7
	yrK5zeUHoScOF7YSAEA/B3yrZ+xE9Q590C4u67GP6tPLeumVbq/WLqjuEKybKUVZNmOkts3KFKj
	BRUTvyk7qeboN9YRsdJ3OhJDidBjlbm3c+AT2kZD4QncOM6W7YZ1SUXH
X-Received: by 2002:a05:600c:628e:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bd8b92dce2mr59257285e9.16.1797338457731;
        Tue, 15 Dec 2026 04:40:57 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88446966sm75898515e9.0.2026.12.15.04.40.56
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:40:56 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 4/9] meta-multimedia: Use booleans for more variables
Date: Tue, 15 Dec 2026 12:40:45 +0000
Message-ID: <20261215124050.260560-4-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
References: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 12:41:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134466
Content-Type: text/plain; charset="utf-8"

Convert EXCLUDE_FROM_WORLD, INHIBIT_PACKAGE_DEBUG_SPLIT, CLEANBROKEN,
UPSTREAM_VERSION_UNKNOWN and UPSTREAM_CHECK_COMMITS to
boolean values to match OE-Core/Bitbake changes.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-multimedia/recipes-dvb/tvheadend/tvheadend_git.bb          | 2 +-
 .../recipes-multimedia/dvb-apps/dvb-apps_1.1.1.20140321.bb      | 2 +-
 meta-multimedia/recipes-multimedia/flite/flite_2.2.bb           | 2 +-
 .../images/meta-multimedia-image-ptest-all.bb                   | 2 +-
 meta-multimedia/recipes-multimedia/libyuv/libyuv.bb             | 2 +-
 meta-multimedia/recipes-multimedia/rav1e/librav1e_p20250902.bb  | 2 +-
 meta-multimedia/recipes-multimedia/sox/sox_14.4.2.bb            | 2 +-
 meta-multimedia/recipes-multimedia/svt-av1/svt-av1_4.3.0.bb     | 2 +-
 meta-multimedia/recipes-multimedia/tremor/tremor_20180319.bb    | 2 +-
 meta-multimedia/recipes-multimedia/vlc/vlc_3.0.24.bb            | 2 +-
 10 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/meta-multimedia/recipes-dvb/tvheadend/tvheadend_git.bb b/meta-multimedia/recipes-dvb/tvheadend/tvheadend_git.bb
index 4752e30e13..4d2a4bcc3f 100644
--- a/meta-multimedia/recipes-dvb/tvheadend/tvheadend_git.bb
+++ b/meta-multimedia/recipes-dvb/tvheadend/tvheadend_git.bb
@@ -31,7 +31,7 @@ EXTRA_OECONF += "--arch=${TARGET_ARCH} \
 EXTRA_OECONF:append:libc-musl = " --disable-execinfo"
 
 EXTRA_OEMAKE = "CFLAGS_NO_WERROR=yes"
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 do_configure:append() {
     sed -i -e "s|${WORKDIR}|<TOPDIR>|g" ${B}/build.linux/build.c
diff --git a/meta-multimedia/recipes-multimedia/dvb-apps/dvb-apps_1.1.1.20140321.bb b/meta-multimedia/recipes-multimedia/dvb-apps/dvb-apps_1.1.1.20140321.bb
index 05ac373fa3..624d00e96b 100644
--- a/meta-multimedia/recipes-multimedia/dvb-apps/dvb-apps_1.1.1.20140321.bb
+++ b/meta-multimedia/recipes-multimedia/dvb-apps/dvb-apps_1.1.1.20140321.bb
@@ -16,7 +16,7 @@ SRC_URI[sha256sum] = "f39e2f0ebed7e32bce83522062ad4d414f67fccd5df1b647618524497e
 S = "${UNPACKDIR}/${BPN}-3d43b280298c"
 
 # The linuxtv hg server is gone and dvb-apps is no longer developed
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 inherit perlnative
 
diff --git a/meta-multimedia/recipes-multimedia/flite/flite_2.2.bb b/meta-multimedia/recipes-multimedia/flite/flite_2.2.bb
index af543af80e..5ce775aa67 100644
--- a/meta-multimedia/recipes-multimedia/flite/flite_2.2.bb
+++ b/meta-multimedia/recipes-multimedia/flite/flite_2.2.bb
@@ -26,4 +26,4 @@ do_install:append() {
 # | make[1]: *** No rule to make target 'flite_voice_list.c', needed by 'all'.  Stop.
 PARALLEL_MAKE = ""
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
diff --git a/meta-multimedia/recipes-multimedia/images/meta-multimedia-image-ptest-all.bb b/meta-multimedia/recipes-multimedia/images/meta-multimedia-image-ptest-all.bb
index a79df33c57..33d8d0ef21 100644
--- a/meta-multimedia/recipes-multimedia/images/meta-multimedia-image-ptest-all.bb
+++ b/meta-multimedia/recipes-multimedia/images/meta-multimedia-image-ptest-all.bb
@@ -17,7 +17,7 @@ do_testimage[depends] = "${@' '.join(['meta-multimedia-image-ptest-'+x+':do_test
 do_build[depends] = "${@' '.join(['meta-multimedia-image-ptest-'+x+':do_build' for x in d.getVar('PTESTS_META_MULTIMEDIA').split()])}"
 
 # normally image.bbclass would do this
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 python () {
     if bb.utils.contains('IMAGE_CLASSES', 'testimage', True, False, d):
diff --git a/meta-multimedia/recipes-multimedia/libyuv/libyuv.bb b/meta-multimedia/recipes-multimedia/libyuv/libyuv.bb
index 70de15c7f0..bc5e60d6e4 100644
--- a/meta-multimedia/recipes-multimedia/libyuv/libyuv.bb
+++ b/meta-multimedia/recipes-multimedia/libyuv/libyuv.bb
@@ -10,7 +10,7 @@ SRC_URI = "git://chromium.googlesource.com/libyuv/libyuv;protocol=https;branch=m
 SRCREV = "a149f27525784c9f820a2ff0a536a72cec24e73c"
 PV = "0.1+git"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit cmake
 
diff --git a/meta-multimedia/recipes-multimedia/rav1e/librav1e_p20250902.bb b/meta-multimedia/recipes-multimedia/rav1e/librav1e_p20250902.bb
index 00dbc7418e..2d65a229c7 100644
--- a/meta-multimedia/recipes-multimedia/rav1e/librav1e_p20250902.bb
+++ b/meta-multimedia/recipes-multimedia/rav1e/librav1e_p20250902.bb
@@ -19,4 +19,4 @@ DEPENDS:append:x86 = " nasm-native"
 DEPENDS:append:x86-64 = " nasm-native"
 
 # TODO we need to pass -fdebug-prefix-map to the nasm calls
-INHIBIT_PACKAGE_DEBUG_SPLIT:x86-64 = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT:x86-64 = True
diff --git a/meta-multimedia/recipes-multimedia/sox/sox_14.4.2.bb b/meta-multimedia/recipes-multimedia/sox/sox_14.4.2.bb
index 94e3bc82a1..1583fd0224 100644
--- a/meta-multimedia/recipes-multimedia/sox/sox_14.4.2.bb
+++ b/meta-multimedia/recipes-multimedia/sox/sox_14.4.2.bb
@@ -57,4 +57,4 @@ inherit autotools pkgconfig
 # Enable largefile support
 CFLAGS += "-D_FILE_OFFSET_BITS=64"
 
-EXCLUDE_FROM_WORLD = "${@bb.utils.contains("LICENSE_FLAGS_ACCEPTED", "commercial", "0", "1", d)}"
+EXCLUDE_FROM_WORLD = "${@bb.utils.contains("LICENSE_FLAGS_ACCEPTED", "commercial", "False", "True", d)}"
diff --git a/meta-multimedia/recipes-multimedia/svt-av1/svt-av1_4.3.0.bb b/meta-multimedia/recipes-multimedia/svt-av1/svt-av1_4.3.0.bb
index 771d7b4c95..9259d3a7a4 100644
--- a/meta-multimedia/recipes-multimedia/svt-av1/svt-av1_4.3.0.bb
+++ b/meta-multimedia/recipes-multimedia/svt-av1/svt-av1_4.3.0.bb
@@ -10,5 +10,5 @@ DEPENDS = "nasm-native"
 SRC_URI = "git://gitlab.com/AOMediaCodec/SVT-AV1.git;protocol=https;nobranch=1;tag=v${PV}"
 SRCREV = "e3d63405f9ba8219913a7276c2c47d10e5d022fe"
 
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
diff --git a/meta-multimedia/recipes-multimedia/tremor/tremor_20180319.bb b/meta-multimedia/recipes-multimedia/tremor/tremor_20180319.bb
index f6c9ebccc8..f976d66434 100644
--- a/meta-multimedia/recipes-multimedia/tremor/tremor_20180319.bb
+++ b/meta-multimedia/recipes-multimedia/tremor/tremor_20180319.bb
@@ -11,7 +11,7 @@ SRC_URI = "git://gitlab.xiph.org/xiph/tremor.git;protocol=https;branch=master \
 "
 SRCREV = "820fb3237ea81af44c9cc468c8b4e20128e3e5ad"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 inherit autotools pkgconfig
diff --git a/meta-multimedia/recipes-multimedia/vlc/vlc_3.0.24.bb b/meta-multimedia/recipes-multimedia/vlc/vlc_3.0.24.bb
index 447ab42baa..3758395ec1 100644
--- a/meta-multimedia/recipes-multimedia/vlc/vlc_3.0.24.bb
+++ b/meta-multimedia/recipes-multimedia/vlc/vlc_3.0.24.bb
@@ -133,7 +133,7 @@ FILES:${PN}-staticdev += "\
 
 INSANE_SKIP:${PN} = "dev-so"
 
-EXCLUDE_FROM_WORLD = "${@bb.utils.contains("LICENSE_FLAGS_ACCEPTED", "commercial", "0", "1", d)}"
+EXCLUDE_FROM_WORLD = "${@bb.utils.contains("LICENSE_FLAGS_ACCEPTED", "commercial", "False", "True", d)}"
 
 CVE_STATUS[CVE-2026-26227] = "not-applicable-platform: the vulnerability is Android-specific"
 CVE_STATUS[CVE-2026-26228] = "not-applicable-platform: the vulnerability is Android-specific"
