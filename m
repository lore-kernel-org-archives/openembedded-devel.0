Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25840.1798440303427039159
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oAN8h+ch;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a2a394335so6630933eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440303; x=1799045103; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3UYl/te7JcRQMMt1BFednTw/GOVyKgK0nfE1fsN5nWA=;
        b=oAN8h+chSO1gnZ6x8RZkUZbOldNHEEYPkRV1MbbsNQLkCU5CtWSrVpD77yhtEQVI2N
         dkv/74HAHlrM/KUdRObJM84PV7dP9rZuHPmARL/ez8ZrLu0dHo7T1ubw0D8pnoyxXQ3r
         oJju/0P09gFc2JP4fgK793NUywH7NlQ186Qq+tYvoCWlOCsNMndSuOHzHwFnJKBeqnjg
         5vW67fvHui8fX0Ck+qKXTDuNJJt+NU2S2SOLNPiqLHdEpvHkT3qOeg/niO1b9n4cCJqQ
         DRoy9Rp3XAcx+SOIZt/Wu1hCkvVPISSyW7XNrBJIPbwr/HxiUNpJ3tPmZMqxwDIbUmDn
         imKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440303; x=1799045103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3UYl/te7JcRQMMt1BFednTw/GOVyKgK0nfE1fsN5nWA=;
        b=IDAWiSsHO6fC8Uk4uOv7mTIeRFWn45qqY0rBLu5bJA8eV4tt8VZbCs6DePsN+UyRAf
         DAkW6Ftfhf7noYdG6eqA1ynVhikYQfYTw8VapY21HZPQmG3vY5dqWyhful0K/xsUdBHj
         WOow90owksaKAOW3cT43dYsXl+SyeT/tQClNFd5DSis0VeQ09QP9NiqAgf3m8pYw/gB2
         rtQeSZnlqp/1juAACx9w13FFk+r1uA9vNXGQKtQf8OuMkPB83U1i7xt3aB7fLA6m0j3O
         Ttxk3wDhzKTrvjrPEuaJcik+BzmOE8GPqPjG4GSKmSTckRJ7qLvY1YMx9vv3hjIPhZNQ
         fR+w==
X-Gm-Message-State: AB4q+uF9YV2gmDUE/IH5uJTuUpYpcf3Yd0wUZAuqFwtHPfTLM6eCrJZH
	l0A8GQEyfMk4/QTVBSbRjUtbh2w4t1EP+pezNdT1mSZVYdxzxBdbQjoaFy+G06lqieA=
X-Gm-Gg: AZFdTZedZ5ACWDAF4LZ6ZW210SaaDCBbhnn5RlJzTG1Kr/s2lNEt2Kd6CjfEnDJdcJC
	DIJ9Qstsq5VmZli+pwBGcFrqH592hbz9lwFRlODls6JGjPOiL2xyOHAIVZQpkNEZnYwOa8bJ0N8
	pA7/KVwe6JNlmIAfXHltVoupjhtY9RvVftASSPz+ARAI8ID0NMRSsOYyOVvPzg9cay8HTB9IJO+
	KsNJSxiPHJxnQOjyreMQBWSIuH00HZiSNHHZq+ayxQVAtilveBVkKvQbJ+Mgw94iwEW+nv1C7b/
	jDdopto6VKchd1dktF4o5Ks7OKiSe6Zo7Mc2Cw9qkH5RJS3YRcXCd+2y3M/tyv+fxhCEZTfV0g9
	qo3d5393X52wMGkhHtYtnb05Gxef1+g0qS+E+BUXMfLRsGPfHBZnkMmythTsAfGCZ8aD9O4mFMt
	TZbflDRDrYL5H9ciaT4SRFSV5u3Ld7Gir9nzM8Uc7gNIvJK0V329i6W0RBkty+aw8U2YUh2p5eT
	cAzTXNepI/clRxE4Rr5O3hFgf0gzcXI8QE+WphJTKOcH70X/IEp2AZzQwg2u7Y7C0WZc/Q+AGBn
	gqCTWgydIaXpi/e1sg7MHfM+eKwr3UKKTMFzg0bosf11PnHzkcHVUpc262UxptbPLOzDbwzjHWg
	jnEd2IMRMFefTLjukMh1aVl7+yJdG3GF+0V8Dk4K9LFEdX5ZvV6r79Kwykn//Wn3PrXUA1V5scv
	lc7iQ8YxOrZkfW0HfPK+mLEohtms2l59/Q7togO3XJt6B14IvIqfl1/hRqXx4Y1UeVfq56gz4T/
	JXjq8yuyeXKXnw/k0kxSdsBifwPRDn50a7Qutnc9RIH+nJ50by7xRxksrvZIFsVa33TnPZNIVkl
	7vBVT8GLorihBatRo9oRUNT4WA==
X-Received: by 2002:a05:7300:d507:b0:38a:cb9a:8a8e with SMTP id 5a478bee46e88-38b14813eb2mr25861348eec.2.1798440302681;
        Sun, 27 Dec 2026 22:45:02 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.45.01
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:02 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 13/19] function2: add a ptest
Date: Sun, 27 Dec 2026 22:44:42 -0800
Message-ID: <20261228064448.1120267-14-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135104
Content-Type: text/plain; charset="utf-8"

The recipe inherits ptest and is in the list of ptests, but it had no
run-ptest, so nothing was run. Upstream's googletest suite was already
built by default. Install it and report a result for each test, and only
build it when ptest is enabled.

Fetch the googletest submodule as a separate source with a pinned
revision instead of using gitsm.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-support/function2/files/run-ptest | 21 +++++++++++++++++++
 .../function2/function2_4.2.5.bb              | 17 +++++++++++----
 2 files changed, 34 insertions(+), 4 deletions(-)
 create mode 100755 meta-oe/recipes-support/function2/files/run-ptest

diff --git a/meta-oe/recipes-support/function2/files/run-ptest b/meta-oe/recipes-support/function2/files/run-ptest
new file mode 100755
index 0000000000..e35f4684d9
--- /dev/null
+++ b/meta-oe/recipes-support/function2/files/run-ptest
@@ -0,0 +1,21 @@
+#!/bin/sh
+
+# Convert the googletest output to one "RESULT: name" line per test
+out=$(mktemp)
+./function2_tests > "$out" 2>&1
+status=$?
+cat "$out"
+echo
+sed -n \
+    -e 's/^\[       OK \] \([^ ,]*\).* ([0-9]* ms)$/PASS: \1/p' \
+    -e 's/^\[  FAILED  \] \([^ ,]*\).* ([0-9]* ms)$/FAIL: \1/p' \
+    -e 's/^\[  SKIPPED \] \([^ ,]*\).* ([0-9]* ms)$/SKIP: \1/p' "$out"
+rm -f "$out"
+
+# Also catch a crash, which ends the output without a FAILED line
+if [ $status -eq 0 ]; then
+    echo "PASS: function2_tests"
+else
+    echo "FAIL: function2_tests"
+fi
+exit $status
diff --git a/meta-oe/recipes-support/function2/function2_4.2.5.bb b/meta-oe/recipes-support/function2/function2_4.2.5.bb
index 915eb1ed66..6089a68449 100644
--- a/meta-oe/recipes-support/function2/function2_4.2.5.bb
+++ b/meta-oe/recipes-support/function2/function2_4.2.5.bb
@@ -3,13 +3,18 @@ DESCRIPTION = "Provides improved implementations of std::function."
 HOMEPAGE = "https://naios.github.io/function2"
 LICENSE = "BSL-1.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=e4224ccaecb14d942c71d31bef20d78c"
-SRCREV = "496c20fede5378190fff471fcd7ee3d8705e5096"
+SRCREV_function2 = "496c20fede5378190fff471fcd7ee3d8705e5096"
+SRCREV_googletest = "7d955430d1f5fa3652000e407f2a46a9bfccbca3"
+SRCREV_FORMAT = "function2_googletest"
 
-SRC_URI += "gitsm://github.com/Naios/function2;branch=master;protocol=https"
+SRC_URI = "git://github.com/Naios/function2;branch=master;protocol=https;name=function2;tag=${PV} \
+           git://github.com/google/googletest.git;branch=main;protocol=https;name=googletest;destsuffix=${BB_GIT_DEFAULT_DESTSUFFIX}/test/googletest \
+           file://run-ptest \
+           "
 
+inherit cmake ptest
 
-inherit cmake
-inherit ptest
+EXTRA_OECMAKE += "-DBUILD_TESTING=${@'ON' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED')) else 'OFF'}"
 
 # Installs some data to incorrect top-level /usr directory
 do_install:append() {
@@ -17,3 +22,7 @@ do_install:append() {
 	mv ${D}/${prefix}/Readme.md ${D}/${datadir}/function2/
 	mv ${D}/${prefix}/LICENSE.txt ${D}/${datadir}/function2/
 }
+
+do_install_ptest() {
+	install -m 0755 ${B}/test/function2_tests ${D}${PTEST_PATH}/
+}
