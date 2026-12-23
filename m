Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3889.1797998867349951976
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:07:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=or7noFHt;
 spf=pass (domain: gmail.com, ip: 209.85.214.175, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f7470ce351so14015665ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998867; x=1798603667; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UZyuIVTXfyyKYHjuh3H7/nTpa6X5PxbrdqlRhjL6ICU=;
        b=or7noFHtDUzcnvGBJ6o4C5/3N5GNT5BmNCl9eg3NXDSnyP16D7pfliOGUnXHyTzGl4
         ZHsHvH6ZVepaYT6OnIjwARVNzSWbH7UOgaVS41cAPQLJqaAuiLKqhnmbv5kPDNX34hh8
         I91xAeLMeVtBNDFv6M0sVJhBIlWZJm0F8c6aWrzUF5ry9QFDj0KEEN3FICHECWZRZ2cu
         Sc5zBwNTWnBpTEtDy7B0+YvFWapI0Dn6FfBj6ZENDXuqGxibA6G14KkFBfVvoyVXnueM
         6uUBs7eDY+C5JAkhDj8aw8BDsYMa3ZMpI4rZJLwdcyTol8qvbm81kwS5t4RwwnUbCvJ4
         MrLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998867; x=1798603667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UZyuIVTXfyyKYHjuh3H7/nTpa6X5PxbrdqlRhjL6ICU=;
        b=cMd66rVZE1sItWqd5UWJRmb0N/r7J3RjzYobsOrD2IRC24onchRxp81KtFfd7To4k6
         zYE0UM6nDePBkHbVmqklSWe9xmbb6gbIqTmBrQrh3X/tS7+o6vXf3nafTyEO80gz3jd9
         Ifs1n+ZNWPZj0q2T1ccgSOKqE/UhzGj4aQKZUwiCi8QZumQYFr0FLXkcoaGtCmTBcvqd
         /yJfnsFHvWeDdFZEy/GD5B/+SzCMfcwIg48iKm5MaeLhPQqWCWTvYhB/tMrHxuHMCt2p
         WuWcAGhSf6HD7GVYCEBk5u/Yr4R80dYrI/9m+Z5SZzc8YS202gduuU/lhUkCfW04tT2j
         +vtA==
X-Gm-Message-State: AB4q+uF4UXMsJW4qq1wYJzRvnH4j62GLjV2GjeKC+4gQe+To2cooAQmd
	e6KV1eXwxhi0iaaFO4T82wlgWj2n7062ARWh7hhsUz3RLMqF3VHAZyojSlCLXw==
X-Gm-Gg: AZFdTZf7enNXiPnTG9sE/RrF0ysKPcIWlxgUncGPzobmKKXZtfxhtDuarA+2qtgga2O
	MFxE+KqBsocVi27tabwi33ROtycxskzo0JK37BD8zUJqJp7jph8h/3xi9Bo6h1v/hqDQmfK0kWd
	EAroISlgCvN5iCcLXnL5svA+AvjAZjfk5qAo4byFc+vePEmDmR0cTASVtKhPFZoBFR3L/88YjEe
	6Oj72ZqBYFeqEsgJss0hRobmJs39u6yocpj4LPfXUA/B7TR8YilcS3sIC4zGo+tWetSeAkH3lnQ
	zp9ge/5M+6RQCKy5Qt28Crp3buMYT12Qk2iv6DyOOxUffemxIzW5fkStdxQ9KXlFl7Mp7K5ZLdr
	aAc5WFsyy1slldTqnwo7273UUsWdON09oT8MLQiEqMbPS0JPgzVjnLKphONMwMz60amdvXIVIKO
	Qoph0XmjvlVQfCIUQUFzgueF4IKdkgc/HbY4/YuV3sAQVakddEIshP93Z/Fg3zghkTOZ5K+CKHC
	G6cuUkgTesmsl/7cDtpjoDq05R0pbce5cEbjGWVgtO/AXtmSSLqRNrDdJiO7lVLYpywQwPfw6E8
	h4dKQ6+NsNNWCmtLjz4CgpOinrbboo3MuX3ov51PmTFAcT6H0quDP23f/gmEo1kOn+4+qMHS+S3
	0RkmSEV+fwkyp83uABXtbxkkZNMdFvsIeDMSjCr6GeQW8BQ==
X-Received: by 2002:a17:902:e805:b0:2f7:4352:8b91 with SMTP id d9443c01a7336-2f77238f322mr41185235ad.52.1797998866526;
        Tue, 22 Dec 2026 20:07:46 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:07:45 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 2/39] hostapd: patch CVE-2026-151535
Date: Wed, 23 Dec 2026 17:06:56 +1300
Message-ID: <20261223040733.814184-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:07:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134895
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-151535

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../hostapd/hostapd/CVE-2026-151535_1.patch   | 69 +++++++++++++++++++
 .../hostapd/hostapd/CVE-2026-151535_2.patch   | 55 +++++++++++++++
 .../hostapd/hostapd_2.12.2.bb                 |  2 +
 3 files changed, 126 insertions(+)
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-151535_1.patch
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-151535_2.patch

diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-151535_1.patch b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-151535_1.patch
new file mode 100644
index 0000000000..ed183927b7
--- /dev/null
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-151535_1.patch
@@ -0,0 +1,69 @@
+From 4e144e113679ed2e5e11e917c2d8acc517790883 Mon Sep 17 00:00:00 2001
+From: Laurenz Kruty <oss@proofnet.de>
+Date: Fri, 11 Dec 2026 15:44:39 +0000
+Subject: [PATCH] RSN: Verify EAPOL-Key frame length against the MIC length in
+ use
+
+wpa_receive() validates the length of a received EAPOL-Key frame with
+the Key MIC length derived from sm->hash_alg and sm->pmk_len.
+wpa_verify_key_mic() uses the Key MIC length derived from the hash
+algorithm of the PTK that is being verified and reads, clears, and
+writes that many octets starting from the Key MIC field without checking
+that the frame is long enough for this.
+
+These two lengths could differ when the state machine was reused:
+
+sm->hash_alg could be from a previous association of the same STA. With
+OWE group 19 followed by group 20 or 21, with SAE-EXT-KEY using the same
+groups, or with SAE followed by SAE-EXT-KEY using group 20 or 21, a 100
+octet EAPOL-Key msg 2/4 passed the checks in wpa_receive() and
+wpa_verify_key_mic() then accessed up to 13 octets beyond the end of the
+heap buffer that holds the frame. With OWE, this did not need knowledge
+of any credentials.
+
+sm->pmk_len is cleared only when the STA is deauthenticated or
+disassociated and is not updated when the STA comes back using FT
+protocol. With FT-SAE-EXT-KEY using group 20 or 21 followed by FT
+protocol with a PMK-R1 from a key hierarchy that used group 19, for a
+STA that is authorized with PMF, wpa_receive() used the Key MIC length
+of the PMK-R1 (16 octets) and wpa_verify_key_mic() the one of the old
+PMK. A 99 octet EAPOL-Key Request frame then resulted in an access of
+up to 14 octets beyond the end of the received frame.
+
+Reject the frame in wpa_verify_key_mic() if it is too short for the Key
+MIC length that is used there. The added mic_len > sizeof(mic) condition
+rejects a Key MIC length that does not fit the local buffer; this cannot
+happen with the currently defined AKMs.
+
+This does not correct sm->pmk_len in the FT case; EAPOL-Key frames are
+still validated with the wrong Key MIC length there, but without access
+beyond the frame.
+
+Fixes: 0f5003419fba ("RSN: More robust hash algorithm determination for EAPOL-Key MIC")
+Fixes: 20f040e980bf ("FT: Populate hash algorithm in wpa_sm after roam")
+Assisted-by: Claude:claude-mythos-5-2
+Signed-off-by: Laurenz Kruty <oss@proofnet.de>
+(cherry picked from commit 7da34adc7607970bbf8259c66a9888837b037b34)
+
+CVE: CVE-2026-151535
+Upstream-Status: Backport [https://git.w1.fi/cgit/hostap/commit/?id=7da34adc7607970bbf8259c66a9888837b037b34]
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/ap/wpa_auth.c | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/src/ap/wpa_auth.c b/src/ap/wpa_auth.c
+index 7df13e76c..b5cf4c42c 100644
+--- a/src/ap/wpa_auth.c
++++ b/src/ap/wpa_auth.c
+@@ -2431,7 +2431,8 @@ static int wpa_verify_key_mic(int akmp, size_t pmk_len, struct wpa_ptk *PTK,
+ 	u8 mic[WPA_EAPOL_KEY_MIC_MAX_LEN], *mic_pos;
+ 	size_t mic_len = wpa_mic_len(akmp, pmk_len, PTK->hash_alg);
+ 
+-	if (data_len < sizeof(*hdr) + sizeof(*key))
++	if (mic_len > sizeof(mic) ||
++	    data_len < sizeof(*hdr) + sizeof(*key) + mic_len)
+ 		return -1;
+ 
+ 	hdr = (struct ieee802_1x_hdr *) data;
diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-151535_2.patch b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-151535_2.patch
new file mode 100644
index 0000000000..cd7dd3ba2e
--- /dev/null
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-151535_2.patch
@@ -0,0 +1,55 @@
+From ba1edbc01d9759339131a0d1cd398b4c70d4fd24 Mon Sep 17 00:00:00 2001
+From: Laurenz Kruty <oss@proofnet.de>
+Date: Fri, 11 Dec 2026 15:44:40 +0000
+Subject: [PATCH] RSN: Clear EAPOL-Key hash algorithm when removing the PTK
+
+The Authenticator stores the hash algorithm for EAPOL-Key frames in
+sm->hash_alg when the PTK is derived (for SAE-EXT-KEY already when the
+state machine is created), but this was not cleared when the PTK was
+removed. When a STA associated again and its state machine was
+reused, the Key MIC length for EAPOL-Key frames was determined based on
+the previous association until EAPOL-Key msg 2/4 had been verified. If
+the new PMK had different length (e.g., another OWE or SAE-EXT-KEY
+group, or SAE-EXT-KEY after SAE), EAPOL-Key msg 1/4 was sent with a Key
+MIC field of incorrect length, received frames were validated against
+that length, and the 4-way handshake failed.
+
+Clear sm->hash_alg when the PTK is removed in wpa_auth_sm_event() like
+the Supplicant does in wpa_sm_notify_assoc(). The Key MIC length is then
+determined based on the length of the new PMK until the new PTK has been
+derived.
+
+This applies to all the events for which wpa_auth_sm_event() removes the
+PTK, i.e., also to deauthentication, disassociation, and
+reauthentication including EAP reauthentication. It does not change FT
+protocol (WPA_ASSOC_FT is handled before this) or PTK rekeying that is
+started without a new authentication. As a consequence, the value set
+by wpa_auth_set_hash_alg_sae_ext_key() while processing the association
+is cleared again by WPA_ASSOC; the Key MIC length is the same since
+rsn_mic_len_hash() falls back to half of the PMK length.
+
+Fixes: 0f5003419fba ("RSN: More robust hash algorithm determination for EAPOL-Key MIC")
+Assisted-by: Claude:claude-mythos-5-2
+Signed-off-by: Laurenz Kruty <oss@proofnet.de>
+(cherry picked from commit 09891aa1c512215547c5ec5eafa896c486fdb171)
+
+CVE: CVE-2026-151535
+Upstream-Status: Backport [https://git.w1.fi/cgit/hostap/commit/?id=09891aa1c512215547c5ec5eafa896c486fdb171]
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/ap/wpa_auth.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/ap/wpa_auth.c b/src/ap/wpa_auth.c
+index b5cf4c42c..0077ac9d0 100644
+--- a/src/ap/wpa_auth.c
++++ b/src/ap/wpa_auth.c
+@@ -2625,6 +2625,7 @@ int wpa_auth_sm_event(struct wpa_state_machine *sm, enum wpa_event event)
+ 	if (remove_ptk) {
+ 		sm->PTK_valid = false;
+ 		os_memset(&sm->PTK, 0, sizeof(sm->PTK));
++		sm->hash_alg = RSN_HASH_NOT_SPECIFIED;
+ 
+ 		if (event != WPA_REAUTH_EAPOL)
+ 			wpa_remove_ptk(sm);
diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
index 573fb8df92..8d2719f738 100644
--- a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
@@ -11,6 +11,8 @@ SRC_URI = " \
     file://defconfig \
     file://init \
     file://hostapd.service \
+    file://CVE-2026-151535_1.patch \
+    file://CVE-2026-151535_2.patch \
 "
 SRC_URI[sha256sum] = "f5288647328d761c618929a5b3f012ab534bbaaff597975f4f53332126e31f44"
 
