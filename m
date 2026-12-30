Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20410.1798655133181364319
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 10:25:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=EFoJsiIR;
 spf=pass (domain: gmail.com, ip: 209.85.221.48, mailfrom: alex.kiernan@gmail.com)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f1579078b9so3945641f8f.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 10:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655131; x=1799259931; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qriys1WrsLsGOERefC45WYotkX8D1Nekj+8h3lI2xog=;
        b=EFoJsiIRQTPPloUEySqGZ+GfW9teMm4w5wtDE1ME91Z4PmUjTgIS9GRaBJshA0KNK3
         c1VP7GswpZcOetgX9r+6bs8ZJ64Zg7NgzMLzPaKQ5YGA1XK1OL1+2OWvxsxBHa3X+SB+
         TptNpB8apHt5O5gBxLMgweMmPhWoWu8yp4eL/FgUUXaQmPa4i24iwvCO2RWG3s38yHrP
         Z9BShYYZj+YJ22DBXdjuFgp61CrTwO3TOp0+sXQPFRMyOWYX2aKq5I3Yl8g/NzXKCN3v
         xPk7ndJHU54Ep1nhAhe6CTNvwtapZUSnuIFkJLRhfRwNbubE0lOgm9WkMisRAXwKdhPX
         /YpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655131; x=1799259931;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qriys1WrsLsGOERefC45WYotkX8D1Nekj+8h3lI2xog=;
        b=ZPCR0Eld9LP3VDcESLvjRVMhY6sCGG9BWwc4Q8T1zVJmtIboLqNkfOophMMRtNNZjg
         P7Q9nNvHDgG7PdycLORXebUSAGvVmhCE0uqrKIvK+1VaW/g+q50j8L7kvKA3BJ3RJwy1
         wS6mXZJq6tdvHeKjkh2VED5S1EYmuMeW1ZDzrUeQFyPHyncda2iAP15xuNnEFWE/8P93
         q9eehRfKf7TLjY2qRFbEc6XO+L0mpWfYP1bxpdrSVNOJ0XdjAUU7uQQGecTx+MBknkrv
         ZZxvzmQltMMNQDb+MrGzl9sp2AJ0YvR9M/piv6zBzlArMP9iWT1G0WrJV5SWIoT0yoWb
         vOLw==
X-Gm-Message-State: AB4q+uGIQWj1b8lqqzQz7Vy9HgYKUkfU0AWmrcRkWqKgj+wTWIyTA5QH
	hMPd4zicYIp71VtcjIRowaGb9XWI3sajmZrmsWBvWIKKkvvK0l6tPs8pOYWqcw==
X-Gm-Gg: AZFdTZcW3fq1eajOjAmrb9AmWCvHYh6Jq9CycMm8SXurc+GCcSEPP4ncVZyZZGeVIhb
	ijmr4hJHs2fG2TMG2/g+Epln/fZxDkEFV01JOqvw+1DdpSbUMqXgOSPSSwn5kpsthd+xPYYbfQT
	5R64N+on5a+aqJdykdoHiA9auWW36cUAB/9kZ6QjI3wip3YTsDU9AFoNNWtG5Pk7muZEqdmMbLP
	+E/2iZ+4Ji2xX1900ge/z2wwVNxOjKpjce1RPddm3KA+jkyGaF0b9P1Fjrxh4srk3VAuutrGcHN
	jJrXl7GDIm6qzUJcTTSNyuhJAoOCt/i0Q2DwIEL6w4feknOiahEGmojpMIEALvGNp5nUFO8yzTP
	wUdWyJpeOnd47GG5cK6Ck7mo7KwGU1ZEx52TZLytsV65BePAQDMu8yOfXUXD0qsSk9LLr8/CxWj
	Izbe+vDQB0YFt3CXMsgWfieicysCM7q5N67nTr6c6dAkWPm2c7f4rEaaLbYyhC/o+yG2Cmh361X
	Q1YxB/o+tOp8vGa/zo//G0Jqz/UyBm7CerOlbS4YSBnd/MaoVIF2K1l3u9idt/yTfSMCuISuZ3a
	HHbn8pyv4AvNLQjwfcM/2QbXQAr2mBPh6D4mW6AFPQujhcQF1wb+pWBRIdp9H5mvzIOoTMn26tK
	uviq+wMG0nGv44/u/SueuOOSiOZfmqkA1NQ==
X-Received: by 2002:a05:6000:2c11:b0:4f1:4b35:5406 with SMTP id ffacd0b85a97d-4f14b355502mr38070239f8f.32.1798655131328;
        Wed, 30 Dec 2026 10:25:31 -0800 (PST)
Return-Path: <alex.kiernan@gmail.com>
Received: from localhost.localdomain (cust18-dsl93-89-130.idnet.net. [93.89.130.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm55581092f8f.13.2026.12.30.10.25.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:25:30 -0800 (PST)
From: Alex Kiernan <alex.kiernan@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Alex Kiernan <alex.kiernan@gmail.com>
Subject: [meta-filesystems][PATCH] mount-archive: rename from fuse-archive, upgrade 1.24 -> 1.26
Date: Wed, 30 Dec 2026 18:25:15 +0000
Message-ID: <20261230182515.663640-2-alex.kiernan@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 18:25:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135172
Content-Type: text/plain; charset="utf-8"

Google has archived fuse-archive. Its maintainer continues it as
mount-archive, with the same history; the program is still called
fuse-archive.

Drop the libarchive RPM patch, 1.26 has the same fix.

Changelog:
https://github.com/fdegros/mount-archive/releases/tag/v1.26

AI-Generated: Claude Code (Claude Opus 5.6)
Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
---
 ...ibarchive-builds-where-RPM-is-a-form.patch | 49 -------------------
 .../fuse-archive/fuse-archive_1.24.bb         | 20 --------
 .../mount-archive/mount-archive_1.26.bb       | 24 +++++++++
 3 files changed, 24 insertions(+), 69 deletions(-)
 delete mode 100644 meta-filesystems/recipes-filesystems/fuse-archive/fuse-archive/0001-reader-Support-libarchive-builds-where-RPM-is-a-form.patch
 delete mode 100644 meta-filesystems/recipes-filesystems/fuse-archive/fuse-archive_1.24.bb
 create mode 100644 meta-filesystems/recipes-filesystems/mount-archive/mount-archive_1.26.bb

diff --git a/meta-filesystems/recipes-filesystems/fuse-archive/fuse-archive/0001-reader-Support-libarchive-builds-where-RPM-is-a-form.patch b/meta-filesystems/recipes-filesystems/fuse-archive/fuse-archive/0001-reader-Support-libarchive-builds-where-RPM-is-a-form.patch
deleted file mode 100644
index ae6d68150976..000000000000
--- a/meta-filesystems/recipes-filesystems/fuse-archive/fuse-archive/0001-reader-Support-libarchive-builds-where-RPM-is-a-form.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-From 2d7f7e39af9d68360997434c7680a644d7127987 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Tue, 28 Jul 2026 18:00:36 -0700
-Subject: [PATCH] reader: Support libarchive builds where RPM is a format
-
-libarchive is moving the RPM reader from a filter to a proper format
-(libarchive PR #2846), which drops archive_read_support_filter_rpm()
-from the public API in favour of archive_read_support_format_rpm().
-Distributions carrying that change (e.g. OpenEmbedded, which needs it
-for RPM 6 support) fail to build fuse-archive with:
-
-  lib/reader.cc:509:9: error: use of undeclared identifier
-      'archive_read_support_filter_rpm'
-
-Pick the available API at compile time. ARCHIVE_FORMAT_RPM is defined by
-archive.h only in versions that provide the new format entry point, so it
-is a reliable feature test.
-
-The new format appends the payload decompression filter itself based on
-the RPM PAYLOADCOMPRESSOR tag, so the remaining registrations are kept
-unchanged and stay harmless.
-
-Reported upstream - https://github.com/google/fuse-archive/issues/63
-
-Upstream-Status: Pending
-
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- lib/reader.cc | 6 ++++++
- 1 file changed, 6 insertions(+)
-
-diff --git a/lib/reader.cc b/lib/reader.cc
-index f336fa0..5bc3708 100644
---- a/lib/reader.cc
-+++ b/lib/reader.cc
-@@ -506,7 +506,13 @@ void Reader::SetRarFormat() {
-
- void Reader::SetRpmFormat() {
-   Archive* const a = archive.get();
-+#ifdef ARCHIVE_FORMAT_RPM
-+  // Newer libarchive handles RPM as a format rather than as a filter, and
-+  // appends the payload decompression filter itself.
-+  Check(archive_read_support_format_rpm(a));
-+#else
-   Check(archive_read_support_filter_rpm(a));
-+#endif
-   Check(archive_read_support_filter_gzip(a));
-   Check(archive_read_support_filter_lzip(a));
-   Check(archive_read_support_filter_lzma(a));
diff --git a/meta-filesystems/recipes-filesystems/fuse-archive/fuse-archive_1.24.bb b/meta-filesystems/recipes-filesystems/fuse-archive/fuse-archive_1.24.bb
deleted file mode 100644
index 884d59e9a7b6..000000000000
--- a/meta-filesystems/recipes-filesystems/fuse-archive/fuse-archive_1.24.bb
+++ /dev/null
@@ -1,20 +0,0 @@
-SUMMARY = "FUSE filesystem that serves archives (zip, tar, 7z, iso, ...) read-only"
-DESCRIPTION = "Mounts an archive file (e.g. foo.zip, foo.tar, foo.7z) as a \
-read-only FUSE file system, without extracting it to disk first."
-HOMEPAGE = "https://github.com/google/fuse-archive"
-SECTION = "base"
-LICENSE = "Apache-2.0"
-LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
-
-SRC_URI = "git://github.com/google/fuse-archive.git;branch=main;protocol=https;tag=v${PV} \
-           file://0001-reader-Support-libarchive-builds-where-RPM-is-a-form.patch \
-           "
-SRCREV = "3e1298e581c169313db994a1a237afafa908d39f"
-
-DEPENDS = "boost fuse3 libarchive"
-
-inherit pkgconfig
-
-do_install() {
-	oe_runmake install 'DESTDIR=${D}'
-}
diff --git a/meta-filesystems/recipes-filesystems/mount-archive/mount-archive_1.26.bb b/meta-filesystems/recipes-filesystems/mount-archive/mount-archive_1.26.bb
new file mode 100644
index 000000000000..856dfc603eab
--- /dev/null
+++ b/meta-filesystems/recipes-filesystems/mount-archive/mount-archive_1.26.bb
@@ -0,0 +1,24 @@
+SUMMARY = "FUSE filesystem that serves archives (zip, tar, 7z, iso, ...) read-only"
+DESCRIPTION = "Mounts an archive file (e.g. foo.zip, foo.tar, foo.7z) as a \
+read-only FUSE file system, without extracting it to disk first. The program \
+is still called fuse-archive."
+HOMEPAGE = "https://github.com/fdegros/mount-archive"
+SECTION = "base"
+LICENSE = "Apache-2.0"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
+
+SRC_URI = "git://github.com/fdegros/mount-archive.git;branch=main;protocol=https;tag=v${PV}"
+SRCREV = "535d99bebf3b53e7f8f97111f90bf4373c3d15b3"
+
+DEPENDS = "boost fuse3 libarchive"
+
+inherit pkgconfig
+
+do_install() {
+	oe_runmake install 'DESTDIR=${D}' 'PREFIX=${prefix}'
+}
+
+# The project's name until 1.24
+RPROVIDES:${PN} = "fuse-archive"
+RCONFLICTS:${PN} = "fuse-archive"
+RREPLACES:${PN} = "fuse-archive"
