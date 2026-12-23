Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4056.1797999956465431012
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:25:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hd9mBgth;
 spf=pass (domain: gmail.com, ip: 209.85.214.174, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7656669f6so9011155ad.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797999956; x=1798604756; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zEkbwLbUQ7AcRfQKVukGeMhirsRbFDrlZPfh3aFYWXA=;
        b=hd9mBgth5pmZhrYYo9Tl8EZdQwZ3FP161VTOwkh4zemzk/pJjQPGngJTb3/JNOFZLz
         +nbNxNv5sKO17FYPnEK0EeDUv1y77bYgbwm/IrvsGud6qfk1zi7D+Cwl4smuLD9fV+ct
         vHDNsVkL2Si8K8m3cp1GziKfd8KkmKDiiKY3Mzi3jPKtR9YjnVIsNu9Ggs9zx3nBXYho
         X/0CB6dnlcUHyEU7vSrsiLhEh1kJWNFNudSrsKTReeeEKKO1r4bt77X8TqezBtpc5HM2
         jJnpFn1HoN4u/gPrhwiVKUJQE6jDIsC9OUBduKLqDruBQ0hF+ExAzbb8/0AYGrjnssUv
         meWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797999956; x=1798604756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zEkbwLbUQ7AcRfQKVukGeMhirsRbFDrlZPfh3aFYWXA=;
        b=xZMFbiuHFAQNup0gAI4idgqs98rhxmBVWdjPRBT4FRkGDQZ0aVELPd9NcVTbOP43v7
         JsOipfXQtS4dtm0lPdxKLbebyu9Mn1dvnByy22nP3sFx7SHovp6qpRr9twQeNUve8ILB
         lPJMdukK30qtxmAnUakWa+jeyykxrY27Xfzb3SVjfQBCQJfdipbFmGnHMRBvI2JONplB
         +iQklux/FLXsYS60BY0t+tnUKRoLQ9SqeQgsaTfjZcqpB55u/KgpuQNJ3HtPeDW/kPlh
         Zy8jfT3vDaHraIAs3dw2T0X4AdbM+PYH6ppyhsyHuQ9S0/g2eommFEpK6t/y2lF4LKNi
         wS2w==
X-Gm-Message-State: AB4q+uGbjCB9vtuOSlhCtJAx9PEkdSc+pgt3XHBjvpsWpH/iMGWhilE+
	2/E26pEEg9LugiXooqVVWvdG/jkvq5Bs9aLOkVS6zP3Jng3UgMmJVM0rvEmG4A==
X-Gm-Gg: AZFdTZe/nun9VdiGr5suvoZKwGg3JDHKcIYvryROrtTG70/U6K0OAhKEmmINJYYs41j
	MAdwhTNYGHO42WR3FfCGBEtZKn9djxmWykMIfLUn53LDBEZXLdo0PnvFHzwc/itASjP3TDrQzZW
	JQwDs13b/lFdOJq8IlS6t7SPNwHIWaUvpyNYamB4v5Qzbk5nGUXyB/M74iDE0pWUZoRbcsWtjIV
	tLBVs9HECb1de04mZuUWablkstHeOmUVhcglJAyCxPSRDUw5kXNL5lmdWJSYGmpQOq7xLJMMw5L
	qzYvCfegQgy+Vw44FmOarl/RAUTAVxzBSnC4BAXi6i9deAbZ592Vts0FyLGRCcMHBErReURPd7S
	corBk81fmpmrUiGWkiueHynJgYsq7pCyV8Q5FphPm0YPQseq9Zm6nwuvRgNViZR35Oh43WdbppV
	AtCcJu9ri00sPCPxtgs3LRY5hm076YyIwBdfKrQ6NtTAnN00J/vEioZBuz+WI7TF2+Pnlj93/HM
	5lrL0yMfQknKi+ZMtlmJ4jH9YxVGepFBJHzNQCg6pg9B+Xn0HPc2w5UpDiGakDZx18/Tdz5VQ4Q
	ogY/y4tZUWF8/KPHCJ9rIPvUOPqQLDgZUChZWC0xeN/hLWodatj8RGNyZXOPqsJyEaab/HajBEy
	6ZxnuElCeQj1uao2ibq1F5oiKsDOHOkP9kC7SNe9FOouyk7tKCoOTyGHbXbh5AKUoFak=
X-Received: by 2002:a17:902:ce01:b0:2f5:63ca:fd82 with SMTP id d9443c01a7336-2f7723a336fmr37156415ad.40.1797999955761;
        Tue, 22 Dec 2026 20:25:55 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm50843245ad.64.2026.12.22.20.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:25:55 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 2/10] hostapd: patch CVE-2026-156770
Date: Wed, 23 Dec 2026 17:25:36 +1300
Message-ID: <20261223042544.906635-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
References: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:25:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134934
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-156770

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../hostapd/hostapd/CVE-2026-156770.patch     | 67 +++++++++++++++++++
 .../hostapd/hostapd_2.12.2.bb                 |  1 +
 2 files changed, 68 insertions(+)
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156770.patch

diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156770.patch b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156770.patch
new file mode 100644
index 0000000000..6bba4d7015
--- /dev/null
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156770.patch
@@ -0,0 +1,67 @@
+From a4b66daef621f1a84af181fc5cb8e0ec15f89fa2 Mon Sep 17 00:00:00 2001
+From: Laurenz Kruty <oss-security@proofnet.de>
+Date: Thu, 10 Dec 2026 20:51:33 +0000
+Subject: [PATCH] AP MLD: Require MFP and authorized STA for link
+ reconfiguration
+
+hostapd_handle_link_reconf_req() processed a Link Reconfiguration
+Request frame from any associated non-AP MLD. It did not check that the
+STA was authorized, that management frame protection was negotiated, or
+that the STA entry of the association link had an RSN state machine.
+
+A STA entry does not have an RSN state machine if the AP MLD does not
+use RSN or if WPS is enabled and the STA associated with a WPS IE or
+without an RSNE. A request to add a link from such a STA resulted in
+hostapd_ml_process_reconf_link() calling wpa_auth_set_ml_info() with
+sm == NULL, i.e., a write through a NULL pointer.
+
+If the AP MLD did not require MFP, a non-AP MLD that associated without
+MFP (e.g., using a PSK AKM after Open System authentication) could send
+the request without protection before having completed the 4-way
+handshake. The Link Reconfiguration Response frame for an accepted link
+addition includes the MLO GTK KDE of the added link and it was sent
+without protection as well. This disclosed the current GTK of that link
+to a STA that had not completed the 4-way handshake and to anyone in
+radio range.
+
+Drop the request unless the STA is authorized, uses MFP, and has an RSN
+state machine. MFP is required even after the 4-way handshake: without
+it, the response with the group keys would be sent unprotected and a
+request could be sent by anyone on behalf of the STA. This disables
+link reconfiguration, including link deletion, for a non-AP MLD that
+did not negotiate MFP. handle_action() drops an unprotected frame from
+a STA that uses MFP before this function is called.
+
+Fixes: a4a62115be9d ("AP MLD: Process Link Reconfiguration Request frame for ML Setup links")
+Assisted-by: Claude:claude-mythos-5-2
+Signed-off-by: Laurenz Kruty <oss-security@proofnet.de>
+(cherry picked from commit f13d98a46592040c17256d5757dc69c4adcbf318)
+
+CVE: CVE-2026-156770
+Upstream-Status: Backport [https://git.w1.fi/cgit/hostap/commit/?id=f13d98a46592040c17256d5757dc69c4adcbf318]
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/ap/ieee802_11_eht.c | 10 ++++++++++
+ 1 file changed, 10 insertions(+)
+
+diff --git a/src/ap/ieee802_11_eht.c b/src/ap/ieee802_11_eht.c
+index 6287a447f..34e2be681 100644
+--- a/src/ap/ieee802_11_eht.c
++++ b/src/ap/ieee802_11_eht.c
+@@ -2725,6 +2725,16 @@ hostapd_handle_link_reconf_req(struct hostapd_data *hapd, const u8 *buf,
+ 		goto out;
+ 	}
+ 
++	/* The request and the response have to be protected (the response to
++	 * an add link request includes the group keys of the added links), so
++	 * the exchange is allowed only with an established RSNA and MFP. */
++	if (!assoc_sta->wpa_sm || !ap_sta_is_authorized(assoc_sta) ||
++	    !(sta->flags & WLAN_STA_MFP)) {
++		wpa_printf(MSG_DEBUG,
++			   "MLD: STA does not have an RSNA with MFP; drop Link Reconfiguration Request");
++		goto out;
++	}
++
+ 	if (assoc_sta->reconf_req) {
+ 		wpa_printf(MSG_INFO,
+ 			   "MLD: Link Reconfiguration Request from this STA with token=%u is already in progress",
diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
index 04370a4889..b9333a926b 100644
--- a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
@@ -13,6 +13,7 @@ SRC_URI = " \
     file://hostapd.service \
     file://CVE-2026-151535_1.patch \
     file://CVE-2026-151535_2.patch \
+    file://CVE-2026-156770.patch \
 "
 SRC_URI[sha256sum] = "f5288647328d761c618929a5b3f012ab534bbaaff597975f4f53332126e31f44"
 
