Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3891.1797998951492066597
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:09:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qwYQ04vs;
 spf=pass (domain: gmail.com, ip: 209.85.214.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f1d18fbb98so10263435ad.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998951; x=1798603751; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjgyRdv9vthr0yiIckXyRjyGTHf93nauNM8OvRbUSSs=;
        b=qwYQ04vsb8QOt5F76AoG4M86CsF9SqMrblCQyyp/g1YGULAyvP81d1LQ+YdeUr2OXT
         ScnPaxzF2RVHgTYcfijpj0mvXun0mPwdzc9B8PID22eR9z3PkT8ZFpQu/JXPfWO0UAx2
         W5WvLOkNV1XRIZ+4Nhyq8SBroHpAsNEWVLZ+SfQ8aNUmh9EFF+W+k7gV25ls7WcpOqC3
         SNAEAXtdYCdeKvzqdWVs8fqzk0MKwLkXhv7vHjcidSCT8qLVAs9IGent/HeforuLlu97
         FeLAqGKP3GoYY1qHkWVEQNE8SC1yeSlj0BoQf6mmSQte3MbFHHZpxWaTXHP0+36u4B41
         2Hkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998951; x=1798603751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjgyRdv9vthr0yiIckXyRjyGTHf93nauNM8OvRbUSSs=;
        b=mN6VxCfWJ6FeYpVmY4bDs8KYh7+Lqb9hmY5wOtQ+9S1aBNSuEw1PMybb2ZLtgQab7Z
         VtpH3nb+SNbEe38GDC0ZWnOQ5hTcUq96cGNgUHzNTr9rhew/mArCh2DNbGG9+B7MP8gB
         rWzoxEp0TJlThzfMw4R9Eg2+I2Hg2oPFoqiflCzdQvVMXWKa08ZsF/No9oinsNuyoa37
         ohixhjZ1uyKVSheNRUs/NM2sYgoXU9XbJFtqSaHnzXBkGroZpSKj3wtXFKv4ICVw25UQ
         QzCDWMsk6sfg/rgTkV2PDkrb4WugmiyrGkSqtEJ56f1DN20sVQ9MJhZrfO4wgHa1dgjh
         d96w==
X-Gm-Message-State: AB4q+uGYDJGCHGApK6iAGqhT0Z0fj2xsUPx4Fi0dh/BBKVJ/np9kHXZj
	GvzpGkRa+2VI1Hj4OzCSFyw+qe5c9CrgBFxXqHuBJUtOePnMn5K5o2ah9efRDg==
X-Gm-Gg: AZFdTZf7kWpf/pt9FCaPIM1k0nwcsVjtjO4R2QOh0y+HffOLp9huYaCe1EUoCx+a4fI
	bOZBXQkTCoNskk+0xnfpKgMph4yKLgFNajpU0JKpVwxXUS862VflL/5aaeNA628NUsF7rNLW/3H
	n5H08XYl/RTtrpm0YVY4BogkM6/t/iZ9D0u4wsONQPCAgfL3SzUqDubc0x//cuwSI3sTlIQ8yrD
	mn1kfeuBi//6Mdu1lCJ/1bwM2nJOCd7iO99C5cGnwo6YSbIOtOdkJgcjPzJHGVtrVZyA47e/+db
	vNW61+MCOZZTFmV7LiBoO5Xxxa6US9hnyBbLxVEx4k2udZo5WqzDJaBKqSxesGat/rwI5pWCqDF
	HEa+v9fSQ4T9nndQvdXriDNj0nbq6EckxBqEM5YPgFUuD24XEmsAdLHFH68/Yk95bEpDeD3LAct
	sS9mFaNTyAeOQ+VGernan4qc2tqNS50rpNYniEsn4rDApmn8sWQf21GSbRBdxoxVaf1BtLOy0F2
	krNwGvLMu/uphxgBuiQ2Jv+U5/QzvDYYW7Uhf14Bq4+rLcDbA9kDbjEF30TySbQm90VJDnbH4WL
	r6cgZA5/JuP0ETvo7AGaTAlen0ajK+dDPbdgpzZHaOilNFNXZmu3eU7TViwQuk1V6oFWWwqZalY
	4KkSklt+ARx6dB2RoQ1PNIPkYYttnPSgn2QCKMr6+CVjnGKoQ6sA1ccRq+/WlPVOQ/gM=
X-Received: by 2002:a17:902:cf04:b0:2f7:23a1:d68b with SMTP id d9443c01a7336-2f7721473a7mr35489655ad.36.1797998950838;
        Tue, 22 Dec 2026 20:09:10 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:09:10 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 31/39] hostapd: patch CVE-2026-156771
Date: Wed, 23 Dec 2026 17:07:25 +1300
Message-ID: <20261223040733.814184-31-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:09:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134924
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
index e84510c0fa..f7a6c6edfb 100644
--- a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
@@ -14,6 +14,7 @@ SRC_URI = " \
     file://CVE-2026-151535_1.patch \
     file://CVE-2026-151535_2.patch \
     file://CVE-2026-156770.patch \
+    file://CVE-2026-156771.patch \
 "
 SRC_URI[sha256sum] = "f5288647328d761c618929a5b3f012ab534bbaaff597975f4f53332126e31f44"
 
