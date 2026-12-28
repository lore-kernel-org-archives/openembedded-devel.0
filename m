Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25714.1798440292212096835
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:44:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=yGPDNLtY;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso9379596eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440291; x=1799045091; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3pysw0mv0S9VcvuU61kuDeBEFpejT1z6uka2p9gEdos=;
        b=yGPDNLtYUVhjwFZIcWB0otqHxGC5QTBjsn3p//E4xv96BOUPnHorxTUsgumiHhfJ5G
         aIRkZS8jPgOk+JdkwIKM2tAxYy2QQ+h2UdlfMX9+kQC4DlxZUhMJDy0ejhskmQzg+/kT
         rxsabCdbyxld1AeB1WScBihrRpqUZkuJmKBr2Xul5v+autTCxLu+MTh1hnK092DR0vej
         yHhfi5R4nVzAu6RsXz6OgePkudHGWmFM9L+FlCcpuyjntJZc1w/Ua4jgYO3+pg+Ia0P2
         6m/MejLL6O+ehW8r2yxGsMseiHR+UGqigNgUP/gbTfv7ZH2Hnad2aeSpgUdM+x6+lb2J
         JSCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440291; x=1799045091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3pysw0mv0S9VcvuU61kuDeBEFpejT1z6uka2p9gEdos=;
        b=BrqUAoJ13XPm0BniuUmJFk3ItwrXlEOKloEmAyItqSed/lVIDkIgwj8Tg/LtZpeF5c
         IarcV8moJ+rDj+QLBwh2AF81Jj8aUmqgQV3m2fdVyF3gPCm/d++Q+Wt39WK58h279x8Y
         yMePeL2h5hFShCcJ4xgqbKV65kKUegPsWl2Tp+7U4YtCN7wGkPtHjxXQP6VJgKuPOSDH
         krcWCMXjEiJPPJltqMIiGAGo/KOvKbnko2uY/P+dde8NAXjtKatelzfg0cnblA9DDdhr
         UafBlfj5TqxNIXGRsVz4KbqJ8vzwYwOrTw08nY2nmLfEtLy1DOxcq/DHA5Kjcz3qyg+l
         v0Nw==
X-Gm-Message-State: AB4q+uF1z77gDev8AiSaJvrlSbP5xLB4GIQMf6TlGUURZYboXDBQAoll
	848y0ZeWUdCbzD5VbC/7EVNaHuPkUXH5OF1kLXwAK+vdFiox9ePVp1pDdKUADUHS3e4=
X-Gm-Gg: AZFdTZcFXeRl3RdpMV9S4wcexqIfphjvdidrM0OJXaV+LZOeAVCCiIhkmg2zphJv1Ie
	5DiMOAbmovNWp1V/QaaU9VGWbPGHkJtoqqGYqiacdi6Byj7gc8zhvSYZuhszqaI1j8d15UGfho4
	xsfYSrEiHancQHjPnJw2ftoy2MlC+j6MzohH6YTD2NELcnriRCjpAgzMiiJ3nPeXXZT+MDzZoo5
	PA/iiqpbfWLJtWio+5Vw3OZ8AacO3B6vFdSn0FDjLfkPmUN/Wo3VoAuayjZgspkFjuWY9OrhFJe
	KjzEQgPl79q0wsVTj4s69gpFVBlP6/r5/M1Zsv5EBmlc+ui6oSsozIFI7fp/crMEUaISJ/ri2pF
	slndLhbxdv7wCb9KGIkrfqPS4bcDDYasLZJMJ60LNjPpEZEVv738oDOI3kBbvtUtM1lysQU/1Vo
	b8iWMYPwTgF7JIt/bib3niiADL9JHRdxaYmxvVtnHl5mUGEZNhlUdM/PfpBV/lWjp1uKak7cA6B
	uUkD0A7X2joabTwmWtZr9ayFUrEl1ANiwEANy71U6vRtjo030wNnJ7aRYFS9cpW5wgrYj00ikFr
	2yADvrNLvV0qZ6yP42viuafDSporhlQY5978vREKGokx8UiDrrWRBquOe5HoJlZVprb42Eat/zW
	z8HX1u3EotL8sRhMO/ImsVO3mc7UK2rhYVpc9b2GhImX7hzdhEnW2t/TwdaWwvZpm2DDNm/Dpzj
	7gqJJKfEV4qKF9oJSiBjTcv3q+qlqvUm6jloYVajH3wQNl6eWHUm11NK4PqmZTgBY9E6+13NGRH
	5NFuO5hbUk4fYOB/lvImV4do8sfTQlWa1YxPV2paavrgnAsxmfofHuryxYN/z3N9JjPtSQCyFck
	sj3p1sxpvdsYfF5kZ82fs+XZSC9IUgtwn+W7Dx/9TPOydB4=
X-Received: by 2002:a05:7300:2302:b0:38a:9ce4:6aa with SMTP id 5a478bee46e88-38b278af0c0mr26497216eec.32.1798440291415;
        Sun, 27 Dec 2026 22:44:51 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.44.50
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:44:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 01/19] canopenterm: run the upstream unit tests as ptest
Date: Sun, 27 Dec 2026 22:44:30 -0800
Message-ID: <20261228064448.1120267-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135092
Content-Type: text/plain; charset="utf-8"

The recipe inherited ptest but had no run-ptest, so the ptest package
ran nothing.

Build upstream's CMocka test program and run it with the data files it
expects. It is compiled directly from the recipe because upstream's
BUILD_TESTS option downloads its own copy of cmocka, even when the
other libraries come from the system.

Leave out test_python_920_picoterm and test_python_990_extras: they
need the picoterm module and pkpy.TValue of pocketpy 2.2.0, which
pocketpy 2.2.1 removed.

test_dict_lookup() is a single function of almost 100000 lines and takes
clang 18 minutes to compile. Split it into functions of 200 checks,
which brings the whole ptest build down to 38 seconds.

Add it to the list of slow ptests.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../include/ptest-packagelists-meta-oe.inc    |  1 +
 .../canopenterm/canopenterm/run-ptest         | 14 +++++++++
 .../canopenterm/canopenterm_2.04.bb           | 31 +++++++++++++++++--
 3 files changed, 44 insertions(+), 2 deletions(-)
 create mode 100755 meta-oe/recipes-extended/canopenterm/canopenterm/run-ptest

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index 7ba7fe2867..dd482da902 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -82,6 +82,7 @@ PTESTS_FAST_META_OE:remove:riscv32 = "botan nodejs oprofile"
 
 PTESTS_SLOW_META_OE = "\
     c-ares \
+    canopenterm \
     ${@bb.utils.contains('DISTRO_FEATURES', 'x11', 'freerdp', '', d)} \
     fftw \
     jsoncpp \
diff --git a/meta-oe/recipes-extended/canopenterm/canopenterm/run-ptest b/meta-oe/recipes-extended/canopenterm/canopenterm/run-ptest
new file mode 100755
index 0000000000..9022d2fd9f
--- /dev/null
+++ b/meta-oe/recipes-extended/canopenterm/canopenterm/run-ptest
@@ -0,0 +1,14 @@
+#!/bin/sh
+
+log=$(mktemp)
+./run_unit_tests > "$log" 2>&1
+ret=$?
+
+# Translate the per-test lines, but not the summary that repeats the failures
+sed -e '/^\[==========\] .* run\./,$b' \
+    -e 's/^.*\[ *OK *\] *\([A-Za-z0-9_]*\).*/PASS: \1/' \
+    -e 's/^.*\[ *FAILED *\] *\([A-Za-z0-9_]*\).*/FAIL: \1/' \
+    -e 's/^.*\[ *SKIPPED *\] *\([A-Za-z0-9_]*\).*/SKIP: \1/' "$log"
+rm -f "$log"
+
+exit $ret
diff --git a/meta-oe/recipes-extended/canopenterm/canopenterm_2.04.bb b/meta-oe/recipes-extended/canopenterm/canopenterm_2.04.bb
index 53fd9e82a7..2c40e3454f 100644
--- a/meta-oe/recipes-extended/canopenterm/canopenterm_2.04.bb
+++ b/meta-oe/recipes-extended/canopenterm/canopenterm_2.04.bb
@@ -13,9 +13,13 @@ BUGTRACKER = "https://github.com/CANopenTerm/CANopenTerm/issues"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=8977ecf3af54da2a5271158cc969bd45"
 
-DEPENDS = "canvenient cjson isocline libinih libsdl3 lua pocketpy"
+DEPENDS = "canvenient cjson isocline libinih libsdl3 lua pocketpy \
+           ${@'cmocka' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
+           "
 
-SRC_URI = "git://github.com/CANopenTerm/CANopenTerm.git;protocol=https;branch=main;tag=v${PV}"
+SRC_URI = "git://github.com/CANopenTerm/CANopenTerm.git;protocol=https;branch=main;tag=v${PV} \
+           file://run-ptest \
+           "
 SRCREV  = "786e89e5378f5b4cc9371029eda86ca0c3b76498"
 
 
@@ -23,6 +27,29 @@ inherit cmake ptest
 
 EXTRA_OECMAKE += "-DUSE_SYSTEM_LIBS=ON"
 
+# Upstream's BUILD_TESTS downloads its own copies of cmocka and other libraries
+do_compile_ptest() {
+    # These two test pocketpy 2.2.0 features that pocketpy 2.2.1 removed
+    sed -i -e '/cmocka_unit_test(test_python_920_picoterm)/d' \
+        -e '/cmocka_unit_test(test_python_990_extras)/d' ${S}/src/tests/run_unit_tests.c
+    # test_dict_lookup() has 100000 lines and takes clang 18 minutes: split it
+    awk '/^    assert_string_equal\(dict_lookup\(/ && ++c % 200 == 0 {
+            f = "test_dict_lookup_" c / 200
+            print "    void " f "(void** state);\n    " f "(state);\n}\n\nvoid " f "(void** state)\n{\n    (void)state;"
+        }
+        { print }' ${S}/src/tests/test_dict.c > ${B}/test_dict_split.c
+    ${CC} ${CFLAGS} ${LDFLAGS} -DLUA_USE_LINUX \
+        -I${STAGING_INCDIR}/cjson -I${S}/src -I${S}/src/api -I${S}/src/codb2json -I${S}/src/core -I${S}/src/os -I${S}/src/widget -I${S}/src/tests \
+        $(ls ${S}/src/tests/*.c | grep -v /test_dict.c) ${B}/test_dict_split.c ${S}/src/codb2json/codb2json.c -o ${B}/run_unit_tests \
+        -Wl,--wrap=can_read -Wl,--wrap=can_write ${B}/libcore.a \
+        -lcmocka -lSDL3 -lCANvenient -lcjson -llua -linih -lisocline -lpocketpy -lreadline -lhistory -lm
+}
+
+do_install_ptest() {
+    install -m 0755 ${B}/run_unit_tests ${D}${PTEST_PATH}/
+    cp -r --no-preserve=ownership ${S}/export/* ${D}${PTEST_PATH}/
+}
+
 FILES:${PN} += "${bindir}/CANopenTerm ${bindir}/codb2json ${datadir}"
 
 RDEPENDS:${PN} = "canvenient cjson libinih libsdl3 lua pocketpy"
