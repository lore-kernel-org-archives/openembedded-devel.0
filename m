Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4059.1797999959135950988
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:25:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ayHluJpC;
 spf=pass (domain: gmail.com, ip: 209.85.214.174, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f59c999af7so11591465ad.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797999958; x=1798604758; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sYJE5M6T6NhN7Y77qGxoHlAYojM9WdOtcypBMgZjF6w=;
        b=ayHluJpCSrdzGWPdDZiR2fYxHoBrS3cpO1gcodKc/RDnLHUyunjILGGlaQ+sZ4cNiS
         qly1t/UKchCe4/mryXDpkf2mbBqu3UD+lfdwv146YkFmW2uORig1//S3EXfp2HHaojBm
         vFbJaJaUj7dJo3d8XYGXzuOr9ZKelhg1xqkJ7q/sWEVfTfhEBm3roF+bTgfGsE1MFQPX
         DBrvs6skyJzVL1FQH/TK00Ukk8AnbiCwgZC8rEi6kEZgG8RTq8a+lpEw2IJjtHXr5SZX
         cis5+WwqLBRBIwknwiUW+z3DwKJP9R3BAdgJ+TehXEQwqX9nByCGuRo5+5gK5sxlP0RJ
         mqyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797999958; x=1798604758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sYJE5M6T6NhN7Y77qGxoHlAYojM9WdOtcypBMgZjF6w=;
        b=wRNLZJTcNEQUuOyeH3eW6abQVwWtM2IGHHm3knkuhki5w5vL9PHT5ykINSGZQbQCL+
         822aggwzoJEjgQQtUWcUERYMR8nWIm9C243H0ZO6IVOPUNv7ofdvZWz7bBVs/T5BTdO8
         eDCAD9TBmi6+5XivPzAkpBI5iE0x0Vug0tNpWIssNqxL+MR28/DwKOcY2VSwLMRbMTMv
         Mp1ZVMEapjNJPnt/I2IpEY+oWLovqy+vC4nDVMRtFhIA2SNg1jm+OCmwpZNLDJLgrl/c
         J0J1a6lz6qQl4yvqNqv0fkv1oeV2U7KSrp2Mglln3vyILRpJlq2uXC92ma4BR0nO+jcC
         8y4g==
X-Gm-Message-State: AB4q+uHgrmM9Iz+BIBC6jQRoWjwgfgIS+XgtfIXezJJyihvSlGrROAlN
	bNEksqAskiNWAJ0Dt28cIesCH9MxDq+qb4zJEadee1hZrRi1RiDhVt5NKOaU6w==
X-Gm-Gg: AZFdTZf4Ib0Ijtn7CdPyvtPOxNgNzIrEKiTqteND/xFO8wrOPZfARWtAOulkIje9y8G
	n0TXUtrgzlJTfqToMsbpw0CwYTqdJldhp3pRdriI3i8XjxYcroq2QYxeUNvtSI43TlUQgjArvD/
	SfDlXBC2FT8fMFUU278WdN5+Y2dX3rHqIm+J179zPVqgLLV/6YQyiJh90K9grriFzGvMHIU2Vfh
	Zg4L2/ojaqP0ZHsompp9EwHASRgLIuXraeI++bV18IcLDjxoO3NiW1LFS0GYwJGLk2EbUQ5jthO
	kWf+XzG6RwJGhb6P9DEHoirj433FgFt8h5Y7K1O8ljZuY+4pvEBeK0i3ObW1OvhugxZ95+i6HsQ
	LAvDK5EMeDZ7cTBTNxSqCxuIwKLiUu2CQPacYB5L8GeQmWPZDnl3pR8P56WRynhQEyNyqDsHIPy
	sqsq/eUIvsf+EjYTT5+cTc9lHTBw1SgJFUQN0QdFZ4LQNfksqhMtW+pWbZc3r8PEPKCDpvqI3vy
	SDGwGcJZa/lIWLe+9ZLFHgbNDvCKVY/eiSWghANR80T/zjv33dynsxUnVmKjPXao9PzM2g4xsUj
	N+WkZ1ppkSDvpyRStZtbnskir8GjhqzE9+6ysMeIhxLzakFHI0dkrSY9rKuou3qPhYKUXts692d
	rnSRt0OpBBSEQ/2tpfzjqU9Tb+HpRfDf0a7Sk5mb2wgQhLg==
X-Received: by 2002:a17:902:d484:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f7723344d3mr38099735ad.43.1797999958493;
        Tue, 22 Dec 2026 20:25:58 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm50843245ad.64.2026.12.22.20.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:25:57 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 3/10] hostapd: patch CVE-2026-156771
Date: Wed, 23 Dec 2026 17:25:37 +1300
Message-ID: <20261223042544.906635-3-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
References: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:26:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134935
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-156771

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../hostapd/hostapd/CVE-2026-156771.patch     | 77 +++++++++++++++++++
 .../hostapd/hostapd_2.12.2.bb                 |  1 +
 2 files changed, 78 insertions(+)
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156771.patch

diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156771.patch b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156771.patch
new file mode 100644
index 0000000000..7c672bc620
--- /dev/null
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156771.patch
@@ -0,0 +1,77 @@
+From 137515ee877720ab02cc984dcd5634a8717111b2 Mon Sep 17 00:00:00 2001
+From: Laurenz Kruty <oss-security@proofnet.de>
+Date: Fri, 11 Dec 2026 16:32:37 +0000
+Subject: [PATCH] FT: Set EAPOL-Key hash algorithm in the PTK for
+ FT-SAE-EXT-KEY
+
+wpa_pmk_r1_to_ptk() did not set ptk->hash_alg unlike wpa_pmk_to_ptk(),
+pasn_pmk_to_ptk(), and pqc_pmk_to_ptk(). For FT-SAE-EXT-KEY, the
+EAPOL-Key MIC length is determined based on that hash algorithm and
+wpa_mic_len() falls back to half of the PMK length if the algorithm is
+not set.
+
+The Authenticator on the target AP of FT protocol does not have a PMK
+for the STA (sm->pmk_len is 0; only the PMK-R1 is available), so
+wpa_verify_key_mic() used Key MIC length 0 with a PTK derived from the
+PMK-R1 and accepted any value in the Key MIC field. wpa_receive() itself
+used the length from sm->hash_alg, so the frame was parsed correctly and
+then processed as if its MIC had been verified. hostapd does not require
+EAPOL-Key frames from an associated STA to be encrypted, so after FT
+protocol with FT-SAE-EXT-KEY, EAPOL-Key frames without a valid MIC were
+accepted from any device that used the MAC address of the STA.
+
+In addition, PTK rekeying after FT protocol failed: sm->hash_alg was
+replaced with the unset value from the new PTK, so EAPOL-Key msg 3/4 was
+built for Key MIC length 0 and the 4-way handshake could not be
+completed.
+
+Set ptk->hash_alg in wpa_pmk_r1_to_ptk() for FT-SAE-EXT-KEY based on the
+hash algorithm that was used for deriving the PTK. The same function is
+used by the Supplicant and wlantest, so their copy of the PTK has the
+value set as well.
+
+sm->hash_alg now remains set in the Authenticator after the 4-way
+handshake of an FT initial mobility domain association. A new
+association that reuses the state machine relies on commit 09891aa1c512
+("RSN: Clear EAPOL-Key hash algorithm when removing the PTK") to clear
+it.
+
+The other FT AKMs are not changed. FT-PQC-8021X also selects the Key MIC
+length based on the hash algorithm and may have the same problem after
+FT protocol; this was not tested.
+
+Fixes: 20f040e980bf ("FT: Populate hash algorithm in wpa_sm after roam")
+Assisted-by: Claude:claude-mythos-5-2
+Signed-off-by: Laurenz Kruty <oss-security@proofnet.de>
+(cherry picked from commit d3f1f292c8f85a715b18344ae09406714e626855)
+
+CVE: CVE-2026-156771
+Upstream-Status: Backport [https://git.w1.fi/cgit/hostap/commit/?id=d3f1f292c8f85a715b18344ae09406714e626855]
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/common/wpa_common.c | 11 +++++++++++
+ 1 file changed, 11 insertions(+)
+
+diff --git a/src/common/wpa_common.c b/src/common/wpa_common.c
+index 463a8d48d..ea0786212 100644
+--- a/src/common/wpa_common.c
++++ b/src/common/wpa_common.c
+@@ -2796,6 +2796,17 @@ int wpa_pmk_r1_to_ptk(const u8 *pmk_r1, size_t pmk_r1_len,
+ 		return -1;
+ 	wpa_hexdump_key(MSG_DEBUG, "FT: PTK", tmp, ptk_len);
+ 
++	/* The EAPOL-Key MIC algorithm and length for FT-SAE-EXT-KEY depend on
++	 * the hash algorithm that was used to derive the key hierarchy. */
++	if (akmp == WPA_KEY_MGMT_FT_SAE_EXT_KEY) {
++		if (key_len == SHA512_MAC_LEN)
++			ptk->hash_alg = RSN_HASH_SHA512;
++		else if (key_len == SHA384_MAC_LEN)
++			ptk->hash_alg = RSN_HASH_SHA384;
++		else
++			ptk->hash_alg = RSN_HASH_SHA256;
++	}
++
+ 	/*
+ 	 * PTKName = Truncate-128(SHA-256(PMKR1Name || "FT-PTKN" || SNonce ||
+ 	 *                                ANonce || BSSID || STA-ADDR))
diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
index b9333a926b..11c89417fc 100644
--- a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
@@ -14,6 +14,7 @@ SRC_URI = " \
     file://CVE-2026-151535_1.patch \
     file://CVE-2026-151535_2.patch \
     file://CVE-2026-156770.patch \
+    file://CVE-2026-156771.patch \
 "
 SRC_URI[sha256sum] = "f5288647328d761c618929a5b3f012ab534bbaaff597975f4f53332126e31f44"
 
