Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3923.1797998948953931350
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:09:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jCFs+eJM;
 spf=pass (domain: gmail.com, ip: 209.85.214.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f596345d15so8092035ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998948; x=1798603748; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7CmMLtzAssdk3+Vcoq0Spx8CtpqZSOI2AYjusUb95rk=;
        b=jCFs+eJMX3O4ES20TZu+0iwqfwKiZUBOt/sH/VT3vU9nzw3vYDNndETqpK3PYfKcji
         Aw5EZLj5PMiRO3Wd6TECp8W/fVOvzu7LkuEwrf/FBkUKagg617q0aeVENzdHzr5gxYmN
         0NtQ60BsUwlbDLgbBL6A8W9HLAO84OGklTgeNQVzxMDCQFmbtQPaM4n7sOtEx9/Sy5vV
         +GTwt63suYlgah8bj9ilEFzlFcboRHR6zuP7AtWdQRS73RbGPKrJ2WR45ke8OJctrMoq
         P722w6JHXOuJrJ57eD6QyW6EDyzXQMrERAGpYNL7UzDrGCUO5qeLwCTsyHM7xTyU00Vf
         BPNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998948; x=1798603748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7CmMLtzAssdk3+Vcoq0Spx8CtpqZSOI2AYjusUb95rk=;
        b=hZa/vzbARx2oirtRA/Of2+k8vjG5ay/ALWVBcbIwBrh2u58WrGf8NvEPRSO7QFc9gO
         snFbJljW+LW0vZNPjkqm3foyfkxDgep40u2SREPHhF8ajuwZq9FpbI/1pB/iYQaUNOc4
         4W7nuXzKbWsZxaZdifkcjjVmAcoODqGojskv5T96WoXusA1MQQcYLjMtJ0gNnpBu4dzh
         HZwV1UKnkufn5mDydWesEqXIYnWmw42iGaC9pL1yUkQC1fBK41Erl4mbZjQjFbeqZr+q
         c8vgeXxHSG6/dUYWX8LSWPR4uTI7vSXK74nTeFI7Evyl0yY+wSdRRRoUF0SOhD1T1J6+
         w31A==
X-Gm-Message-State: AB4q+uGQ+f69xYHqe8+zcruvLwBXNR065hB5jc7kYxwnd8lwaJ8tI3gu
	+sObuEJgwcK+kN/a6pMbQq3bnJRVtLibVH+X7rCPIxo9ScgtQppRPub188IpQA==
X-Gm-Gg: AZFdTZciJNh911MwNzuMgcstMPkU5DqxA1SAwnWAkA2jMkzZtp0B0acXHVXzYodQwLz
	vOzeVG11eHKIFAxojq/MWpzyv2kmW2XaQFreBCyPHcYlgWyrj1OIt3XJaTweQWlczAMthDq3Vs+
	R+0UpzRQrBp/h0IS8SdQhs0yLSxMogV3AeAVAGHDDPrP4W9utGtrDw1a49SyemvXQpJaPZGNvV0
	g+SGrmsTUe505ZV6Z57fqovdp/rm3+F3Ut9LWc3Gr964bSv77UrlLjeZrOt0Bfaa72t+8DR0P6O
	zRCaahtbDsP6FO1dCNuM+TPbSZ5nTzZtq3PucJTmCztcHOkejtLeDWmhbWgBQQ/nzxGRG89o4y6
	im0nx2mg+dGh7T4NRTCb+PCwSIEJ4DduAKcio82EXFzGWp/txUM7VZclNuHUkEBRSCbn1AOpY/1
	5UdOLlItucWRmexROaOyr5qGxzrK/A/Jah5ZiMfBRqSIwUDQ+dJVKlP1gM+D7W1KnVDG8ZyNE+G
	QSce4hulwIVBv0zW3hJaZMuZi2KK/UVhjhJ7v7dt9MWBvKhtDbWVbmWylE5mbHSqBQCnAinkQqF
	nOVQPV9rzYiBdTyz01j12rvI+pHtX5R9VWXD5eEtl+mGmzRsN2m/UO56S8yX9GbosLTojukYsrC
	msf5wHrMtOVbu6HbmuJR1yZ7AnqG++RL4j/AAP1uaA9WGug==
X-Received: by 2002:a17:902:d58b:b0:2f7:653a:5d28 with SMTP id d9443c01a7336-2f7723261fbmr37657425ad.42.1797998948344;
        Tue, 22 Dec 2026 20:09:08 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:09:08 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 30/39] hostapd: patch CVE-2026-156770
Date: Wed, 23 Dec 2026 17:07:24 +1300
Message-ID: <20261223040733.814184-30-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:09:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134923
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
index 8d2719f738..e84510c0fa 100644
--- a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
@@ -13,6 +13,7 @@ SRC_URI = " \
     file://hostapd.service \
     file://CVE-2026-151535_1.patch \
     file://CVE-2026-151535_2.patch \
+    file://CVE-2026-156770.patch \
 "
 SRC_URI[sha256sum] = "f5288647328d761c618929a5b3f012ab534bbaaff597975f4f53332126e31f44"
 
