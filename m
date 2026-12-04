Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4356.1796376384423081655
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 01:26:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0tGGVdwZ;
 spf=pass (domain: gmail.com, ip: 209.85.210.178, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so505929b3a.3
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 01:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376384; x=1796981184; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bpWin8VulUNY78feEcrRnpxMSmhL00U06R4JgtzKHSA=;
        b=0tGGVdwZ99aBkR/NKfXtmeWWPXOZBCMchyeLrDvPorOnoOR70ukzyozmT2Ubiw45Qs
         fh+1yBrIIOoLTs0RVE7OHtYs4hRGtjkaCvgLiH9f6Bqdw4GwXupJ/jh8x52vu/fruhrz
         CSuEaMX9g5XRZn6dlEhK9sSOJbBEvLuIUChRNsbOXsfwc7ZhOiLg+crfWmKNYtGpR5U8
         QGok/LwOhsxJEY/PmZOLKTQ3gpQrnSA9eZ7Lhgw0IWEQz5g9+yXbYzB1s7H8AQtWo2FH
         KKZRdBpbWRV+335NnnNzxxrisl8yqtYwVA+MKWSZ/q805uJEoSO8SG713pCnfOmQek+5
         WWTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376384; x=1796981184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bpWin8VulUNY78feEcrRnpxMSmhL00U06R4JgtzKHSA=;
        b=JwEK3DmGRrcWUQyKaipUGmPE4V56a+7BrUYNbK4a7yx45KZIeO/Pq2JyRQprPfYfzI
         YOXfX4/AEUt9Tz7ht19xTEENohXu/kdQaX7q25AuuSX9OE5OOfZkDw9EhmH49NFb9Lok
         tRH+xREy919rEIg/n60rkJciMS5fSmVkNnGuuuztl850CoCt52Ma2ooY1ZgGD+7XR0hD
         SlwYYKYWRy5sXM73nu7xCzlqkIwjTViA1yav8lDlPT25FWzb9so5MgGduZxV8Adntzk+
         MFHwCrVZCUOubAAX+d5J+J0a52fjE4+8xv0ieachnJ8/6TDmaN2f3KfikEI1Ae9fpFHt
         hJ1g==
X-Gm-Message-State: APuU4Z+YU7DwmjaX5bT5obVlnKYmdXv5hrNTT9pDRl+oAhtlaZ9zE7zM
	BJNHejKNol5LjC1Lpm1MLWgP8veWNERYN4abKQG8DFyRm6EUo/vdAK/7PoTKM7wl
X-Gm-Gg: AZFdTZdSaKQhBPVZ13gMpei6XiPHeAdp3c9Zp2N0M0QTgzOgKqtX+5kqbBPba0/5YsU
	jO0oxsW82gMcLs9RJ5b+6WCldumuYggk47p4leHNPWPCdIVDQPDTjReaBACrqdOSwktZoJpE76S
	m/nHoTOjiUz8ApOLpnOrOGtVeFRjEU+Y+uw6mLfaJPGaqBtcDKWKyE8P0hbvjnyv5DLgVHxtwmh
	dIziwdNq2LR2B6PtfvQSOJSVaEjhXwQLGIDLyAvB0xTxtqAasdNHdy+XPqe5zq5ZoBSm5/zdxGE
	QUXykDsNb1HbAo7CJoMsQc8GIYpgHd1wEF58of8HxyJ/9rtDJUKK7tWZOxbWxqiAvuWjjbalRRY
	U2NWEODdqORTOPWPMjX1IiInCZWqy4aUTXCqmLSAty1QQh3jHkOZh+08N9WqLbY3b0yyGM2P8cN
	PDF/TXy/bDDkzvyNfbBTI3OjPBpd82/DdgGAy45ijYoUd8mEv2344D3fYzKbGsoQnhVri8Q9ZYn
	ZQlM6tDrk2VY4dGLmsxC5Dg73b4rsdH9o/tVW2SEuBTKwLnXQc9GFLAnfIN2q71wLcBHiRN+r6y
	UX5/4eB7KRLTg6EPEOCGxymUHPhBJllK8YgF/p/SZ60fy/UrXv8I9s/+MJEC6slcw7ztu2fB9Sk
	EJ/dHJRxuhXruFeAPxO+HTg==
X-Received: by 2002:a17:90b:1d45:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b5e065393emr1177389a91.19.1796376383637;
        Fri, 04 Dec 2026 01:26:23 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm8472029a91.12.2026.12.04.01.26.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:26:23 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 3/10] freediameter: patch CVE-2026-139986
Date: Fri,  4 Dec 2026 22:26:02 +1300
Message-ID: <20261204092609.2479561-3-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204092609.2479561-1-ankur.tyagi85@gmail.com>
References: <20261204092609.2479561-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 09:26:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134019
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-139986

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../freediameter/files/CVE-2026-139986.patch  | 41 +++++++++++++++++++
 .../freediameter/freediameter_1.6.0.bb        |  1 +
 2 files changed, 42 insertions(+)
 create mode 100644 meta-networking/recipes-protocols/freediameter/files/CVE-2026-139986.patch

diff --git a/meta-networking/recipes-protocols/freediameter/files/CVE-2026-139986.patch b/meta-networking/recipes-protocols/freediameter/files/CVE-2026-139986.patch
new file mode 100644
index 0000000000..e772b8aee8
--- /dev/null
+++ b/meta-networking/recipes-protocols/freediameter/files/CVE-2026-139986.patch
@@ -0,0 +1,41 @@
+From 05d4842b5e5038f816bef3aceecd98bda9f002a6 Mon Sep 17 00:00:00 2001
+From: Sebastien Decugis <sebastien.decugis@st.com>
+Date: Sun, 29 Nov 2026 16:05:25 +0100
+Subject: [PATCH] app_diameap: honor the EAP Length field of received responses
+
+Limit a received EAP Response to the length declared in its EAP header
+(RFC 3748, section 4.1), so that any octets beyond it are ignored and
+EAP method plugins never see a packet whose actual size differs from
+its declared one. Packets shorter than declared are still discarded.
+
+Extend the DiamEAP exchange test with a response carrying trailing
+octets.
+
+Reported-by: Deus Rex research team, Cyrex
+Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
+
+CVE: CVE-2026-139986
+Upstream-Status: Backport [https://github.com/freeDiameter/freeDiameter/commit/04cb69730fce0d9a58956ee798543a8127287e71]
+
+Dropped changes to doc and tests during backport.
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ extensions/app_diameap/diameap_server.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/extensions/app_diameap/diameap_server.c b/extensions/app_diameap/diameap_server.c
+index 329d6a2..bfa9775 100644
+--- a/extensions/app_diameap/diameap_server.c
++++ b/extensions/app_diameap/diameap_server.c
+@@ -377,6 +377,10 @@ static int diameap_parse_eap_resp(struct eap_state_machine * eap_sm,
+ 		return 0;
+ 	}
+ 
++	/* RFC 3748: ignore octets outside the EAP Length field. */
++	eappacket->length = length;
++	eappacket->ulength = length;
++
+ 	eap_code code;
+ 	CHECK_FCT(diameap_eap_get_code(eappacket,&code));
+ 	if (code == EAP_REQUEST || code == EAP_SUCCESS || code == EAP_FAILURE)
diff --git a/meta-networking/recipes-protocols/freediameter/freediameter_1.6.0.bb b/meta-networking/recipes-protocols/freediameter/freediameter_1.6.0.bb
index 4d4d8f32ef..37c8c6ac55 100644
--- a/meta-networking/recipes-protocols/freediameter/freediameter_1.6.0.bb
+++ b/meta-networking/recipes-protocols/freediameter/freediameter_1.6.0.bb
@@ -24,6 +24,7 @@ SRC_URI = "git://github.com/freeDiameter/freeDiameter;protocol=https;branch=mast
     file://install_test.patch \
     file://0001-tests-use-EXTENSIONS_DIR.patch \
     file://0001-bison-flex-Add-flags-for-carrying-user-specified-par.patch \
+    file://CVE-2026-139986.patch \
     "
 
 LICENSE = "BSD-3-Clause"
