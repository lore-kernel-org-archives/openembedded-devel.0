Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10278.1797657088959718981
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Yq9fUDWP;
 spf=pass (domain: gmail.com, ip: 74.125.82.46, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2255015c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657088; x=1798261888; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pl+8PMekMfOpxz5j+87MoTJq/Vi7+T0x/bFRCTw9k8Q=;
        b=Yq9fUDWP/x2Ip+3kU5flgebVgJJUIfGkzsTz9fW7Zeg8sbvhNIs0jssHZ5TzRtlcFM
         ecaBD7jFTZh3UdqMQ4Es38sQNGwKqh6Vv+iICJftmlw7i/mdkPRCcOufKtoHAB1K87Kk
         xmxgAq+bB1ExAAHqcsrD6820XMJD98wu0tFZLxujYwZV5raYzfWHSBGUufVWJ01VvWJf
         Z2/D8mRBfOZZX5IhKSpdA1lrt5Ij9XWLD+xF6ojdTtMY6juEbNLYIO+bvUmM9Th/rzfq
         ItpNINkT9Dvkil1QgPi8sAvLcalsr8w4l2yMjp6nJFyLrlGv/XNKiI0qmcJuKiwPfwhu
         h+Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657088; x=1798261888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pl+8PMekMfOpxz5j+87MoTJq/Vi7+T0x/bFRCTw9k8Q=;
        b=qjRQAQyjj3PuDs/xJ/Y9nU/0uKJRebw3jWeU6XZFkga0kEm2VVLC2Ye6JfyYAynVMm
         pIiewbdtxp55ApskP81HChGWKphILAzmTuTen1dlVMfZQcB/KvswfEd1Ov6S9sPPLKzf
         mtXy9N20sTc5X3eOfeaI7YGKRQ/YW0McsAqpmIYKB9LjyUjIBCyVVsOFMmSZhqi6bYeh
         OvhKnw3dgw2mHbf3Z46Zo0FeiWhZRxC3PNyAGYdb/ZpIfX+QjcaTi4Gv+SXHxeo5MBW9
         n33jWUCYWNsOHOpLGG+zlBm6/6TafcqvM/P2L+CYrzs65SggJUcbsBrHSKrxvhFCybDU
         P5Ig==
X-Gm-Message-State: AB4q+uHykNSznrv5Fgft3S+Z0n1ctCfv/4DMdna9yDBP23KjGvLUS0Sh
	BqH4LsWquPz4OZhMgoqEaweQONno6ulMeAA3quA2bqyCb95GSbHoKLtpoeIaOUbUoRg=
X-Gm-Gg: AZFdTZfcSfDd3pmc/tD2FI5hIo4nCwuRG8rayhduSya9Us+ktWosFq68AABg5+1D6yy
	uxW7jkY3gVKbDBrUoLcjrdIMhZ90Pvk942TiAk0rLB5IAKkDWgwYSL7+m5cQ9wrtBN7DBKZCg29
	gfiZbT5k1k23Pv1sNDiMvF2wBETY7QoBlJF1sim4xQhzCTZm0nwH3qyGCKEjNK/iEoYqElY/D+I
	NJfCGtn/WU4d2bPS3tp5Z68dbhCjIgznLhNbJ5+qi0mjUH9iqdvBQIxwBD1inTTjQSnXDLBldIQ
	D41EydKbsRDrHN+qY9s6Ppurg+fOCMRAcJNZfjRteYxJORT7KEmiQgcFT55H2zqaujHj8/diLKm
	CLjpBXXlYaVPtsaa85ulM0IKbmJ+cxJCKw05vYGeV+F7bOMnnnGa12qBuLj/GLabR5C8WITX4KF
	54uRjo5jp0fTFy5zBa8u0UGqtcd/P4BLWVpm1KjD81gtrOZaP4gPdJFbNDwMnJ2OMsLfF1Hz51V
	MROrZMFaAN7Snevps3j1WOysb7jg7moBEKOEg2JRDtPyJeopT4WxbckxMvqu9ahPY+EqLLX0V4D
	d0lH6WRbV/QJAkrHDsNMABszqCLPQyNwogYKhMZciFMIQEZqIBtVbXTUWE5g22IhLjsN16qsUQa
	pMUErUyQRxYb/EGbNp4sBPet/RfvjiBerw9w77IoChyTrDNkotmVwOTs1Qxz5f5lx45VW6cZSmw
	ZiYBi+cBvNwrCyZV/CCZiCYMl7bsBNjWjsJwwlhKxzCX/RfcmYZ722PtfGEmkTk63mdIJJjKZ2W
	HZDGWR/iP8/66KT30/yB+kIMl6D0CFmbKH1KpGwhTJxPRvIQFVIrZ4JYA9uNu4RXd/RoL0tLGnE
	FWNsKsxyNGnCjxJit+8QQZ+hog==
X-Received: by 2002:a05:701a:cc55:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c1be142eb2mr455994c88.1.1797657088331;
        Fri, 18 Dec 2026 21:11:28 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm2692989c88.7.2026.12.18.21.11.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:27 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 8/9] miniupnpd: Upgrade 2.3.13 -> 2.3.14
Date: Fri, 18 Dec 2026 21:11:17 -0800
Message-ID: <20261219051118.75060-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
References: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134652
Content-Type: text/plain; charset="utf-8"

- Fix a buffer overread in SetDefaultConnectionService when built with
  UPNP_STRICT.
- linux: clamp the reported bitrate to 4294967295 bits/s.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../miniupnpd/{miniupnpd_2.3.13.bb => miniupnpd_2.3.14.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/miniupnpd/{miniupnpd_2.3.13.bb => miniupnpd_2.3.14.bb} (95%)

diff --git a/meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.13.bb b/meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.14.bb
similarity index 95%
rename from meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.13.bb
rename to meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.14.bb
index c9b062f445..099e8f7bff 100644
--- a/meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.13.bb
+++ b/meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.14.bb
@@ -14,7 +14,7 @@ DEPENDS += "iptables net-tools util-linux libmnl libnetfilter-conntrack openssl"
 SRC_URI = "https://miniupnp.tuxfamily.org/files/download.php?file=${BP}.tar.gz;downloadfilename=${BP}.tar.gz \
            file://miniupnpd.service \
            "
-SRC_URI[sha256sum] = "59d9a9437dd2188993b40bd1c26e913930b9ff10056acd66d7293842b68250fe"
+SRC_URI[sha256sum] = "8f17c6a4ac9044dd50c7e37b402d8bcebeba00e6097bfa7912de0148b2f2d7de"
 
 UPSTREAM_CHECK_URI = "https://miniupnp.tuxfamily.org/files/"
 UPSTREAM_CHECK_REGEX = "${BPN}-(?P<pver>\d+(\.\d+)+)\.tar"
