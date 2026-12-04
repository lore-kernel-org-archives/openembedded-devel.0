Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4359.1796376393923603778
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 01:26:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WPPsWr/J;
 spf=pass (domain: gmail.com, ip: 209.85.215.169, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdece95eca4so384400a12.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 01:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376393; x=1796981193; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9LUIwf/rXMNYYVOCebzWeg2hJiLb924ljfUUImRfXkw=;
        b=WPPsWr/JrrIZ8sW6NxikzWwRZX1z9UrylDXsOxsdjcbf+KzKTt1Tj8B1tnxq82kABU
         YBQT791G4oVqzAdpksTYWu2oeC4I7NHC4Uq7xR0y6Nb7+1tp2/rIl7qflf+McIWKG4Z+
         N8PsM/upzna341BmoDUngCA7I3U/Rh5HXwcYfY5STB7PBQbJUyiIArmrMmJzC96x+NgH
         r/HLNcLHaTp+sSe5KDBZ5NSup+IjL/M7xrZB3X47gqAa/ebtLAmhI2uNyls5e6/Vnads
         B/mGa5RTLDUC4hGmk65XMBH68fFpKZxET/udZbgL/hXV3/pDc7cPjMr37UTub/4scaZF
         ztTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376393; x=1796981193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9LUIwf/rXMNYYVOCebzWeg2hJiLb924ljfUUImRfXkw=;
        b=pDAZJY7xnQZMEj83rwI/Lqbpq53qAyQYKL1GjVP2p3XLsLYvsq3o/C9ql2uPmPw8dc
         WiVQLoknVI6aYZSUhDlqj6V0ICCG1twDQBNxoBCoYakRi7D5ZryCIFRNWHtYm4tXN+R8
         5ixXeN+wqlnPLiEBoYTVWeOofY43ZNvmzJM01vAoclh8Ee/BUI5DWVX2IHZ5hoZite8Q
         BfRNWPTCFc/H7pD/B6jvknQrdhcFMKF4NCpkRo7AbCy6OoqMvKTqRJGZSjBJAF6Zva8G
         PSLrwKRuksFxtaBBn8231hy6ElxW4Gy50GHpN7n597aNe0HfGEIiH0WVzXIe2nBMIuIq
         PTlA==
X-Gm-Message-State: APuU4Z8xhkV9NlsHM4DrVAl7VyUxsXGsu1NLaYpYHH7lMU3EPc0ZabrE
	54QEeKg2jq0oBBM4BCUZwEWqzDWv0TvRW+wKzMEt+9rvrvWiMbN6ACN04H/PWA==
X-Gm-Gg: AZFdTZeQ8My93hdIOMPZXREieOu2N9R+Y39pSMKA5GhqIKEnRuedATwGDuDObhdeLWW
	+GT22978QNxH8lSLVI7GjyH0zFJBQltXH0iDDz0rFPPXuNezif9mVpQKdE8fxxTkf31BRntzSz6
	O4WBMNRKRKlCd0Hg7gZc14NTF4GppoODWL+eIdgVg9SsyfxwBbTlIzpmJ+rFdxQoQWgES1tCL0Q
	T7zgZsavPU/qKw7YemHQGdexA48BVW5DLLubMvUX0EoYKjGYPrUtVsFdj+4Ttc+4QKAmaoDSPyV
	CGBe4ow+wLSsNDGaNmR9RLyDryv70sUuBgaZ22MpcLN7q2tixpop7x5nrfYoBRj0oEdJBtf/G2F
	abMR6212kDPUFGeeoOaRUWFEyMO5lb1mNpltJeZZbV7Ve06xWT839bo1szfVSnitkyWLEzlLr+L
	5JuT951DNboUIWu84OYLO3BcXnwbxqIEonLx2yULY1Te3GtMHPE2GZAM6E2twlxO7ZF1PGNC43i
	37FAycacLrRjfJiaGOwb8lSJctvhPP5flJpCBR6m7jfU8myPgO2AR79sGdPKLMKxTDDX969wWiD
	JtDE43XNuInXr11Aw2M9xTFe8tJQ++pGMwODEqqYqMdRDQeTIXyQlK8qDIe7tVuZGqjcrpE0zU5
	t7XioSyyjA/WuZWC3zb2TuA==
X-Received: by 2002:a17:90b:4b02:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b5e0600d8fmr1025094a91.17.1796376393221;
        Fri, 04 Dec 2026 01:26:33 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm8472029a91.12.2026.12.04.01.26.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:26:32 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 7/10] gammu: patch CVE-2026-138164
Date: Fri,  4 Dec 2026 22:26:06 +1300
Message-ID: <20261204092609.2479561-7-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204092609.2479561-1-ankur.tyagi85@gmail.com>
References: <20261204092609.2479561-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 09:26:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134023
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-138164

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../gammu/gammu/CVE-2026-138164.patch         | 145 ++++++++++++++++++
 .../gammu/gammu_1.42.0.bb                     |   1 +
 2 files changed, 146 insertions(+)
 create mode 100644 meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138164.patch

diff --git a/meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138164.patch b/meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138164.patch
new file mode 100644
index 0000000000..851ff45cf7
--- /dev/null
+++ b/meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138164.patch
@@ -0,0 +1,145 @@
+From 8a3ace26c32e1646456788dc471f4581c7ba0db3 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Michal=20=C4=8Ciha=C5=99?= <michal@weblate.org>
+Date: Fri, 6 Nov 2026 10:00:38 +0100
+Subject: [PATCH] Size backup text hex buffer for encoded content
+
+(cherry picked from commit 6ea5148f35995aa8ca02b0c5e4654a125405e799)
+
+CVE: CVE-2026-138164
+Upstream-Status: Backport [https://github.com/gammu/gammu/commit/6ea5148f35995aa8ca02b0c5e4654a125405e799]
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ libgammu/service/backup/backtext.c | 11 ++++-
+ tests/CMakeLists.txt               | 10 ++++-
+ tests/backup-text-hex.c            | 64 ++++++++++++++++++++++++++++++
+ 3 files changed, 81 insertions(+), 4 deletions(-)
+ create mode 100644 tests/backup-text-hex.c
+
+diff --git a/libgammu/service/backup/backtext.c b/libgammu/service/backup/backtext.c
+index c443a620f..6b9c902dd 100644
+--- a/libgammu/service/backup/backtext.c
++++ b/libgammu/service/backup/backtext.c
+@@ -164,6 +164,8 @@ static GSM_Error SaveBackupText(FILE *file, const char *myname, const char *myva
+ {
+ 	char buffer[10000]={0};
+ 	unsigned char buffer2[10000]={0};
++	char *hexbuffer;
++	size_t text_length;
+ 
+ 	if (myname[0] == 0x00) {
+ 		if (UseUnicode) {
+@@ -186,8 +188,13 @@ static GSM_Error SaveBackupText(FILE *file, const char *myname, const char *myva
+ 		} else {
+ 			EncodeSpecialChars(buffer, DecodeUnicodeString(myvalue));
+ 			fprintf(file, "%s = \"%s\"%c%c", myname, buffer, 13, 10);
+-			EncodeHexBin(buffer, myvalue, UnicodeLength(myvalue) * 2);
+-			fprintf(file, "%sUnicode = %s%c%c", myname, buffer, 13, 10);
++			text_length = UnicodeLength(myvalue);
++			if (text_length > ((size_t)-1 - 1) / 4) return ERR_MOREMEMORY;
++			hexbuffer = malloc(text_length * 4 + 1);
++			if (hexbuffer == NULL) return ERR_MOREMEMORY;
++			EncodeHexBin(hexbuffer, myvalue, text_length * 2);
++			fprintf(file, "%sUnicode = %s%c%c", myname, hexbuffer, 13, 10);
++			free(hexbuffer);
+ 		}
+ 	}
+ 	return ERR_NONE;
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index c3151b637..143170c07 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -102,15 +102,21 @@ if (WITH_BACKUP)
+             "${GAMMU_TEST_PATH}/read-backup${CMAKE_EXECUTABLE_SUFFIX}"
+             "${Gammu_SOURCE_DIR}/tests/backups/${TESTBACKUP}")
+     endforeach(TESTBACKUP $BACKUPS)
+-endif (WITH_BACKUP)
+ 
+-if (WITH_BACKUP)
+     add_executable(backup-checksum backup-checksum.c)
+     add_coverage(backup-checksum)
+     target_link_libraries(backup-checksum libGammu ${LIBINTL_LIBRARIES})
+     add_test(backup-checksum
+         "${GAMMU_TEST_PATH}/backup-checksum${CMAKE_EXECUTABLE_SUFFIX}"
+         "${CMAKE_CURRENT_BINARY_DIR}/backup-checksum.backup")
++
++    add_executable(backup-text-hex backup-text-hex.c)
++    add_coverage(backup-text-hex)
++    target_link_libraries(backup-text-hex libGammu ${LIBINTL_LIBRARIES})
++    add_test(backup-text-hex
++        "${GAMMU_TEST_PATH}/backup-text-hex${CMAKE_EXECUTABLE_SUFFIX}"
++        "${CMAKE_CURRENT_BINARY_DIR}/backup-text-hex-input.backup"
++        "${CMAKE_CURRENT_BINARY_DIR}/backup-text-hex-output.backup")
+ endif (WITH_BACKUP)
+ 
+ # Basic check for statemachine functionality
+diff --git a/tests/backup-text-hex.c b/tests/backup-text-hex.c
+new file mode 100644
+index 000000000..55291377c
+--- /dev/null
++++ b/tests/backup-text-hex.c
+@@ -0,0 +1,64 @@
++#include <gammu.h>
++#include <stdio.h>
++#include <stdlib.h>
++#include <string.h>
++
++#include "common.h"
++
++static void write_unicode(FILE *file, const char *text)
++{
++	while (*text) {
++		test_result(fputc(*text++, file) != EOF);
++		test_result(fputc(0, file) != EOF);
++	}
++}
++
++static void check_text(const char *input, const char *output, size_t length)
++{
++	static const char header[] =
++		"[Backup]\r\nFormat = 1.04\r\n"
++		"[Calendar001]\r\nLocation = 1\r\nType = Memo\r\nText = \"";
++	GSM_Backup *backup = malloc(sizeof(*backup));
++	FILE *file = fopen(input, "wb");
++	char line[20000];
++	size_t i;
++	int found = 0;
++
++	test_result(backup != NULL);
++	test_result(file != NULL);
++	test_result(fputc(0xff, file) != EOF);
++	test_result(fputc(0xfe, file) != EOF);
++	write_unicode(file, header);
++	for (i = 0; i < length; i++) write_unicode(file, "A");
++	write_unicode(file, "\"\r\n");
++	test_result(fclose(file) == 0);
++
++	test_result(GSM_ReadBackupFile(input, backup, GSM_Backup_GammuUCS2) == ERR_NONE);
++	test_result(GSM_SaveBackupFile((char *)output, backup, GSM_Backup_Gammu) == ERR_NONE);
++	GSM_FreeBackup(backup);
++	free(backup);
++
++	file = fopen(output, "rb");
++	test_result(file != NULL);
++	while (fgets(line, sizeof(line), file) != NULL) {
++		if (strncmp(line, "TextUnicode = ", 14) == 0) {
++			found = 1;
++			test_result(strlen(line + 14) == length * 4 + 2);
++		}
++	}
++	test_result(found);
++	test_result(fclose(file) == 0);
++	test_result(remove(input) == 0);
++	test_result(remove(output) == 0);
++}
++
++int main(int argc, char **argv)
++{
++	test_result(argc == 3);
++	check_text(argv[1], argv[2], 2400);
++	check_text(argv[1], argv[2], 2499);
++	check_text(argv[1], argv[2], 2500);
++	check_text(argv[1], argv[2], 2600);
++	check_text(argv[1], argv[2], 4090);
++	return 0;
++}
diff --git a/meta-oe/recipes-connectivity/gammu/gammu_1.42.0.bb b/meta-oe/recipes-connectivity/gammu/gammu_1.42.0.bb
index b5f88f167c..be052839ec 100644
--- a/meta-oe/recipes-connectivity/gammu/gammu_1.42.0.bb
+++ b/meta-oe/recipes-connectivity/gammu/gammu_1.42.0.bb
@@ -12,6 +12,7 @@ SRC_URI = "https://dl.cihar.com/${BPN}/releases/${BP}.tar.xz \
     file://CVE-2026-138160_2.patch \
     file://CVE-2026-138161.patch \
     file://CVE-2026-138163.patch \
+    file://CVE-2026-138164.patch \
 "
 
 SRC_URI[sha256sum] = "d8f152314d7e4d3d643610d742845e0a016ce97c234ad4b1151574e1b09651ee"
