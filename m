Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24555.1798190939537062580
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 01:28:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Lw68hg4d;
 spf=pass (domain: gmail.com, ip: 209.85.210.181, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f2384e6587so1387774b3a.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 01:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190939; x=1798795739; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fgov+wiLMTdwTQkvVg3EXYED1kNZnjGhW/UuYTI3KLw=;
        b=Lw68hg4dnU3VKJTXkaG7qae3Hssb/Y8J6rfsQCFU28Cn/ffY+8YgCFkEkXMi1FjGez
         duyadipSzrjsMqzc3AETKLW+wyI9Hb+H6UfBtW1iu9/K5ci/f08ZH67V753/hqLo/ehQ
         LUXfQMRVc8L31KsJFNV3ZOl5DrB1IJnwcNdSKcE7Ueb3WOVm59aeMgvFa0pfvBShu5CB
         A15h/s5Te8S03FjGNT3HKBVYQ5gDK5gV/xLiDgGnnmXcL9ESCUQtIlT51tIDzRhWM6xE
         PfYIAOJ5LcMnPVU/sm06iK90MhZaCYJnWfu1uvDnPinzKWDwxVBJcV3mc9/3JWKBeuSr
         lOCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190939; x=1798795739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fgov+wiLMTdwTQkvVg3EXYED1kNZnjGhW/UuYTI3KLw=;
        b=L7qTmdcQQgZ9wTY8BJASl6P9Qo5sqJikE0uxqmX3TcpnPMfh+tvWU99lPzAVUHqQBu
         evC3ADvk12plP3eBOyBqoIDUMnnSxHIFV1Ezzt+zEI6XUWwxnrDwuX73tj31J8D7jWN/
         DgRPwwhOU0IXd/Eg2HYxN3cHw8M+mIMzWKmklIYaHin4UrUAMV+Cz8f62FmvFyM3+YZl
         Fp2EsqVXxz94liMYSFJVOxjD3gJlvIutzqxlKpabrdguwqpdrH1bgyJnVgTAJabllLpT
         Qs3Q5G/StEwBCrib+wy/kJKczNG18TCZjxvZtVl2+qYuvjDQmufqwY0G+300+wpCLoR9
         O6Xg==
X-Gm-Message-State: AB4q+uGfwjEriNlxL6ixjaon+Qw+Dv8ZbCdw/S+h+LXvEtHbB8+yVBko
	0EJGvK0oswYdkfV01Ifq9Yz0FncMyzqhmlrklkCVp3AIuzYqJYgKgHcKfjSn0A==
X-Gm-Gg: AZFdTZf59HEiJw0X7MYjG+EqbZaIeziYOncmV/sxTU+du6L1/A8SNZR8yqmgTHvtMfS
	Bf+mhq8Qy6Wo9U41B0/qTo2Kv4NT2yPMU/OGa5UsQivogdB8GdrczRmQkWUyB/UcITIFzpGUCLR
	9Z0g6vSMJQe1ksSgJ3qL897Bb0/nUsJ5pf+6ICm7odB5waox+J49SA4V6o3x4IH8Fr+3SQKmXJ1
	N903uSYMNiIay9vDwTGDarf1pkZpLYxc9ZSEG4MWU8pHBWOYpY/jVwmmvRvGdkZe6G6sP925/Pf
	ccJkZEFYuKbccjqb/QeB5/X6+DI9ejBisN7Cv2y8qrKkYAKtqBFhHjoCH/2X6fUlDwVe3mdP267
	FEyMRwCvHD3Cjvn3EvoQqE8ld6d5xcdtetT2JbddakAYo3m5/Xw7PGOcEMw5MtfDbGTku7cfcSt
	9SJ5xIMSxQy3TKpqv6fjXnF6IV7jh8nvcfz602uCjM/p8B9GztJuVX88zk34qEMhkPaHAvbaTUK
	RlW8amtQMSS5nScVvAIq6aF3XosM9hfTgdToyEic8vXzQ6OrO0uv5iWehi+e/kpe8uAwHw3V/X4
	ijwGDkwUfqTxUDMI/Znw2SxzauyLkjy8ZEJMIA1JI65knQXsgT5gVjg9CskvNlZYy1V0fDyWjCw
	0Sb/fFOj7yzIcaIZ4HuBA6oAEqy8ultGATGqJkmoE3wux
X-Received: by 2002:a05:6a00:4145:b0:8f2:3cd9:c308 with SMTP id d2e1a72fcca58-8f274de816dmr9509391b3a.26.1798190938863;
        Fri, 25 Dec 2026 01:28:58 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm14563927b3a.49.2026.12.25.01.28.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:28:58 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 4/12] ettercap: patch CVE-2026-131853
Date: Fri, 25 Dec 2026 22:28:34 +1300
Message-ID: <20261225092842.1485070-4-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
References: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 09:29:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135026
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-131853

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../ettercap/ettercap_0.8.4.1.bb              |  1 +
 .../ettercap/files/CVE-2026-131853.patch      | 96 +++++++++++++++++++
 2 files changed, 97 insertions(+)
 create mode 100644 meta-networking/recipes-support/ettercap/files/CVE-2026-131853.patch

diff --git a/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb b/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb
index 7890914d74..1585db3e14 100644
--- a/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb
+++ b/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb
@@ -29,6 +29,7 @@ SRC_URI = "gitsm://github.com/Ettercap/ettercap;branch=master;protocol=https;tag
            file://CVE-2026-125400-06_4.patch \
            file://CVE-2026-129431.patch \
            file://CVE-2026-129432.patch \
+           file://CVE-2026-131853.patch \
            "
 
 SRCREV = "0dc8409779f3a09cbfff4434b9a4d7b33480d88d"
diff --git a/meta-networking/recipes-support/ettercap/files/CVE-2026-131853.patch b/meta-networking/recipes-support/ettercap/files/CVE-2026-131853.patch
new file mode 100644
index 0000000000..d598bddd3a
--- /dev/null
+++ b/meta-networking/recipes-support/ettercap/files/CVE-2026-131853.patch
@@ -0,0 +1,96 @@
+From 37a25e1d15fabfaa3035ce93ba11f97ef1b8ba0b Mon Sep 17 00:00:00 2001
+From: Emilio Escobar <eescobar@gmail.com>
+Date: Fri, 13 Nov 2026 02:09:11 +0000
+Subject: [PATCH] Fix heap over-read in the SSHv1 dissector
+ (GHSA-jrh2-m4f5-q3g3)
+
+Once key substitution has completed, dissector_ssh() decrypts each packet
+into a buffer of exactly ssh_len + ssh_mod bytes and then copies a
+peer-supplied data_len bytes from offset ssh_mod + 5. The CMSG_USER and
+CMSG_AUTH_PASSWORD copies bounded only the destination (MAX_USER_LEN), so
+ssh_len = 5 with data_len = 64 read 64 bytes past the allocation into the
+captured username/password, which are then printed and logged.
+
+Two related defects shared the root cause: ssh_len < 5 was not rejected,
+so the packet type and data_len reads themselves could be out of bounds,
+and the disp_data path checked data_len against ssh_len rather than
+ssh_len - 5, allowing a 5-byte over-read.
+
+Reject ssh_len < 5 and check data_len against the remaining ssh_len - 5
+bytes on all three copy paths.
+
+Co-Authored-By: Devin AI <158243242+devin-ai-integration[bot]@users.noreply.github.com>
+(cherry picked from commit c4c8a969c2eedb205976b07e130760f37157337b)
+
+CVE: CVE-2026-131853
+Upstream-Status: Backport [https://github.com/Ettercap/ettercap/commit/c4c8a969c2eedb205976b07e130760f37157337b]
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/dissectors/ec_ssh.c | 23 ++++++++++++++++++-----
+ 1 file changed, 18 insertions(+), 5 deletions(-)
+
+diff --git a/src/dissectors/ec_ssh.c b/src/dissectors/ec_ssh.c
+index 3a6e7e83..a76ab913 100644
+--- a/src/dissectors/ec_ssh.c
++++ b/src/dissectors/ec_ssh.c
+@@ -197,7 +197,7 @@ FUNC_DECODER(dissector_ssh)
+       /* If we are ready to decrypt packets */
+       if (session_data->status == WAITING_ENCRYPTED_PCK) {
+          u_char direction, *crypted_packet = NULL, *clear_packet = NULL;
+-         u_int32 data_len;
++         u_int32 data_len, payload_len;
+ 	 
+          /* Check what key and stream buffer we have to use */	 
+          if(FROM_SERVER("ssh", PACKET))
+@@ -216,8 +216,11 @@ FUNC_DECODER(dissector_ssh)
+             ssh_len = pntol(crypted_packet);
+             ssh_mod = 8 - (ssh_len % 8);
+ 
+-            /* SAFE_CALLOC is too drastic for errors */
+-            if (ssh_len > INT16_MAX) {
++            /* SAFE_CALLOC is too drastic for errors.
++             * GHSA-jrh2-m4f5-q3g3: below 5 bytes there is no room for the
++             * packet type and data_len, both of which are read unconditionally.
++             */
++            if (ssh_len < 5 || ssh_len > INT16_MAX) {
+                SAFE_FREE(crypted_packet);
+                return NULL;
+             }
+@@ -241,9 +244,19 @@ FUNC_DECODER(dissector_ssh)
+             data_len = pntol(ptr);
+             ptr += 4;
+ 
++            /* GHSA-jrh2-m4f5-q3g3: data_len comes from the peer and has to fit
++             * in what is left after the packet type and data_len itself.
++             */
++            payload_len = ssh_len - 5;
++
+             /* USER */
+             if (ssh_packet_type == CMSG_USER) {
+                DEBUG_MSG("\tDissector_ssh USER");
++               if (data_len > payload_len) {
++                  SAFE_FREE(clear_packet);
++                  SAFE_FREE(crypted_packet);
++                  return NULL;
++               }
+                /* User will always be NULL terminated 
+                 * (it's calloc'd MAX_USER_LEN + 1)
+                 */
+@@ -253,7 +266,7 @@ FUNC_DECODER(dissector_ssh)
+             } else if (ssh_packet_type == CMSG_AUTH_PASSWORD) {
+                DEBUG_MSG("\tDissector_ssh PASS");
+                /* avoid bof */
+-               if (data_len > MAX_USER_LEN) {
++               if (data_len > MAX_USER_LEN || data_len > payload_len) {
+                   SAFE_FREE(clear_packet);	 
+                   SAFE_FREE(crypted_packet);
+                   return NULL;
+@@ -308,7 +321,7 @@ FUNC_DECODER(dissector_ssh)
+                u_char *temp_disp_data;
+ 
+                /* Avoid int overflow or bogus data_len (realloc is too optimistic) */
+-               if ((PACKET->DATA.disp_len + data_len + 1 < PACKET->DATA.disp_len) || (data_len > ssh_len)) {
++               if ((PACKET->DATA.disp_len + data_len + 1 < PACKET->DATA.disp_len) || (data_len > payload_len)) {
+                   SAFE_FREE(clear_packet);	 
+                   SAFE_FREE(crypted_packet);
+                   return NULL;
