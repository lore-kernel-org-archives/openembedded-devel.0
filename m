Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25852.1798440315413378709
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MUQnvuFu;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so8907178eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440315; x=1799045115; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v1AjyNpnje01Um2pKW4h4zAbk5KCPBCTcG0eO0nttZU=;
        b=MUQnvuFuM4TZQJEhOid7XeWNaPJADiWKWsOHRTc+/KaS5m7W7qrL9skhaSGBpy8RBi
         9oVFolhEKR05pNFehwXflqhW0lofw8kyNqaIOMb8Sot5YN0bNjlTAXtCC4bvycSX2Kgr
         voz57IE+ZyC4nzOrm3+4ykBGYvbEGjoNQxjxid6MOz3AtyUJDZ3Bh43N+RRy3LALA/s+
         8tZTLdp7Pgjzh27FbLbs/W608t9H+/lHtm9DUdD0P/7BYY479RhN73cYiw9KHHulNZYq
         VOTZ42ocwZlAftimGRE4meyj5pf1XIvNeQlfJkOV81qTA3CrLEb6TEBYuJg71Gn+VjXP
         QfDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440315; x=1799045115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=v1AjyNpnje01Um2pKW4h4zAbk5KCPBCTcG0eO0nttZU=;
        b=Gc1iURySqtAoyBFjYLiZejaP82/+zThmXF3ZI7zrlxmqvdZBUfVPHK+38nS83KwKu6
         EuWSfN7o6fRIX08qcoBwhZsVvR678sIN9zecnSTu1k7Nrg1KWeN7LjrJi2gcYDsoNzTl
         kSsbfkhb++4DiFNqC4hiLo2QNdbLTuw2/Ey2rSZCZZz85tDLDSR1fCnZGbc6TxL+BzFK
         aAFGISWQ4XGB2tctJMWlDaGWAjybF1pn5H8rJssHT1MO8ytzKhDfsYTH9SbaCERzZZ57
         xU6SrQ+AOJtHv4Yftu4uNFLUYnVDasaUkZmqmWIC36U3Jbj3bQGvQqnXkuePw4yrz1n/
         z+ug==
X-Gm-Message-State: AB4q+uEle86Og65QzGICaR96Rm/ERk2VJuw1kliLNVQdchUtWr5OEzld
	T9DMLJP1dm+/CE9lHCUi0AgxNxk9cA1NhxOG5hD/ely5HKYdPqLyyoOwtmdQv3paGik=
X-Gm-Gg: AZFdTZdsHPlS0Ih9B2eNdkJX14n8GQ229Zpjj7sTACyPe4Lus7mkr8hfdRK1daouEYn
	QsuMX9Wyatzpq+MoQyR85EB6X3OTfYIbEAKSG3tN1PW7HbEaiYHf2pJbZ/vg3tp/880+0N8FOMP
	bNysRML4viCURi6cIJTxbSfDgaW6/RTWtGYE1t4D+Ot+2/yWFkx32lRkx2jLWUu1QT8OFE4qpy6
	juJa1lYpYUEECDeAR8xL5Yi/egYj2rHmfW0QQDibsLYiB+vMe9VPTQ53UNu1fKZtFj2nWAVKfgr
	TMXJTiaL9QlmGX4GVagMPMtE++CeqSlw1RNozZcfdYgkxTXSXRoKUvcOenztkAApi/oYhlzAp0S
	sSFHCHMINXVgJIHafgI+ks8NGOyjGkStmc6Jg9OR6HvfdHgj6j4c4zLrW+jjhEClfkt9KllVHCR
	wq9Ol+SJQPlsdmh6lYKUEQr7Ssa6Z7Zxn8tLYrDqZSRO+p9i5WuoEY/Pf3cwXlbTSql2okCr/bY
	Y+Kr36nLOsjdd/dMsHJvJ1tNT4l/tqOlh0wJICc/7PGLvWnIX8FEUPUo4bWSMa5lyMZe7PCb0b5
	31YYzQmlP2i13Ubdn5/1Mfg1lDT5ESQFOcjQDKLinS3I35/M/tAR+uiN8fsrA2NGH2Gm3ev4R3p
	W8sfUmle3h8qP2oavUo+Y7CuwpN6BsPC5x21f9RSI8seHrVAqPvsvaQK2sjoTlnJ+gGuSWNCKHt
	ORu0aD7gXzdjWSpseEPEywLF0e4a4Yts43X+g/unMNU2z2s1QsidSvhkRVZDvLXCFuxX//RM7ML
	dfpV6JAevBbt2e7jWvA++JLBfaDidihu8UiQdvLzgpvf7Ooe1lIaN0IERmTMCILw4P1hnas5b2L
	yvQWkA1PuFrnWOJk6dyzWvqqKw==
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr29754776eec.16.1798440314723;
        Sun, 27 Dec 2026 22:45:14 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm27869186eec.26.2026.12.27.22.45.13
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:14 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 2/6] python3-contourpy: add recipe
Date: Sun, 27 Dec 2026 22:45:07 -0800
Message-ID: <20261228064511.1121146-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064511.1121146-1-khem.raj@oss.qualcomm.com>
References: <20261228064511.1121146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135114
Content-Type: text/plain; charset="utf-8"

ContourPy calculates contours of 2D quadrilateral grids. Matplotlib needs
it for its contour plots.

The ptest takes several minutes, so it goes to the list of slow ptests.
Two tests need the wurlitzer module, for which there is no recipe, and
are deselected.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ptest-packagelists-meta-python.inc        |  1 +
 .../packagegroups/packagegroup-meta-python.bb |  1 +
 .../python/python3-contourpy/run-ptest        |  4 +++
 .../python/python3-contourpy_1.4.0.bb         | 33 +++++++++++++++++++
 4 files changed, 39 insertions(+)
 create mode 100755 meta-python/recipes-devtools/python/python3-contourpy/run-ptest
 create mode 100644 meta-python/recipes-devtools/python/python3-contourpy_1.4.0.bb

diff --git a/meta-python/conf/include/ptest-packagelists-meta-python.inc b/meta-python/conf/include/ptest-packagelists-meta-python.inc
index 5fd5362fca..c7a210ba49 100644
--- a/meta-python/conf/include/ptest-packagelists-meta-python.inc
+++ b/meta-python/conf/include/ptest-packagelists-meta-python.inc
@@ -164,6 +164,7 @@ PTESTS_SLOW_META_PYTHON = "\
     python3-arrow \
     python3-asyncpg \
     python3-bumble \
+    python3-contourpy \
     python3-discovery \
     python3-django \
     python3-ecdsa \
diff --git a/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb b/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb
index 65e07c19aa..9deba6c48a 100644
--- a/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb
+++ b/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb
@@ -79,6 +79,7 @@ RDEPENDS:packagegroup-meta-python3 = "\
     python3-configshell-fb \
     python3-constantly \
     python3-contextlib2 \
+    python3-contourpy \
     python3-coverage \
     python3-cppy \
     python3-cramjam \
diff --git a/meta-python/recipes-devtools/python/python3-contourpy/run-ptest b/meta-python/recipes-devtools/python/python3-contourpy/run-ptest
new file mode 100755
index 0000000000..677d56af64
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-contourpy/run-ptest
@@ -0,0 +1,4 @@
+#!/bin/sh
+
+# test_write_cache needs the wurlitzer module, for which there is no recipe
+pytest --automake --deselect tests/test_internal.py::test_write_cache
diff --git a/meta-python/recipes-devtools/python/python3-contourpy_1.4.0.bb b/meta-python/recipes-devtools/python/python3-contourpy_1.4.0.bb
new file mode 100644
index 0000000000..fde4f6cacf
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-contourpy_1.4.0.bb
@@ -0,0 +1,33 @@
+SUMMARY = "Python library for calculating contours of 2D quadrilateral grids"
+DESCRIPTION = "ContourPy calculates the contour lines and filled contours of \
+2D quadrilateral grids. It is written in C++ and wrapped using pybind11, and \
+is the contouring library used by Matplotlib."
+HOMEPAGE = "https://github.com/contourpy/contourpy"
+SECTION = "devel/python"
+LICENSE = "BSD-3-Clause"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=0ecd4c4fa2e4bef30376208d357f2cf9"
+
+SRC_URI += "file://run-ptest"
+SRC_URI[sha256sum] = "20156f5a1ac4f8ce02656e39a61e82164a3d359796dc8026f75b062783d500e1"
+
+inherit pkgconfig pypi python_mesonpy ptest-python-pytest
+
+DEPENDS += "python3-pybind11 python3-pybind11-native"
+
+EXTRA_OEMESON += "-Dwerror=false"
+
+do_configure:append() {
+    # Do not record the paths of the build machine in the package
+    sed -i -E 's#@(python_path|build_dir|source_dir|build_options|compile_command)@#unknown#' \
+        ${S}/lib/contourpy/util/_build_config.py.in
+}
+
+RDEPENDS:${PN} += "python3-numpy"
+
+RDEPENDS:${PN}-ptest += "\
+    python3-matplotlib \
+    python3-packaging \
+    python3-pillow \
+"
+
+BBCLASSEXTEND = "native nativesdk"
