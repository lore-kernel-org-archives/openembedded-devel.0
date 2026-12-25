Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24553.1798190931882679355
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 01:28:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zg1LxDl2;
 spf=pass (domain: gmail.com, ip: 209.85.215.178, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so2016606a12.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 01:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190931; x=1798795731; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZTVeV8iDij1P1LeeneOZlppfmfWsEOmyKuuUIFPY/KQ=;
        b=zg1LxDl2Gcj2wAeseOlv6bsER3XwDLFjairfIYtU1Xupi/yjlmBZZEFlLpj98WjAK5
         b6ZdX8fSGgemU3ayOEeOq5tVvrkxH5iK+ndfE7U7Ly9PpaN7a/rW+7uu8L8RGfS21sYk
         ISmKybuDBOluC4wyBn3w5zBehrz//X6qjZQ6JivplMjMgypRT3JYdqlcoeN1kKWqxqp4
         P1MLsoAdIU5dfi+mJAMAeZ0zyENYV75fnoEFrpIi286Upok/mK74zt5P76lwErrOij7b
         clIYTN6Vzo3Dd1g6KDzFmPr0xytzDGS50UkQZyARuCC3Ynyz14Rm0PmOphwSMC2ZdRzn
         XlPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190931; x=1798795731;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZTVeV8iDij1P1LeeneOZlppfmfWsEOmyKuuUIFPY/KQ=;
        b=o9HPvc1UJ3OFM7E0dnN0W1HLJ7yDm3zaojKS4f87U96EubNpR+aEAwtssqdJ0U6hx+
         qI3AFh9iwyAeFtnd5UZjzv4jvT16IuCtt9Qs7E8FymZ8xNU0iU1hDkurT2w/rTiLrzj7
         25DEB2LYCVLP1IJJRMo5LwN9zRNUIaiilpBlw3HfnSzrSxc7xKVottOaqApZ2Po/UD+F
         95sPrIPatTwz7/3yXA5Jiqcj7E2gPwLlyq4KRv+/bC0OB6zobK8x0OB/eHZp5WltY4Oh
         tKqy7mJGOO9OC5ExBZNP/fnrhoRZdXmWzMeOqtMbU1CHljppk96y9WsLBAjOimAk6q1p
         awiw==
X-Gm-Message-State: AB4q+uF2UKVR1fK3OIiEL/anB1ewNaJetjRZqG9vAu+f+01Yfc8hFo5O
	m2DVa83QKR1364f1LKpOMteApkBAthr5/YHbGss5SiTMnrZb2454oo0Z0/nhlg==
X-Gm-Gg: AZFdTZeIFI8Kl/QCvPnx9PhUcq5uHnax+8KEsST71ukRiXrM32XS6pzdA+o0uWfqNj3
	6ORbQ5lih3x8av0EfoJRoP3JDoHSN7gkmSUfvlAwBEl+BmM292qvnQ1g4lKlezIHX+/pbnG3ize
	v2JEKToluC7bJ5hr5ZuKzfOFMJf28V3ilfoM38Izn5OMyBi2hS2Wg36KdFtiLVk9kd+PkyGzcDD
	KlXz/3XnllIXdPu4wtPBvYhjlPSHTn4DnhJqFjz7qpKBXJgrTtKo8S3//8UH3hSDnf3ve3ZHj0g
	RBTyKJrkWjAIZLSiKxpeE6iYJm/DY2nFbFTC6KwlU9vwwjwWeHLTUbQ9n5leiZY6AoL9FSguS/S
	V1wivc6SK/BJJHeRGTFI13rL1Lz2jH91II6X0E/KxXKeFiDnLuCO3zSZe0fbFjPize4z5bxw0CN
	EqQnc2SYFqP9h/vM6OqZ7M58FW5kRN4FSpjhEcU1tC8TESdj2a9gBzio8PkmJRMci+wevzHFI+t
	yR07ZIj52LN3ukviPA5xQ3h59vHqOvEG2cPSNgPzmboNbKBWPj3HVO9+QRcPFF3GyO/FAxJhzJ7
	BF1pVEbDs/hATB10GmbiGZt7G/3G4sw0G62/HBX7jbPEX1X4yXyhWA/WjRpw2YbtKp7LA7Kv88O
	q8decvoYtGWjWQQpbQfN6+UY22qxWomrdA/jvciZpZkv7
X-Received: by 2002:a05:6a00:b603:b0:8f2:283b:4e80 with SMTP id d2e1a72fcca58-8f26fc1f6a9mr7051439b3a.22.1798190931121;
        Fri, 25 Dec 2026 01:28:51 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm14563927b3a.49.2026.12.25.01.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:28:50 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 1/12] wireshark: upgrade 4.6.9 -> 4.6.10
Date: Fri, 25 Dec 2026 22:28:31 +1300
Message-ID: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 09:28:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135023
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security fix release: fixes 39 vulnerabilities (wnpa-sec-2026-111 to
wnpa-sec-2026-149, CVE-2026-130434..CVE-2026-130469), mostly crashes,
infinite loops and memory leaks in many protocol dissectors (RTSE,
NBAP, Kafka, TLS, SDP, PROFINET, ...) and file parsers (ERF, Ascend,
Android Logcat, K12xx), plus iLBC/AMR codec crashes. Also fixes the
LoRaWAN decryption ZDI-CAN-32851 issue and assorted dissector bugs.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 628b7976f16720056f7ca03333ef4bebdf2f81de)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../wireshark/{wireshark_4.6.9.bb => wireshark_4.6.10.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/wireshark/{wireshark_4.6.9.bb => wireshark_4.6.10.bb} (97%)

diff --git a/meta-networking/recipes-support/wireshark/wireshark_4.6.9.bb b/meta-networking/recipes-support/wireshark/wireshark_4.6.10.bb
similarity index 97%
rename from meta-networking/recipes-support/wireshark/wireshark_4.6.9.bb
rename to meta-networking/recipes-support/wireshark/wireshark_4.6.10.bb
index 1a10eb08e8..99ab82a7af 100644
--- a/meta-networking/recipes-support/wireshark/wireshark_4.6.9.bb
+++ b/meta-networking/recipes-support/wireshark/wireshark_4.6.10.bb
@@ -31,7 +31,7 @@ SRC_URI:append:class-native = " file://0001-don-t-look-for-iconv.h-for-native-bu
 
 UPSTREAM_CHECK_URI = "https://1.as.dl.wireshark.org/src/all-versions"
 
-SRC_URI[sha256sum] = "d062d416a1ab3a49975aafe3a671c882dde0562ccd71b078808ceb59d465fc0f"
+SRC_URI[sha256sum] = "268f41bdf8acee561b670217cf6ea74cf9e779477543e59f92f1cd00294a03dd"
 
 PE = "1"
 
