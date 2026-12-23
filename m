Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3893.1797998956262526739
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:09:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uGbVVIN/;
 spf=pass (domain: gmail.com, ip: 209.85.214.175, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f402a5e13bso9554685ad.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998956; x=1798603756; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pFNJTKtW38N2GvxVwzyroxcXqiohKUMMQjEREglSC+w=;
        b=uGbVVIN/SDVXd2HZYCENQL038Hb61rxWKUNoPR+pQzJzJX2CYh2Tt5Xpp8zTjgRIEC
         n7fZ3FDiNTIq1FybtkvrZt79AOg+VnrH0Eu0GgWpveIPesXf5t1zkYHraZSNOK7vj3HA
         Ysk793AKQZ2HKIwseZELoYZmYEHElJW2zsAz3i1RZHUH4BFPyEUs6TAi4OD4jAmdFL2R
         OMJuhPaKHPV4mXZZ7W4EBi/9Cg9wcCZFF0ktTtO0qesKJ1paeWyghtsTFbo947NgS/oy
         NUUrYcQwV0WwE3WrEgSx63t07u28aP9PWz2X/XpVAj24eO+lt3OpCm/23iemF7d/WGBk
         WaVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998956; x=1798603756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pFNJTKtW38N2GvxVwzyroxcXqiohKUMMQjEREglSC+w=;
        b=VJuvzdECAz0/kUF866JgIsCdfmkCoACIC14vtkUQBdf4FIAWjxRuWkT2AbkM8fStbY
         NY+mf47nAW8yvtj/6Lthisp7mrzdy9C379JqbmW9J3JMbMY/z5BpCOJ29ILdhPYdSuMT
         oqVTw4nXoXDAlGCldcfe0Ps3Q7R5DR2qyv9U+KU9k+w0ZaVM12EGphiBvB9HLHmmfTva
         m7bzjt608PELMpAFMfbvWIjnTbPpdxM+CDmHRIkPnkrWl6QGpZhsfjVO5mykph/BKDFU
         BLpf7gfXyA09R660y+ZCbEJNTMaIEUlCz5325UNchHYIITcZ/Q8UmTtOVhgRWpZgT1VM
         yn1w==
X-Gm-Message-State: AB4q+uHDDR8irBau9q6IT6KDEF08WHTOdshkrDTaix4a6s17s/QN/SlO
	eYVYgo61MQvIgBtkFLasjRYUyLWczRKVYWQWezCnjny8lkyCnWN0TGVj0UPTiQ==
X-Gm-Gg: AZFdTZdAIl+O7FNP4Kpb6IKxY65GZNFxsiY7FJw3dTuzSgAUQt1atukaAfyd9Ohd8bb
	mPo7N0fS3tISvu3qx+tk+Um9hRaKHbDxF2NoAZ5QaLXvXolinSd57mdPFmMjjr8LQGQlkCjDZMH
	sfvtBGpvTXh3zxzqrVXVOBPETkxL6fafiJzzrGxW+G/2Ci2oa7IJ+nFAw70vxApRVIM3T5ssqJw
	I4UZ/Q5k95FfXYjOuHMF0ouSJi1of6rI6DsiNkaldKtPhTcMoHbKVSrpLwx7ORxJkNvtT/hJJJX
	hGeQp4h9G+usLwebYkepLV58Y0A7yGDhK2wauoh4gt662Vu72xSfQ0oB4Sjz/6QbmiDIXEsKjil
	PWIVkZ+abuCyU0vON3n/EF40GSnb+JXuCPEwumi1mUXfnWntttsInUa8jpH0d1QC7p9m0+uju7D
	WokAcXzjaR175EdP4rjXBox24QKVhUV5mKOAtgYfzu8Ui4scpT6YK6oAWHLVDa5mOi+tAj4DAiB
	szYikI3YRDnOQouwWiYcbYcRFMt1NMgeJ+3sUCaiAmAjFxNaqrLhXzr2St3ZPSNcgFvB3HQuxdS
	oAtJDSruMU4F0sT61wuy7csXKEQSAg6sCeNIZ7nIghfjqCiaJrgQhQ1TzgsVG/bVzFX2+S4tiI/
	CeG0m3U7sx/MYxHKoSlyvBClQwOjxWxgR3fgESQcox41yQ7EOfKjU4NAZpsWQNcN05xmiQA==
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr38749555ad.43.1797998955641;
        Tue, 22 Dec 2026 20:09:15 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.09.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:09:15 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 33/39] hostapd: patch CVE-2026-156774
Date: Wed, 23 Dec 2026 17:07:27 +1300
Message-ID: <20261223040733.814184-33-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:09:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134926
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
index 451619147f..89516d2f59 100644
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
 
