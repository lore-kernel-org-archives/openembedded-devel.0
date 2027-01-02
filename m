Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12286.1798908065780710734
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:41:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=l3U+JAUy;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf1681so12631044c88.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908065; x=1799512865; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yXyf7tUEIRGeOTyEeU0v4HCx+U/iPBd4iWwz77VFsAQ=;
        b=l3U+JAUyd3EImTXQvdS9remO2CXfJDer1en+GpHVrvBmR2Kg9YWz3wjSBgCoWtKBUj
         X9kWP9ROtKXFwnTQnXJg5sAPw/mU+zNfx0b2+NiA9pnLasggKygDpYYUN0bq3B4baU61
         bv+pesldGGUOYksnfZXT8TVYkRakTKdjYs+eHDgk0adEoBE7C0N5VZvr60AK4BWkfJ51
         qGWjQKBKPmna+JC6fdN6JPmlhKdUzukVdWGmtcPYtl4jqHJIxJu516IB4wdFTfh3aTIP
         oqE9RLGP5je25mo0LjlHImk4cOy14NFKfL0aXqEuLOA4mIzXY+acZ5QA8yleGbJcllEO
         P3Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908065; x=1799512865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yXyf7tUEIRGeOTyEeU0v4HCx+U/iPBd4iWwz77VFsAQ=;
        b=XrqtTyDVvKohe4fNZcYh1r31XVMY2KygPS13em3vGcn9E8Y6xXnwz7qpqNcxzbuaNl
         8F/Ecr2K75W27WTd6yw+Hb22DMkL28VCoyT3+K4ugADV9vg3WzEFH2wh5E2G7Nk7e6K4
         BppLZXXMaeCpyj/uNQi3HAzVcD15RQwLCc+z5OWiltpa7AWvmgCq5bLfhjmenodFE6m2
         NSsabZJWGptgjOqY8esoljAF5pRDCBQjZfHvL7vjjksGlcYNDX9ZrJleJg2LLVupGS23
         iPus96UmC34ieG9k4NNjZ2VgyDXPaF9O3bUipaP9Dn5VoklavQ9fE8pEqEH9W3WnNnHS
         h9VQ==
X-Gm-Message-State: AB4q+uEe/gA/Y2eyolZr0mlKNg1lRbuAUssn4csgpirBBMHQE4Tk6UkJ
	LRb+aG8n1t2GQnimMnrGiuTtbnwDfMWu8JwoDSEBJ8yC/BXv/Kh28+zOOnO9+DMgSsA=
X-Gm-Gg: AZFdTZfmqUdxJ62pZFt79Plr4XpVTLeFsTMzruuRPR6YqSf+UHcfuVEZHIDSixEq3Cc
	knpJpLLSoWZh92yxeEZo2m0WvtxHpuULWzAKE99sJ/t8ywtJI7HUSCxC6w4jrU+GInwTW7NNI2v
	4VisSpFvtlEdBieaHr0pbYvvYFtLjsFnVtydMNSCjGgAyDoGb1eAkp0ukarKNUsYR/tf4qpLQA+
	96le+/TJK0/bf9h9oelY4iwINhTCZAPQ5vmZWJfYVoYaC6L9IDS8XY0zzf5chN1FTrwqtcJxamV
	c1EBBqmdGS2gZJnaopUK5pwLngwihrxm8PxHKm9FMT5ritWgNOatxyvkE6bjHSWYgEGgWZFh4Xy
	nByWQTiRa1Alw/iZqSBhc534QP/aWrtO20cg/Wf+gB2JPTXAKNSnZogGBGbBpWKAzjBnqfulw+2
	Sbm89Zh/2xSfcsGGDgXKR+m2MzuMFv/Xd8iQH1luC8qikqOWrg5KzkkdP1FpGcFcA+83WPXBt3s
	UxDM2d7soyuQ1IUx7ly3TdcPZdAMxm+vMNiQsVKLQShussLaw9XTxVdCQ9LznFceECcEjL/x/qO
	t1AIVY8Tx/x9eP6iRjsuAmbRdaK/0+JcQrijuMyGCos2pzdXn627OdBNaJXEY0NVQKCM0B3DUst
	ZQ7kIWmL8hHU0MDW+0WnbLe/Juo3L05bL82bKzmEaM11/fwtsndLw3zYSIMGCZFEDaEx+6OsIXv
	MHYie9yc3bDeCPPYWwXSqGzvvNcmMzEd4TnBi5zB1ebMJHgG8rH/BsRbXfbkMpf51fZqr9XnUmz
	kpSpDcqiYFPpzGNndyVEwH4Zhm7UKZ5AeLFYXKKhHmP/C5BQoTjFoXKT5xuEWtI4vKjNII5e/JH
	G8pt+HtP90JQe/nKxSOHXK8Hiw==
X-Received: by 2002:a05:7022:b183:20b0:1c5:b555:1310 with SMTP id a92af1059eb24-1c9b837630dmr31681544c88.6.1798908065073;
        Sat, 02 Jan 2027 08:41:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm131995207c88.0.2027.01.02.08.41.04
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:41:04 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 5/5] python3-send2trash: Upgrade 2.2.0 -> 2.3.0
Date: Sat,  2 Jan 2027 08:40:58 -0800
Message-ID: <20270102164058.3684578-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102164058.3684578-1-khem.raj@oss.qualcomm.com>
References: <20270102164058.3684578-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135275
Content-Type: text/plain; charset="utf-8"

Changes for Linux:
- Check the permissions and the device of the parent directory instead of
  the file, so that files on overlayfs can be trashed.
- Trash broken symlinks, and fix the restore path of files below a
  symlinked directory.
- Ignore an empty or relative XDG_DATA_HOME.
- Remove the .trashinfo file when the move to the trash failed.
- GIO: TrashPermissionError has the path that failed.

For the ptest, link the installed package next to the tests: the new GIO
tests load a backend by its path in the source tree. The macOS backend
tests need the same, so they are no longer removed. Add python3-ctypes,
which the macOS and Windows test modules import.

License-Update: copyright line of the contributors added
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../send2trash/python3-send2trash_2.2.0.bb    | 19 ------------------
 .../send2trash/python3-send2trash_2.3.0.bb    | 20 +++++++++++++++++++
 2 files changed, 20 insertions(+), 19 deletions(-)
 delete mode 100644 meta-python/recipes-extended/send2trash/python3-send2trash_2.2.0.bb
 create mode 100644 meta-python/recipes-extended/send2trash/python3-send2trash_2.3.0.bb

diff --git a/meta-python/recipes-extended/send2trash/python3-send2trash_2.2.0.bb b/meta-python/recipes-extended/send2trash/python3-send2trash_2.2.0.bb
deleted file mode 100644
index 77ae719965..0000000000
--- a/meta-python/recipes-extended/send2trash/python3-send2trash_2.2.0.bb
+++ /dev/null
@@ -1,19 +0,0 @@
-SUMMARY = "Send file to trash natively under Mac OS X, Windows and Linux"
-LICENSE = "BSD-3-Clause"
-LIC_FILES_CHKSUM = "file://LICENSE;md5=05faa35ba1ca10b723f19d286c9d5237"
-
-inherit pypi python_setuptools_build_meta ptest-python-pytest
-
-SRC_URI += "file://run-ptest"
-SRC_URI[sha256sum] = "e0ac412073f7984288908d9d8b8d13c82be69a615bb513d948fa2f053447970a"
-
-# the macOS backend selection tests run send2trash/mac/__init__.py from the
-# source tree, which isn't installed
-do_install_ptest:append() {
-    rm -f ${D}${PTEST_PATH}/tests/test_plat_mac.py
-}
-
-RDEPENDS:${PN} += "\
-    python3-io \
-    python3-datetime \
-"
diff --git a/meta-python/recipes-extended/send2trash/python3-send2trash_2.3.0.bb b/meta-python/recipes-extended/send2trash/python3-send2trash_2.3.0.bb
new file mode 100644
index 0000000000..c92b7a4add
--- /dev/null
+++ b/meta-python/recipes-extended/send2trash/python3-send2trash_2.3.0.bb
@@ -0,0 +1,20 @@
+SUMMARY = "Send file to trash natively under Mac OS X, Windows and Linux"
+LICENSE = "BSD-3-Clause"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=11da1005a52f79c8bf7ab895f305684f"
+
+inherit pypi python_setuptools_build_meta ptest-python-pytest
+
+SRC_URI += "file://run-ptest"
+SRC_URI[sha256sum] = "2d18baa44d811e64800b0009de679c091e2bf376e1732ed55350b8dcbdfe84a1"
+
+# some tests load backends from ../send2trash
+do_install_ptest:append() {
+    ln -s ${PYTHON_SITEPACKAGES_DIR}/send2trash ${D}${PTEST_PATH}/send2trash
+}
+
+RDEPENDS:${PN} += "\
+    python3-io \
+    python3-datetime \
+"
+
+RDEPENDS:${PN}-ptest += "python3-ctypes"
