Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4063.1797999964750388252
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:26:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IcNClHYy;
 spf=pass (domain: gmail.com, ip: 209.85.214.174, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7607efdb3so12310395ad.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797999964; x=1798604764; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JS9J+VecJ0/P+DaSss7Xmk2Dj/vrKN7Y15LRG0XPYRQ=;
        b=IcNClHYyHkrUvRm+kqOF6q7UDKPZCtqobFqdyL5SFOZaLCO5EQjH8VqVKhtuiSFQKb
         ffnek1skHVAMdTIINJvF3PzPfu11/tQXjwxz4j3emJeoaaWOw3JnAt34zUV6itpb1IEG
         uMzdc6wxgCFiGv59zm+n9IcSMSGTe+/agAIS1GVnexVJfrSjdke5LhbecJvNrYpZTuvC
         /SxGOMw5dhU01GT83hcWHo2+I/ypdFzGRvoSwMCMXxEWKGiSLIc8jsGepoWFmJslwx4N
         vX6KjdzFTI7qRzEjDh6atgfkyiFm97B8b5HuFPmJukCJOIpg5zZJIR4gSnh/9Ifp4+sd
         b6vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797999964; x=1798604764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JS9J+VecJ0/P+DaSss7Xmk2Dj/vrKN7Y15LRG0XPYRQ=;
        b=iMqspdw+M8lIrnQ00kP+/KJwtCjz3H4Jf6B3PF9eYNAi9fr8jbmgab3xWcyaDAGjZ8
         kMTdVJhkBlrH9j6Lsp7sBgHz0MyQ2GzXtFa3TgiSBAumGTbZINw3opyEsFx0LZCh3rKK
         PszhSsYExQZsqIfvtqFiXDKfZj1YalBqb/+Idc9a1qESZy4eL4IJDx319yYptUsiNTmj
         i2WPYdSM1NGtVz8AQGyB+hdLlyIMip+qGUQAD7JLo3CZeCIQpeo+xO8CRtml0nm+/7+w
         353deF2w6ulAeYOu20ST+bHMW8p2PxQt9/61IHFlsSgkhNDgONEseprPxf4QxcCBBTTK
         +iiA==
X-Gm-Message-State: AB4q+uFXWVXqemqT4rcmSp0ze/CcvnlxlSDqQKYiqP0ubb12F7QP3Ivb
	MbzsC3dp7fH5RQaaepA+82/0nu/8w+WCcaQDaVtoEqj1UHFYnPE6DqYXdub8XA==
X-Gm-Gg: AZFdTZf9AMVtORb02zf1YjyNH2/pfH96aq4XO1lFibcdX//HW3agbMYSApTQV7eNj3T
	sd1e/PudNC+pTSY8xCUnUVYl3LA42rMrl/ME1qqUiK5SxlvORxOkL8bQ4T9KlCRQY/IIxHO6/s0
	pX5Ahl9uulXKC66w6fCRxMxB2fiXr4U6bizifxPvLKUNv3fvQHQcWNuae1+qM8szryx4PtBUw2V
	IsIMCq6O85ddP/ho7ryJAynIXmwfBTv2lZg5QxQrtZTAwTdN9VEagQj5qko2i0PzYt8SBqyK/pw
	r7qB38bxYz9n9VWu0+FZBohDWa6Sbzg2wRshFzfGPsUrNdtXFtAlxjJMFCODDkQTqQxpAr6uk4j
	1yvjWblZN9m6mkiWFoF8pLxBSfvDDCEwUjg2CMFH11vA9sz9y+GdZzKA0ZhJW7Woaw6YxU16XXK
	Ja/cvNDXlJH4IwbeYVYs42Qykqq4b9gsO0WYKybtqG6RrUX8SH6pxxkn3F1EvJJJWGjcW6zaFYI
	YqZs/BYEOJlW4re99fN/5sTuINoxCF48qyIfWYR2jw9GNCtuby/1IZQ1bFLSBnBLmiA56axMYde
	F1aJn4Vex2DXd36vclWPAcZRkEOITZd6bFHnuWTOQBc1k7TghBuQZGtiLzVPvpYrysL4rqQQ7Wk
	gzjv1Hnui+8QOhrRkXCyHEPPY/HaHJ4TmjRCQWKs1WoSXKw==
X-Received: by 2002:a17:902:e747:b0:2f7:192f:f4df with SMTP id d9443c01a7336-2f77210bb0fmr42128955ad.1.1797999964066;
        Tue, 22 Dec 2026 20:26:04 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm50843245ad.64.2026.12.22.20.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:26:03 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 5/10] hostapd: patch CVE-2026-156774
Date: Wed, 23 Dec 2026 17:25:39 +1300
Message-ID: <20261223042544.906635-5-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
References: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:26:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134937
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-156774

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../hostapd/hostapd/CVE-2026-156774_1.patch   | 48 +++++++++++++++++
 .../hostapd/hostapd/CVE-2026-156774_2.patch   | 54 +++++++++++++++++++
 .../hostapd/hostapd_2.12.2.bb                 |  2 +
 3 files changed, 104 insertions(+)
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156774_1.patch
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156774_2.patch

diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156774_1.patch b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156774_1.patch
new file mode 100644
index 0000000000..fe96596087
--- /dev/null
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156774_1.patch
@@ -0,0 +1,48 @@
+From cfb29367112d86daa580c263ac25c7c79e535a74 Mon Sep 17 00:00:00 2001
+From: Jouni Malinen <jouni.malinen@oss.qualcomm.com>
+Date: Sat, 19 Dec 2026 13:57:31 +0200
+Subject: [PATCH] AP MLD: Ignore (Re)Association Request frame MLE from non-ML
+ STAs
+
+hostapd_process_ml_assoc_req() already checked that the MLD MAC address
+indicated in the (Re)Association Request frame MLE matches the one from
+an earlier authentication, but this check is not sufficient to catch the
+case where all zeros address is in the unused data structure. Handle
+this corner case by explicitly checking that the STA has been marked to
+be a non-AP MLD before accepting MLE information during association.
+
+This avoids unexpected behavior from cases where a STA entry that is not
+marked as a non-AP MLD might have partial ML information stored into it
+and might have impact to other links based on whaever information about
+claimed partners links was parsed from the MLE.
+
+Fixes: 5f5db9366cde ("AP: MLO: Process Multi-Link element from (Re)Association Request frame")
+Signed-off-by: Jouni Malinen <jouni.malinen@oss.qualcomm.com>
+(cherry picked from commit f47c4864958cd995e33724b3017a963b0945e0d1)
+
+CVE: CVE-2026-156774
+Upstream-Status: Backport [https://git.w1.fi/cgit/hostap/commit/?id=f47c4864958cd995e33724b3017a963b0945e0d1]
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/ap/ieee802_11_eht.c | 7 +++++++
+ 1 file changed, 7 insertions(+)
+
+diff --git a/src/ap/ieee802_11_eht.c b/src/ap/ieee802_11_eht.c
+index 067ad4a08..91112400f 100644
+--- a/src/ap/ieee802_11_eht.c
++++ b/src/ap/ieee802_11_eht.c
+@@ -1291,6 +1291,13 @@ u16 hostapd_process_ml_assoc_req(struct hostapd_data *hapd,
+ 	const u8 *ml_end;
+ 	u8 saved_peer_addr[ETH_ALEN];
+ 
++	if (!ap_sta_is_mld(hapd, sta)) {
++		if (elems->basic_mle)
++			wpa_printf(MSG_DEBUG,
++				   "MLD: Ignore (Re)Association Request frame MLE from a STA that did not include MLE in authentication");
++		return WLAN_STATUS_SUCCESS;
++	}
++
+ 	mlbuf = ieee802_11_defrag(elems->basic_mle, elems->basic_mle_len, true);
+ 	if (!mlbuf)
+ 		return WLAN_STATUS_SUCCESS;
diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156774_2.patch b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156774_2.patch
new file mode 100644
index 0000000000..921605567d
--- /dev/null
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156774_2.patch
@@ -0,0 +1,54 @@
+From bca34eb164851af870a3a88c7b40070acabd6edc Mon Sep 17 00:00:00 2001
+From: Laurenz Kruty <oss-security@proofnet.de>
+Date: Thu, 17 Dec 2026 18:41:33 +0000
+Subject: [PATCH] AP MLD: Bind VLAN on partner links only for a non-AP MLD
+
+ap_sta_bind_vlan() also bound the STA entries with the same MAC address
+on the partner links when the STA was not a non-AP MLD. Such entries
+exist for a STA that authenticated without a Basic Multi-Link element
+and then associated with one that had MLD MAC address
+00:00:00:00:00:00 and a Per-STA Profile subelement for another link:
+hostapd accepts it as a non-MLD STA, adds a STA entry on that link,
+and that entry shares the RSN state machine of the STA.
+
+Binding that entry called wpa_auth_sta_set_vlan() with the
+authenticator of the other link. Since the state machine was not set
+up for a non-AP MLD, it was moved to the group of that authenticator.
+If no 4-way handshake had used that group since the link was started,
+the start of the STA's 4-way handshake then initialized a new GMK and
+new group keys in that group and configured them as the transmit keys
+of the STA's own link. The STAs associated on that link could no longer
+decrypt group-addressed frames from the AP.
+
+Return early for a STA that is not a non-AP MLD. This does not change
+the acceptance of such an Association Request frame. ap_sta_set_vlan()
+has the same loop; it changes only the VLAN assignment of the other
+entry, not its RSN group, and is not changed.
+
+Fixes: db4908d1c5d6 ("VLAN: Group state machine data creation for partner AP MLD links")
+Assisted-by: Claude:claude-mythos-5-2
+Signed-off-by: Laurenz Kruty <oss-security@proofnet.de>
+(cherry picked from commit dd843295459af100168309af46bfda6646f568fe)
+
+CVE: CVE-2026-156774
+Upstream-Status: Backport [https://git.w1.fi/cgit/hostap/commit/?id=dd843295459af100168309af46bfda6646f568fe]
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/ap/sta_info.c | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/src/ap/sta_info.c b/src/ap/sta_info.c
+index f49d1891b..782e7fc78 100644
+--- a/src/ap/sta_info.c
++++ b/src/ap/sta_info.c
+@@ -1559,6 +1559,9 @@ int ap_sta_bind_vlan(struct hostapd_data *hapd, struct sta_info *sta)
+ 	if (ret)
+ 		return ret;
+ #ifdef CONFIG_IEEE80211BE
++	if (!ap_sta_is_mld(hapd, sta))
++		return 0;
++
+ 	for (i = 0; interfaces && i < interfaces->count; i++) {
+ 		struct sta_info *tmp_sta;
+ 		struct hostapd_data *tmp_hapd = interfaces->iface[i]->bss[0];
diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
index d94f736331..4146badb9d 100644
--- a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
@@ -17,6 +17,8 @@ SRC_URI = " \
     file://CVE-2026-156771.patch \
     file://CVE-2026-156773_1.patch \
     file://CVE-2026-156773_2.patch \
+    file://CVE-2026-156774_1.patch \
+    file://CVE-2026-156774_2.patch \
 "
 SRC_URI[sha256sum] = "f5288647328d761c618929a5b3f012ab534bbaaff597975f4f53332126e31f44"
 
