Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4059.1797999953889714784
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:25:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LaSmLB5k;
 spf=pass (domain: gmail.com, ip: 209.85.214.178, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f554371927so10859085ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797999953; x=1798604753; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZOl6l2E+XCdK5jpY3+nxmJiz20N/ePW3xZptCZ6pPBU=;
        b=LaSmLB5kXnmwkQNI9FE4D5wEbHYaN6Nbmjn+zcr97jVtrQyUJacSbWgQLs3QHIMSwa
         A+5SK2rlY/zajhPNayrFR/OU4Giru53aMPWZsb1ts8vDAd1oMA6UJtbt7f26mBOxZg1P
         Syth4BMeKQEBTDydsMlJ0i23cACttcjXMmLmW8ysAwUyYa4C9ZIS0/QoBJaBPzUD18jP
         +y1ZGwbzGsq19/NYuLLdXP5ClS+dUcko2hmYBHw+u6SuCL4ZsitIgTwQUbN9gbNZOqsB
         vxv4xTyjHvKAN1X337Td9H6m30vTOg+hzFzb9u3uTGutophwN6n7GuHvTd8hmxFspRKO
         ZvCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797999953; x=1798604753;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZOl6l2E+XCdK5jpY3+nxmJiz20N/ePW3xZptCZ6pPBU=;
        b=pGOSD8JJQGgE0XgqMY7Oo1xYgB6/o8YmrDbF1q0fkKaWdoo20tjADQ7O1B4FNWMboB
         0GgUCc6JgLpXIs11YwpVFBdPuujrgvRyo5gbD+l0WerMSPhXIJbOQ2D7rvdrGkcUHxGH
         wXDbi+Ou9Hbd7MoPIY4/X6VQB4zXiaorUIMrwl9G9bXfXox8xESvX5y0XFV1jLo3sgZv
         Il5BRg8ZTJn03kbl2jl7P2iCUKUxn5fPfkco34ePSny4dJFT1g/Q8Z1h6MQBL7259dd6
         //lPBiPxD7rblWQ+z/EbMvTadUcUFpWs8mJiEI/iNCPCrp0HAGVZwC1q4sqA+1+W68jW
         hOmg==
X-Gm-Message-State: AB4q+uEQ+o3pAAwlQ82P/bVF9SfT/BV+O0xorAgf8oisnB28NAwHFUs+
	iKrbfT+Jm/cuUOMqz6jyRV/FV7WJxFH2Hwwt2jYItfbs8JZ4JKsGbxwGWrE3Aw==
X-Gm-Gg: AZFdTZeq8r9TcjjeMOhyeA+HfnpnIWDBdZgaZNBjTsjiGzrNyie9mz2Wo/lSY0RNKUV
	BA4YdCvkBE5Jdg7BIA/13im9wiTSUzjT2hojYIWgNEkxdqFKgUyc+NCe8uLtlPTmB8UJJWCFTmA
	7C8FDkuztdiL7iHzBVPQX0tjdbu44uIflJbl7Ceq4I7SNM4ry4GDacbygR7GaHpRf0UVFw1tkgk
	XP8yd6gMkk+wdKBW5YCJs0qe4dunUzjyzg6wlDpPVKYIbjvUmC/YHoroYE8ABK2iuEoesBfvYsb
	wJ4Y9o5YZzQrNCvuGQtbCA2qV7e4Bdy2SXSX9zwaZwkKmes7WkylkRyYJN0//fHU2SMkJQLsFNe
	quO58n09NhsVqnUfuNAp+nYkl8M3kbm77Vny2NdzNyLuaUhWCmKr8R264Vw/RZeCJhgQr8SVFhR
	vTZ/9DHKcKc+u28eBnU4BRQeRkGACPnWtsRAt2+cN8U+SHpg0wTwi9gzf3YeOuggKnNabSPOGhQ
	Aykptw/9zzL1K467exD6oo4CQ2nGdW+lu6FpF6bTlmfBun5J4gdPl0WEH7X3HL0fQfAVkErfSLt
	+Qf4NF/vobfObcUy0+i7oWQqj8+etiBmkL7S8zWj5+kMN09MpLg+U+IwPk8zvdRedIUgu1ahbxS
	+Vv8ugdTqQYrdPqru5GWM2diTqNx5XViZ16IVwn5QeCgVt9T6TZevmIzCH1FjY4B+2mg=
X-Received: by 2002:a17:903:32c4:b0:2f7:2bd5:6de5 with SMTP id d9443c01a7336-2f772151b6dmr26486915ad.22.1797999953154;
        Tue, 22 Dec 2026 20:25:53 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm50843245ad.64.2026.12.22.20.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:25:52 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 1/10] hostapd: patch CVE-2026-151535
Date: Wed, 23 Dec 2026 17:25:35 +1300
Message-ID: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:25:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134933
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
index d43626a318..04370a4889 100644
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
 
