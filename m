Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24500.1798190937046858973
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 01:28:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LjCieRho;
 spf=pass (domain: gmail.com, ip: 209.85.210.172, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1630118b3a.2
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 01:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190936; x=1798795736; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dCY9iUdxAi+vOjTRtUSUkgjAcK2RaG5FUxDTbNIsaVc=;
        b=LjCieRhoxWX6RHXvsgjNoGAZTns8ZNLxdO6maeWTA3Zs4SzmOOwOT38OYNVEPGnKMn
         1ijKhuqO3IXVOs+35uvQpYPa1ziUOLRsJj6bjIBl2I/J2jGI4L+Ro8iHt24sgOqEn/ZW
         S1VXdrQM1aTtL7keNg8uJgDqVvdi/z5RJ22PC5rpsES7yfBfydtKcduiGxVaSzF4DWnf
         wIyCPplDnPqhUd5DEGXJH2tHSeKiwoxcJHeXvTwuuOheCb9yHlDTmPNOVCyZOx48qBJY
         Ddz3DM5e640bX8vm1DwmZc9YcBxw4nJbqAnxi457FA0w6pj4Urp3yaVTu3RDjflEVroR
         sRFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190936; x=1798795736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dCY9iUdxAi+vOjTRtUSUkgjAcK2RaG5FUxDTbNIsaVc=;
        b=PQfNuiiLwe7Sjz2hrLmDfjEW/KuvYOz8BQHm79ML5vX6wr57oB1v+f8ANW2gfVSe/u
         8fai+ItKVzJqn6T8PrqeAnFqLB2nXXAKkB7TZbeEovw6snnYtUg/usnK8o2HYKIhY04f
         uwi2QKdmuOBL6aTBDLUXHHQJ+giFhmQMAO+6TosXf4mVSSo9fp9ooo1aEFSR0y4XdAz7
         E5/qRmRg4ShuLXFv1uljqubYe4E/rbOCqOhzRJ6gBSP6cm5gT82GyIQ65oOA+LBAwUNF
         Z//KIufCooM5dNZUDIdG2qEQxBK6UrfENzm/wv1K8W/19WBbZG+Jaio/d/wf56zJlqmC
         zkEA==
X-Gm-Message-State: AB4q+uHCqVteR0YYvTA/eqVVOs0UTqPULOPQWCmRKlhJ8eJnYeHJw3xb
	1OurRqDRAYQtRis9SENn17b45rxv09tspuMB3DHhyeN+DXAo7lrde+3JejtvMw==
X-Gm-Gg: AZFdTZcjrpxG0ajx6P8mAdKb7TSEX++wSalcIHC416XFfrW1rQtoo/rtixRXNoRKjLY
	ZE1f91jf+MBPelTpwohuJPJN5iTdDsZOve/jgQUNrjq3PjjzHpHy/qC0KV7SbJiDZ49dKPNJLL6
	9z9ANMQcOv61TDfaPLDyLamWu1EseplsQFwcqgPPfbane5oYr0QZ3MIxZmmWbiXicLZZji1vv7y
	ZhAlk4ZgjbE54x6eYHd0MiQhtRpe2ZrQ/rps33Uc36oxKglycnZ0i0NO9Ha8y9gnvSJ8eCzdX4i
	CN9cf3UJIiVqKyAxH4adyD6HQ/tt5kpGrRKlWEDiWrvh0tQdQMaAornG0Wg0kOb5KZA8ntMp2wP
	MCTghZoR9UwrVdJ5wuGI+aZ2452IqBKLgbpC31niXkgsXv9RqzxGiQRfRLVtbSpDzbxkrmuD1q5
	sHV94CXsezPbAg3UXRIVWtphLJlHQF+pLZt0HQusJgA+ydlfoTzIkGJvL08dzQ0Le1bZ3CyzEfQ
	WOHR+EJypeHYxZYBDmVGIEpTMjWEPos46uOwn/OnSMF+Fzm+xDE6ysjQgAUqJ5vXSuvsujNEW5l
	fk0rbljwtupfv5M9e3Vs86HAZ25h7MOgepfpS/njXWIhQJDig0rTbVw9y/lVeou8qFG+wVdSEkR
	wPasL0qFDQbaMoVo6Sqhtl0JpnxcOMoDvCMOn+reRXUeU
X-Received: by 2002:a05:6a00:2c86:b0:8e0:a101:9fe5 with SMTP id d2e1a72fcca58-8f274d9ea0amr9099852b3a.14.1798190936332;
        Fri, 25 Dec 2026 01:28:56 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm14563927b3a.49.2026.12.25.01.28.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:28:55 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 3/12] ettercap: patch CVE-2026-129432
Date: Fri, 25 Dec 2026 22:28:33 +1300
Message-ID: <20261225092842.1485070-3-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
References: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 09:29:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135025
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-129432

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../ettercap/ettercap_0.8.4.1.bb              |   1 +
 .../ettercap/files/CVE-2026-129432.patch      | 113 ++++++++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 meta-networking/recipes-support/ettercap/files/CVE-2026-129432.patch

diff --git a/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb b/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb
index c25ab1a69c..7890914d74 100644
--- a/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb
+++ b/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb
@@ -28,6 +28,7 @@ SRC_URI = "gitsm://github.com/Ettercap/ettercap;branch=master;protocol=https;tag
            file://CVE-2026-125400-06_3.patch \
            file://CVE-2026-125400-06_4.patch \
            file://CVE-2026-129431.patch \
+           file://CVE-2026-129432.patch \
            "
 
 SRCREV = "0dc8409779f3a09cbfff4434b9a4d7b33480d88d"
diff --git a/meta-networking/recipes-support/ettercap/files/CVE-2026-129432.patch b/meta-networking/recipes-support/ettercap/files/CVE-2026-129432.patch
new file mode 100644
index 0000000000..83c13908b9
--- /dev/null
+++ b/meta-networking/recipes-support/ettercap/files/CVE-2026-129432.patch
@@ -0,0 +1,113 @@
+From 0fd1fab12c5e38025fad9ac3204895f6e1124c4d Mon Sep 17 00:00:00 2001
+From: Emilio Escobar <eescobar@gmail.com>
+Date: Fri, 13 Nov 2026 02:10:44 +0000
+Subject: [PATCH] Bound every read in the mountd dissector against the packet
+
+cred and flen were each checked on their own but never against the
+payload, so a CALL with 72 bytes, cred=24 and flen=100 made the
+remote-directory memcpy() read ~100 bytes past the exact-size
+disp_data allocation, and the leaked heap bytes were printed with the
+handle when the reply arrived.
+
+Restore the discarded end pointer and check every fixed-offset read,
+the flen load and the cred/flen pair against the bytes left after the
+TCP record mark. Clamp the reply's handle dump to the reply length.
+
+Confirmed with an AddressSanitizer build reading crafted pcaps: the
+memcpy, the v3 handle dump and the short-packet header reads all fire
+before the fix and are clean after, and a legitimate MOUNT call/reply
+dissects identically.
+
+Co-Authored-By: Devin AI <158243242+devin-ai-integration[bot]@users.noreply.github.com>
+(cherry picked from commit 3d14d7458a596cb05c3cf71837706bed90ea534f)
+
+CVE: CVE-2026-129432
+Upstream-Status: Backport [https://github.com/Ettercap/ettercap/commit/3d14d7458a596cb05c3cf71837706bed90ea534f]
+
+Dropped changes to the CHANGELOG file during backport.
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/dissectors/ec_mountd.c | 23 +++++++++++++++++++----
+ 1 file changed, 19 insertions(+), 4 deletions(-)
+
+diff --git a/src/dissectors/ec_mountd.c b/src/dissectors/ec_mountd.c
+index 65acd116..c06544bc 100644
+--- a/src/dissectors/ec_mountd.c
++++ b/src/dissectors/ec_mountd.c
+@@ -52,13 +52,13 @@ FUNC_DECODER(dissector_mountd)
+ {
+    DECLARE_DISP_PTR_END(ptr, end);
+    u_int32 type, xid, proc, program, version, flen, cred, offs, i;
++   size_t left;
+    mountd_session *pe;
+    struct ec_session *s = NULL;
+    void *ident = NULL;
+    char tmp[MAX_ASCII_ADDR_LEN];
+ 
+    /* don't complain about unused var */
+-   (void)end;
+    (void) DECODE_DATA; 
+    (void) DECODE_DATALEN;
+    (void) DECODED_LEN;
+@@ -73,12 +73,22 @@ FUNC_DECODER(dissector_mountd)
+    if (PACKET->L4.proto == NL_TYPE_TCP)
+       ptr += 4;
+ 
++   /*
++    * Every offset and length below comes from the packet, so each read is
++    * checked against the bytes left after the TCP record mark.
++    */
++   left = (size_t)(end - ptr);
++
+    xid  = pntol(ptr);
+    type = pntol(ptr + 4);
+ 
+    /* CALL */
+    if (FROM_CLIENT("mountd", PACKET)) {
+ 
++      /* fixed header, credential and verifier headers, dirpath length */
++      if (left < 44)
++         return NULL;
++
+       program = pntol(ptr + 12);
+       version = pntol(ptr + 16);
+       proc    = pntol(ptr + 20);
+@@ -88,10 +98,10 @@ FUNC_DECODER(dissector_mountd)
+ 
+       /* Take remote dir (with some checks) */	
+       cred = pntol(ptr + 28);
+-      if (cred > PACKET->DATA.len)
++      if (cred > left - 44)
+          return NULL;
+       flen  = pntol(ptr + 40 + cred);
+-      if (flen > 100)
++      if (flen > 100 || flen > left - 44 - cred)
+          return NULL;
+ 	 
+       dissect_create_session(&s, PACKET, DISSECT_CODE(dissector_mountd));
+@@ -119,11 +129,13 @@ FUNC_DECODER(dissector_mountd)
+    PACKET->DISSECTOR.banner = strdup("mountd");
+ 
+    /* Unsuccess or not a reply */
+-   if (!pe || !(pe->rem_dir) || pe->xid != xid || pntol(ptr + 24) != 0 || type != 1) 
++   if (!pe || !(pe->rem_dir) || pe->xid != xid || left < 28 || pntol(ptr + 24) != 0 || type != 1) 
+       return NULL;
+ 
+    /* Take the handle */
+    if (pe->ver == 3) {
++      if (left < 32)
++         return NULL;
+       flen = pntol(ptr + 28);
+       if (flen > 64) 
+          flen = 64;
+@@ -133,6 +145,9 @@ FUNC_DECODER(dissector_mountd)
+       offs = 28;
+    }
+ 
++   if (flen > left - offs)
++      flen = left - offs;
++
+    DISSECT_MSG("mountd : Server:%s Handle %s: [ ",
+          ip_addr_ntoa(&PACKET->L3.src, tmp), pe->rem_dir);
+ 
