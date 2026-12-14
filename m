Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77491.1797261569796533206
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:19:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=kw6BPIgf;
 spf=pass (domain: konsulko.com, ip: 209.85.221.45, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2338926f8f.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797261568; x=1797866368; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ibT9xA1CYtuaf1fWxbUBRxVaGnL2lHHd6xIPRU3j3nI=;
        b=kw6BPIgfobPVNGk/XCcAsh2sWXKeBXBWLHYPlB8cL+7qtAik0k1EH7vZtaWgHutezB
         /zR2kqXlkb4oxudCOnm4OnOjoaXfd8Zu/p4sHpX0DUTIs6UnEiKgz8g7nZT4MpnYdfxL
         pHSq28ZpeM9AG+9z+soSjUN2vWLCNM+H+fucY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261568; x=1797866368;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ibT9xA1CYtuaf1fWxbUBRxVaGnL2lHHd6xIPRU3j3nI=;
        b=obF2bQR+tdA01Bx7DzjXQMbNMg6JCqm8aHQ/UmlqVDYlnkXDpLUq0e8X/jywAWD1Ey
         cDPZ+arh5x4r3a5G4TtCSdS5fyF/CXiZfEqEBHTow4V7+dprt9cYxlc+zIoFk2yQdJwC
         C8sGqaxSDexixnI1pL9s4kNIsrvG4/JsbAI8DRdi17fTac0AdpeHXdYhyoUoBKwYUaOl
         WTnZ6QzZ01dHG0V7Taf3I/OzgSSjAMDAz6+RVnIqfdieJGhugkNZBLiC03SK+lLfsWE2
         jgCIX/Qhq/WatKH2BzFY8oAlH9a4gvmojMws5yqlkAYlZbAiMNoq7kq/Lp90VwUUPKV+
         a8jQ==
X-Gm-Message-State: APuU4Z/nOaxXu1UL4tABi1H7bMtXZ6WwpHugPMKrFq1QV4B22srS1uo3
	DYulApLkH8Kmkw6u9En2EA8ECOfMz61cJKWTZZ3BJZO0qed+WvlqFddSrRBBAqsba+1AIPaKdIS
	60QDk
X-Gm-Gg: AZFdTZf7yg+sbjRT9IctqD5/b76jKdoUBum1o+5rIVDcq8PzyizDWt00BuiaPP7pJ/0
	qUTNuQCk0V8FkXxLe2f/0oxm5GKeR9Z7+bRa9V7OsGTkp74LW0wr9CfcGRs3ZmIO4vlgLfhMgHa
	MmH4anVq5OyXy1jBjZl9YjuBdXOXevSPrvxwVQthTitOrj/io7ybtW3AiyRFVLyGxVkDrNux9qZ
	k/e8sQ5iYePb03AUjNpvdUihkn5AfMDwWFMmVP9UfJuz3flDkFwPZkvBYr3z2dl9j+NtSgM/ZuX
	fXrUChfZFdg2zF6nwIxPwQegdG8XKecMHkw56+IvthWIPnsiHRvZ4FElSJJDWgP4ujdqS7UNP6l
	ihv1CRXr0Wq4I9AqKNsz7/ZD8WZ2A3sXil6w4RYVLCQh8JKx4Rw4CV6XBHcmMZxwSCTe0AUs4JA
	8VZuITb1tW6el/3y+lz253xvkPYFCCEfwdfBVbW88QOkmmk62g6CJTzpV2gNeGkiE2Y6r8xdf2/
	R97gs5gVMWvLiM2AyvOAzpE13lN1lq5XahkGlvfyi7PfbjK5LSdvLh5zI5Yb6nk2emBv3/MMAuY
	Eo7DQUBk8Hd2GXpcKmHOALUhhjdaDRCRFMUsnntW/SGFCZByYDkAV3i6pMfvMTroKczprhQodHZ
	arKu6hW4GiW99awamAVovFvhw6UVOmNbU+RauIjX/WeKKnXsYEmHSNqKviypKFDR8GkgMk3fiAK
	A=
X-Received: by 2002:a05:600c:3555:b0:4ba:7e6:53d6 with SMTP id 5b1f17b1804b1-4bc368d7d8cmr117051195e9.33.1797261567679;
        Mon, 14 Dec 2026 07:19:27 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm5788065e9.3.2026.12.14.07.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:19:27 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 1/5] xf86-input-void: Upgrade 1.4.2 -> 1.4.3
Date: Mon, 14 Dec 2026 17:19:20 +0200
Message-ID: <20261214151924.3509364-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:19:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134430
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.4.3:

- Remove "All rights reserved" from Oracle copyright notices
- gitlab CI: ensure libtool is installed in build container
- Add X.Org's standard C warning flags to AM_CFLAGS
- configure.ac: updates to quiet obsolete macro warnings
- Improve man page formatting
- Strip trailing whitespace from source files
- README: Add text from man page explaining what this driver does
- gitlab CI: drop the ci-fairy check-mr job
- configure: move include of xorg-server.h outside of config.h
- meson: Add option to build with meson
- Add _X_UNUSED attributes to silence -Wunused-parameter warnings
- xf86-input-void 1.4.3

License-Update: Remove "All rights reserved" from Oracle copyright
notices

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../recipes-graphics/xorg-driver/xf86-input-void_1.4.2.bb  | 7 -------
 .../recipes-graphics/xorg-driver/xf86-input-void_1.4.3.bb  | 7 +++++++
 2 files changed, 7 insertions(+), 7 deletions(-)
 delete mode 100644 meta-oe/recipes-graphics/xorg-driver/xf86-input-void_1.4.2.bb
 create mode 100644 meta-oe/recipes-graphics/xorg-driver/xf86-input-void_1.4.3.bb

diff --git a/meta-oe/recipes-graphics/xorg-driver/xf86-input-void_1.4.2.bb b/meta-oe/recipes-graphics/xorg-driver/xf86-input-void_1.4.2.bb
deleted file mode 100644
index 7a12272491..0000000000
--- a/meta-oe/recipes-graphics/xorg-driver/xf86-input-void_1.4.2.bb
+++ /dev/null
@@ -1,7 +0,0 @@
-require recipes-graphics/xorg-driver/xorg-driver-input.inc
-SUMMARY = "X.Org X server -- void input driver"
-
-LIC_FILES_CHKSUM = "file://COPYING;md5=4be6a915bfbf111cd88706fc6a6f141b"
-
-XORG_DRIVER_COMPRESSOR = ".tar.xz"
-SRC_URI[sha256sum] = "a211d8e21ce0e2ed8af5b8a2e8d4409d70c9c7e5ee528f5e6002ad279bf07885"
diff --git a/meta-oe/recipes-graphics/xorg-driver/xf86-input-void_1.4.3.bb b/meta-oe/recipes-graphics/xorg-driver/xf86-input-void_1.4.3.bb
new file mode 100644
index 0000000000..36a73cc435
--- /dev/null
+++ b/meta-oe/recipes-graphics/xorg-driver/xf86-input-void_1.4.3.bb
@@ -0,0 +1,7 @@
+require recipes-graphics/xorg-driver/xorg-driver-input.inc
+SUMMARY = "X.Org X server -- void input driver"
+
+LIC_FILES_CHKSUM = "file://COPYING;md5=1a2927902e9095c5494500655c3d13da"
+
+XORG_DRIVER_COMPRESSOR = ".tar.xz"
+SRC_URI[sha256sum] = "5ca366c3853e45a19753a0a6c2cc043e7d44771588a992e2d74d0181c7901670"
-- 
2.47.3

