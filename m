Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4061.1797999962274560223
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:26:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZqXaLQAf;
 spf=pass (domain: gmail.com, ip: 209.85.214.170, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f47a86637fso9006015ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797999962; x=1798604762; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=clLdyBv8tkeye4GK9lCCmxYbfiKblpujRpKqJ66e06s=;
        b=ZqXaLQAfsQySR9hpOdTfzAeS5xrAtWE1MjifdZvmWsjxaivdUlkxCZvOX7DUsWwzCm
         4YqiLebfvadNNE8Y6pDdxr8E0JF3UG54xRX1N2KhTTteq6tiYLni0xLzoDad4+pHG7NM
         BNklGoDFS3ZDY3l+l4fZQHR7U3G/TxIMdnIrbbwEWFqHG8Ntsa/72+5xp3esfjzsJNPH
         avb3vHMnVFXVp0P97VypJ0COnn/I4HAm0wW30WPsa/3PKKj8oIF+ZEcePBHQyZY4rEZO
         p+nVNrK7TSpH02mM9VNwtOM8tjt1lRJyU+CUJbeRcwKKlbtvtSkmSzQ1ASZHviJBOQit
         KDjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797999962; x=1798604762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=clLdyBv8tkeye4GK9lCCmxYbfiKblpujRpKqJ66e06s=;
        b=tjMAqAU8MHoLuMSjKo/68ppFlgkLK6ufB+UqEuJAF2Kz2OZ/enN6egLAxPKFOVlTEU
         lHBwic2ljdMz500TdKthGbTosOZ14orhEE6JYf/bEgY3e0JFciAekNLncCm3qInxtDgT
         rppL/Mn6/nNKd3KYbTDB7G3MLdoW98kLnDJBURq2I9Bqc3WuZvFOOc6zUqtt9Pw+QOlQ
         z5GvL9k+ZXSwfHqxlspakn9lUsJQqN+fZXH4FLCcS1Kx2vxhb4l2or4IE0soGC9VVt8x
         WULcJeGlMWnB4MYu8PdkTY8RGYkBDiQs98/AYNtVX4onxfcEvYPo1bbdXSOn22lYNZjo
         Qq5g==
X-Gm-Message-State: AB4q+uFDtlKY4BWH4LdqfLqSSlnPs4BRPhmU5/B0vEBIj2b5MCVTjLOG
	X5Qo8G3XnCXuxDxMMNsWip5dT3jOAfWtC/KZaCVIYRn619KK6C1NuzkZEK3k0Q==
X-Gm-Gg: AZFdTZfnAp2xhm3DmvFwwcwpXzCJXj9Y5ZXBidkN0Za8h9Rgty0k1pZnmbnDhf8zcWy
	uvfLl0TagtZvn8glen12q64KZXubdCPcVB82yZ44hWOn0CGTQJAq61/P6JvMbELEbD1xaIM9C7Z
	6lFFi76Uv1Om2A2l+2A7EI6Tg+eU8X+jzGojVEqhrKa6oQ9/UT0hAe2OLwvRdJ6fWakdXUMLm2q
	u1UQvwAAQghqk50W/ueNJoySD6iBK5uELIitoDyw/bSRhe7LdLavH8onJaYZjJKjS38BmJIOAda
	rqNua6xfPv7Mk4qCmf4jX3RYweI08xp+L+c9rvYJYZNLZZqVe0ZaGJr7HaPgD8+sd/xWjixro5M
	GqD6E9GKa3LRuIc3G/MmEQe53AKd6zPNRybmbYi2FXSutaPzZykuuRWJ4j6uhdVtbU3/TwlRpEq
	sDLAlK2c1HC3HTnJB4BKSxv3O/4hRbkINAWUaQxZR2TWbN3EfdnRglhzTxAGHPfDS01rNy2Ucuo
	6NX6HErKo7W+oCZeSPE47xbn4Vol4wCtpCFusbTdauOeEtnX19mStCfjvgrUGzEw9bKiFS4a4lX
	Owiu3E5sHLTlOX/LtHhTHy6xGfRuKRLegrFlk+zptBIsPQY1wr0Rbg9OKd6jmyihieXREHLzsVs
	MMi01fsiQsiaCm2KfZTnVioHx2l5w+5aKlH/Zm3GnE9dX0i9n
X-Received: by 2002:a17:903:9cc:b0:2f5:4aae:126e with SMTP id d9443c01a7336-2f772325e0cmr40180015ad.32.1797999961550;
        Tue, 22 Dec 2026 20:26:01 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm50843245ad.64.2026.12.22.20.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:26:01 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 4/10] hostapd: patch CVE-2026-156773
Date: Wed, 23 Dec 2026 17:25:38 +1300
Message-ID: <20261223042544.906635-4-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
References: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:26:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134936
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-156773

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../hostapd/hostapd/CVE-2026-156773_1.patch   | 122 ++++++++++++++++
 .../hostapd/hostapd/CVE-2026-156773_2.patch   | 132 ++++++++++++++++++
 .../hostapd/hostapd_2.12.2.bb                 |   2 +
 3 files changed, 256 insertions(+)
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156773_1.patch
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156773_2.patch

diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156773_1.patch b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156773_1.patch
new file mode 100644
index 0000000000..a37eb96353
--- /dev/null
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156773_1.patch
@@ -0,0 +1,122 @@
+From 9e90e54ef05c8edcc79db4bb4295b8efb5d87fab Mon Sep 17 00:00:00 2001
+From: Laurenz Kruty <oss-security@proofnet.de>
+Date: Thu, 10 Dec 2026 20:52:50 +0000
+Subject: [PATCH] AP MLD: Select new association link only among links with a
+ STA entry
+
+When the association link was deleted with link reconfiguration,
+hostapd_link_reconf_resp_tx_status() selected the new association link
+based on mld_info.links[].valid, updated mld_assoc_link_id in all STA
+entries of the non-AP MLD, and only then looked up the STA entry for the
+new association link. links[].valid can be set for a link that does not
+have a STA entry, e.g., for a link that was rejected during ML
+association (only the status code is set for such a link).
+hostapd_validate_link_reconf_req() does not count such a link since it
+checks the status code as well, but the selection here did not. In that
+case, hostapd_ml_get_assoc_sta() returned the STA entry of the deleted
+link and the function stopped with "assoc_hapd is not updated; please
+check". mld_assoc_link_id was left pointing to a link without a STA
+entry and the deleted link was not removed.
+
+After this, hostapd_ml_get_assoc_sta() returned the STA entry it was
+called with. A second request to delete the same link, sent on that
+link, made hostapd_link_reconf_resp_tx_status() free that STA entry as a
+link STA. ap_free_sta() freed the pending request list with it. The
+function then continued to use both the STA entry, as the association
+link STA entry, and the request list (use after free).
+
+Select the new association link only from the links that have a link STA
+entry for the non-AP MLD and use that entry instead of a separate
+lookup. If no such link exists, disconnect the non-AP MLD as is already
+done when no other valid link is found. In addition, do not free a STA
+entry as a link STA if it is also the association link STA entry; call
+hostapd_notif_disassoc_mld() for the non-AP MLD instead. With the first
+change, this second check might not be reachable, and no test case
+covers it.
+
+This does not change processing when all valid links have a STA entry.
+links[].valid is still left set for a link that was rejected during ML
+association.
+
+Fixes: ea7af69a2369 ("AP MLD: Process TX status for Link Reconfiguration Response frame")
+Assisted-by: Claude:claude-mythos-5-2
+Signed-off-by: Laurenz Kruty <oss-security@proofnet.de>
+(cherry picked from commit 87eb5ef2bcd6c88d5fed91994082f8aa0103d29b)
+
+CVE: CVE-2026-156773
+Upstream-Status: Backport [https://git.w1.fi/cgit/hostap/commit/?id=87eb5ef2bcd6c88d5fed91994082f8aa0103d29b]
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/ap/ieee802_11_eht.c | 39 +++++++++++++++++++++++++--------------
+ 1 file changed, 25 insertions(+), 14 deletions(-)
+
+diff --git a/src/ap/ieee802_11_eht.c b/src/ap/ieee802_11_eht.c
+index 34e2be681..8f76dc438 100644
+--- a/src/ap/ieee802_11_eht.c
++++ b/src/ap/ieee802_11_eht.c
+@@ -1701,6 +1701,8 @@ void hostapd_link_reconf_resp_tx_status(struct hostapd_data *hapd,
+ 		if (!hostapd_sta_is_link_sta(lhapd, lsta) &&
+ 		    lsta == assoc_sta) {
+ 			struct mld_info *mld_info = &assoc_sta->mld_info;
++			struct hostapd_data *new_hapd = NULL;
++			struct sta_info *new_sta = NULL;
+ 			int i;
+ 
+ 			for (i = 0; i < MAX_NUM_MLD_LINKS; i++) {
+@@ -1709,6 +1711,16 @@ void hostapd_link_reconf_resp_tx_status(struct hostapd_data *hapd,
+ 				    req_list->links_del_ok & BIT(i)) {
+ 					continue;
+ 				}
++
++				/* The link is usable only if it has a link STA
++				 * entry for this non-AP MLD. */
++				new_hapd = hostapd_mld_get_link_bss(hapd, i);
++				if (!new_hapd)
++					continue;
++				new_sta = ap_get_sta(new_hapd, mgmt->da);
++				if (!new_sta ||
++				    !hostapd_sta_is_link_sta(new_hapd, new_sta))
++					continue;
+ 				break;
+ 			}
+ 
+@@ -1734,25 +1746,24 @@ void hostapd_link_reconf_resp_tx_status(struct hostapd_data *hapd,
+ 			assoc_sta->reconf_req = NULL;
+ 
+ 			/* assoc_sta switched */
+-			assoc_sta = hostapd_ml_get_assoc_sta(lhapd, lsta,
+-							     &assoc_hapd);
+-
+-			/* assoc_sta cannot be NULL since both AP and STA are
+-			 * MLD and new valid assoc_sta is already found */
+-			if (!assoc_sta)
+-				goto exit;
+-
+-			if (assoc_hapd == lhapd) {
+-				wpa_printf(MSG_ERROR,
+-					   "MLD: assoc_hapd is not updated; please check");
+-				goto exit;
+-			}
+-
++			assoc_sta = new_sta;
++			assoc_hapd = new_hapd;
+ 			assoc_sta->reconf_req = req_list;
+ 			wpa_reset_assoc_sm_info(assoc_sta->wpa_sm,
+ 						assoc_hapd->wpa_auth, i);
+ 		}
+ 
++		if (lsta == assoc_sta) {
++			/* No STA entry was found for the association link, so
++			 * this entry cannot be removed as a link STA. */
++			wpa_printf(MSG_INFO,
++				   "MLD: No assoc STA for " MACSTR
++				   "; disconnect STA", MAC2STR(mgmt->da));
++			hostapd_notif_disassoc_mld(assoc_hapd, assoc_sta,
++						   assoc_sta->addr);
++			return;
++		}
++
+ 		/* Free as a link STA */
+ 		wpa_msg(hapd->msg_ctx, MSG_INFO,
+ 			WPA_EVENT_LINK_STA_REMOVED "sta=" MACSTR " link_id=%u",
diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156773_2.patch b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156773_2.patch
new file mode 100644
index 0000000000..4e0dcad113
--- /dev/null
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156773_2.patch
@@ -0,0 +1,132 @@
+From 2e8b3857ee415646466ab1c5e3391178c91defcb Mon Sep 17 00:00:00 2001
+From: Laurenz Kruty <oss-security@proofnet.de>
+Date: Thu, 10 Dec 2026 20:52:50 +0000
+Subject: [PATCH] AP MLD: Clear link info when reverting a link addition
+
+hostapd_ml_process_reconf_link() marks the added link valid in mld_info
+of all STA entries of the non-AP MLD. When the link addition was
+reverted (Link Reconfiguration Response frame not acknowledged, all
+requests rejected due to a failure in building the response, or Group
+KDEs not fitting in the response), only the new link STA entry was freed
+and links[].valid remained set for a link without a STA entry.
+
+Such a link was still counted as a valid link when processing the next
+request. A new request to add the same link was dropped ("Links
+requested failed to satisfy valid links") after the link STA entry had
+already been added, and a request to delete the only remaining link was
+accepted with the stale link selected as the new association link. With
+the previous commit, the latter results in the non-AP MLD being
+disconnected.
+
+Move the code that clears the link information from the STA entries on
+link deletion into a helper function and call it also in these three
+cases. This allows the same link to be added again after a reverted
+addition. The number of affiliated links in the RSN state machine is
+still not updated in these cases (wpa_auth_set_ml_info() is not called
+before the next successful request); this is left unchanged. Only the
+case of the response frame not being acknowledged is covered by a test
+case.
+
+Fixes: 3618fc4ca7f2 ("AP MLD: Send Link Reconfiguration Response after validation")
+Fixes: ea7af69a2369 ("AP MLD: Process TX status for Link Reconfiguration Response frame")
+Fixes: 307c363964ec ("AP MLD: Remove Link STA on Group KDE length check failure")
+Assisted-by: Claude:claude-mythos-5-2
+Signed-off-by: Laurenz Kruty <oss-security@proofnet.de>
+(cherry picked from commit cc14fc7760303d7caec8702f78fadfde125a94ae)
+
+CVE: CVE-2026-156773
+Upstream-Status: Backport [https://git.w1.fi/cgit/hostap/commit/?id=cc14fc7760303d7caec8702f78fadfde125a94ae]
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/ap/ieee802_11_eht.c | 49 +++++++++++++++++++++++++++++------------
+ 1 file changed, 35 insertions(+), 14 deletions(-)
+
+diff --git a/src/ap/ieee802_11_eht.c b/src/ap/ieee802_11_eht.c
+index 8f76dc438..067ad4a08 100644
+--- a/src/ap/ieee802_11_eht.c
++++ b/src/ap/ieee802_11_eht.c
+@@ -1604,6 +1604,28 @@ void ml_deinit_link_reconf_req(struct link_reconf_req_list **req_list_ptr)
+ }
+ 
+ 
++static void hostapd_ml_clear_link_info(struct hostapd_data *hapd,
++				       const u8 *sta_addr, u8 link_id)
++{
++	struct hostapd_data *other_hapd;
++	struct sta_info *other_sta;
++
++	for_each_mld_link(other_hapd, hapd) {
++		struct mld_link_info *link;
++
++		other_sta = ap_get_sta(other_hapd, sta_addr);
++		if (!other_sta)
++			continue;
++
++		link = &other_sta->mld_info.links[link_id];
++		os_free(link->resp_sta_profile);
++		link->resp_sta_profile = NULL;
++		link->resp_sta_profile_len = 0;
++		link->valid = false;
++	}
++}
++
++
+ void hostapd_link_reconf_resp_tx_status(struct hostapd_data *hapd,
+ 					struct sta_info *sta,
+ 					const struct ieee80211_mgmt *mgmt,
+@@ -1668,6 +1690,10 @@ void hostapd_link_reconf_resp_tx_status(struct hostapd_data *hapd,
+ 
+ 			if (lsta)
+ 				ap_free_sta(lhapd, lsta);
++			if (lhapd)
++				hostapd_ml_clear_link_info(
++					lhapd, req_list->sta_mld_addr,
++					info->link_id);
+ 		}
+ 		goto exit;
+ 	}
+@@ -1769,20 +1795,7 @@ void hostapd_link_reconf_resp_tx_status(struct hostapd_data *hapd,
+ 			WPA_EVENT_LINK_STA_REMOVED "sta=" MACSTR " link_id=%u",
+ 			MAC2STR(lsta->addr), link_id);
+ 		ap_free_sta(lhapd, lsta);
+-
+-		for_each_mld_link(other_hapd, lhapd) {
+-			struct mld_link_info *link;
+-
+-			other_sta = ap_get_sta(other_hapd, mgmt->da);
+-			if (!other_sta)
+-				continue;
+-
+-			link = &other_sta->mld_info.links[link_id];
+-			os_free(link->resp_sta_profile);
+-			link->resp_sta_profile = NULL;
+-			link->resp_sta_profile_len = 0;
+-			link->valid = false;
+-		}
++		hostapd_ml_clear_link_info(lhapd, mgmt->da, link_id);
+ 		wpa_auth_set_ml_info(assoc_sta->wpa_sm,
+ 				     assoc_sta->mld_assoc_link_id,
+ 				     &assoc_sta->mld_info);
+@@ -1901,6 +1914,10 @@ hostapd_reject_all_reconf_req(struct hostapd_data *hapd, u8 *pos,
+ 
+ 			if (lsta)
+ 				ap_free_sta(lhapd, lsta);
++			if (lhapd)
++				hostapd_ml_clear_link_info(
++					lhapd, req_list->sta_mld_addr,
++					info->link_id);
+ 
+ 			info->status = WLAN_STATUS_UNSPECIFIED_FAILURE;
+ 		}
+@@ -2623,6 +2640,10 @@ hostapd_validate_link_reconf_req(struct hostapd_data *hapd,
+ 
+ 			if (lsta)
+ 				ap_free_sta(lhapd, lsta);
++			if (lhapd)
++				hostapd_ml_clear_link_info(
++					lhapd, req_list->sta_mld_addr,
++					info->link_id);
+ 		} else {
+ 			total_kde_len += link_kde_len;
+ 			links_add_ok |= BIT(info->link_id);
diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
index 11c89417fc..d94f736331 100644
--- a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
@@ -15,6 +15,8 @@ SRC_URI = " \
     file://CVE-2026-151535_2.patch \
     file://CVE-2026-156770.patch \
     file://CVE-2026-156771.patch \
+    file://CVE-2026-156773_1.patch \
+    file://CVE-2026-156773_2.patch \
 "
 SRC_URI[sha256sum] = "f5288647328d761c618929a5b3f012ab534bbaaff597975f4f53332126e31f44"
 
