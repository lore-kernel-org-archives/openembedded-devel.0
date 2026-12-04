Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4358.1796376389329225467
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 01:26:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KpRoXfmJ;
 spf=pass (domain: gmail.com, ip: 209.85.216.46, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so519006a91.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 01:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376389; x=1796981189; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V+137S3X7McFCgqrtkgQp+mSYAG1t5Z/OWn3n30drco=;
        b=KpRoXfmJAkkVzIgeiVdC1WqH2kyp0zz9AGaFuUL30AgkkRNGob1vMG4yj4SA+0dtwM
         j/MCsX7FBjwiAh3sn+BTAxwIgDFBX7h8hxLYt2R8zmIO2eivxcUDa5C/TnohDtj2Naqt
         I46i6+/vvzhak17w5ZPyP5nEOBugs7fRBy4O/rTVVML/NP63ylcrAKut2joSPNCNYVo1
         8m1t8UpH7CPwfWrLeCOicQRYBBLFdNisPnUccovOYWia4g6ICuNAOrcw5Edttu+NLsVl
         cZZRmNcCY9gUv+T1yJaiH2Q7QTba3cXR9b+rPwTTF67fynpoiVnEnWqvZUb8bfOWuHpz
         EH7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376389; x=1796981189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V+137S3X7McFCgqrtkgQp+mSYAG1t5Z/OWn3n30drco=;
        b=ghV+D9SH7uRByf9H1fog4L5+km/Xc7iW/6desE4vUBfMSQqdlu8vFRVmWPuderwPc+
         ltKDk7LllVeTS2bu83guyX/cmXvJ6Ky9JFSvIQHBhwC5uqbyPutTEx2QhnKaNUQqgbmv
         ZH/Uep6fAYJb0ZoxEuO4n/vRqvqPUlt2iCKxpfa8gsDqNPcTxSOvT/3CnrlRJDLG17kQ
         SDWxVzYHhWxECTIpMvWj0d+9qiNo1yq0oq9oHeF75mQUyP+xk9PEphk/A54D+cVIcKBs
         F4abiSC3oZAz73r59cLIa10vo6d8q9k4brhvZ2ulTO6GpIYq/MOlZ57ATD7H6NHvfd9j
         zmIQ==
X-Gm-Message-State: APuU4Z+g4UqkXDD0tFY2mer7clapmEaP+9o3vUkml2g1LCBnmELUNXuD
	ymBMs+4KftHrBU+3hubndT/dQSqOqQmOXcb41PL3OJsZp1rj+7gYDBd6PJcPWEVa
X-Gm-Gg: AZFdTZffnrmj8x4Gzvwie/BzRVQp496L/AEAdw1SnoLZkNldR96ZnUjNgxZ490A647C
	pYKp7EFuzvSDm9P0cZzBzBy8hgvIxhIuyjsl/f3iKrrbceOeeC51Sj7rNAQZnL+VtFyH5ueM5/L
	QdIgTaVv/6fO3b57o3L7CJur/KBQpcyT8mheCtG1YMAPcmTBaZgbBdtwnGKjDzVC9QUFPfqn1SB
	WeBYG9V5fLa6tx6T1MH54PQozvnsmZ3Q1lEwV/D/R/Mbq6ToJO3nqhavqo1BXyw5AgR3g2bVDoJ
	reG8rDVkVuSrGXg8hjnKGMdq8n4T9G9FgT97qrIfZRLv8BvsCtMB0WgVQg6huzpQyorZbmibiq8
	JSLro/AMRxNmlffxZSyOl0qo8JFQVacqgojuy4kN7wwMVUaMgUSbbELdur+5eJLpAKkHUUKFVwo
	HKfROZPjyQw+DsA9IN50svSLvzI7k7mNuIMRlwr8gbwCowJo1jFWTgt8XIN5aFItSjaC/r/tC29
	0rQ8h8lYfqKwmhWYgaruiSXT2waSiIKpxJD1eteCo3nG2eoVolJNZWUtSjRIZtDkV5Vk/5wmp+X
	zNT/1X7RGt4pCbHTSZfbHYU/kIK3WmRNmon8FdlNTyw+t6ClKZOLKtHdL7Vl5D2yZVen0XMz70J
	Ue0lBD6eGC8BJcyDHB9gmPw==
X-Received: by 2002:a17:90b:248f:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b5e053b55amr893799a91.3.1796376388572;
        Fri, 04 Dec 2026 01:26:28 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm8472029a91.12.2026.12.04.01.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:26:28 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 5/10] gammu: patch CVE-2026-138161
Date: Fri,  4 Dec 2026 22:26:04 +1300
Message-ID: <20261204092609.2479561-5-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204092609.2479561-1-ankur.tyagi85@gmail.com>
References: <20261204092609.2479561-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 09:26:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134021
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-138161

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../gammu/gammu/CVE-2026-138161.patch         | 109 ++++++++++++++++++
 .../gammu/gammu_1.42.0.bb                     |   1 +
 2 files changed, 110 insertions(+)
 create mode 100644 meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138161.patch

diff --git a/meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138161.patch b/meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138161.patch
new file mode 100644
index 0000000000..0ee4715272
--- /dev/null
+++ b/meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138161.patch
@@ -0,0 +1,109 @@
+From b247f26702dd909dc5e80b8d19f69858a56f636f Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Michal=20=C4=8Ciha=C5=99?= <michal@weblate.org>
+Date: Fri, 6 Nov 2026 09:38:47 +0100
+Subject: [PATCH] Validate text backup MD5 checksum before copying
+
+(cherry picked from commit 91f62b818edaa221276d898e19ad4d092c36cdcb)
+
+CVE: CVE-2026-138161
+Upstream-Status: Backport [https://github.com/gammu/gammu/commit/91f62b818edaa221276d898e19ad4d092c36cdcb]
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ libgammu/service/backup/backtext.c | 10 ++++++-
+ tests/CMakeLists.txt               |  9 ++++++
+ tests/backup-checksum.c            | 44 ++++++++++++++++++++++++++++++
+ 3 files changed, 62 insertions(+), 1 deletion(-)
+ create mode 100644 tests/backup-checksum.c
+
+diff --git a/libgammu/service/backup/backtext.c b/libgammu/service/backup/backtext.c
+index e05735343..017625c47 100644
+--- a/libgammu/service/backup/backtext.c
++++ b/libgammu/service/backup/backtext.c
+@@ -3289,7 +3289,15 @@ GSM_Error LoadBackup(const char *FileName, GSM_Backup *backup)
+ 	sprintf(buffer,"Checksum");
+ 	if (UseUnicode) EncodeUnicode(buffer,"Checksum",8);
+ 	readvalue = ReadCFGText(file_info, buffer, "MD5", UseUnicode);
+-	if (readvalue!=NULL) strcpy(backup->MD5Original,readvalue);
++	if (readvalue != NULL) {
++		/* An MD5 digest is exactly 32 hexadecimal characters. */
++		if (strlen(readvalue) != 32 ||
++		    strspn(readvalue, "0123456789abcdefABCDEF") != 32) {
++			error = ERR_CORRUPTED;
++			goto fail_error;
++		}
++		memcpy(backup->MD5Original, readvalue, 33);
++	}
+ 
+ 	num = 0;
+         for (h = file_info; h != NULL; h = h->Next) {
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index 13ed1b183..c3151b637 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -104,6 +104,15 @@ if (WITH_BACKUP)
+     endforeach(TESTBACKUP $BACKUPS)
+ endif (WITH_BACKUP)
+ 
++if (WITH_BACKUP)
++    add_executable(backup-checksum backup-checksum.c)
++    add_coverage(backup-checksum)
++    target_link_libraries(backup-checksum libGammu ${LIBINTL_LIBRARIES})
++    add_test(backup-checksum
++        "${GAMMU_TEST_PATH}/backup-checksum${CMAKE_EXECUTABLE_SUFFIX}"
++        "${CMAKE_CURRENT_BINARY_DIR}/backup-checksum.backup")
++endif (WITH_BACKUP)
++
+ # Basic check for statemachine functionality
+ add_executable(statemachine-init statemachine-init.c)
+ add_coverage(statemachine-init)
+diff --git a/tests/backup-checksum.c b/tests/backup-checksum.c
+new file mode 100644
+index 000000000..39b470ffd
+--- /dev/null
++++ b/tests/backup-checksum.c
+@@ -0,0 +1,44 @@
++#include <gammu.h>
++#include <stdio.h>
++#include <stdlib.h>
++#include <string.h>
++
++#include "common.h"
++
++static void check_checksum(const char *path, size_t length, int invalid_hex,
++			   GSM_Error expected)
++{
++	GSM_Backup *backup = malloc(sizeof(*backup));
++	FILE *file = fopen(path, "wb");
++	size_t i;
++
++	test_result(backup != NULL);
++	test_result(file != NULL);
++	test_result(fputs("[Backup]\nFormat=1.04\n[Checksum]\nMD5=", file) >= 0);
++	for (i = 0; i < length; i++) {
++		test_result(fputc(invalid_hex && i == length / 2 ? 'G' : 'a', file) != EOF);
++	}
++	test_result(fputc('\n', file) != EOF);
++	test_result(fclose(file) == 0);
++
++	test_result(GSM_ReadBackupFile(path, backup, GSM_Backup_Gammu) == expected);
++	if (expected == ERR_NONE) {
++		test_result(strlen(backup->MD5Original) == 32);
++	}
++	GSM_FreeBackup(backup);
++	free(backup);
++	test_result(remove(path) == 0);
++}
++
++int main(int argc, char **argv)
++{
++	test_result(argc == 2);
++	check_checksum(argv[1], 32, 0, ERR_NONE);
++	check_checksum(argv[1], 31, 0, ERR_CORRUPTED);
++	check_checksum(argv[1], 33, 0, ERR_CORRUPTED);
++	check_checksum(argv[1], 99, 0, ERR_CORRUPTED);
++	check_checksum(argv[1], 100, 0, ERR_CORRUPTED);
++	check_checksum(argv[1], 400, 0, ERR_CORRUPTED);
++	check_checksum(argv[1], 32, 1, ERR_CORRUPTED);
++	return 0;
++}
diff --git a/meta-oe/recipes-connectivity/gammu/gammu_1.42.0.bb b/meta-oe/recipes-connectivity/gammu/gammu_1.42.0.bb
index e8d926b996..98ba6204e7 100644
--- a/meta-oe/recipes-connectivity/gammu/gammu_1.42.0.bb
+++ b/meta-oe/recipes-connectivity/gammu/gammu_1.42.0.bb
@@ -10,6 +10,7 @@ SRC_URI = "https://dl.cihar.com/${BPN}/releases/${BP}.tar.xz \
     file://0001-allow-build-with-cmake-4.patch \
     file://CVE-2026-138160_1.patch \
     file://CVE-2026-138160_2.patch \
+    file://CVE-2026-138161.patch \
 "
 
 SRC_URI[sha256sum] = "d8f152314d7e4d3d643610d742845e0a016ce97c234ad4b1151574e1b09651ee"
