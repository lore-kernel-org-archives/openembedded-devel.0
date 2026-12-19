Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17145.1797695875314363440
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:57:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nB+O1DiH;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso318549eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695875; x=1798300675; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSaInRovoeNpTsxNWt0ZEpF5IMgXqgBWKDqF8CW6KZo=;
        b=nB+O1DiH+nIfwvE770mt1cZxfVwvYjFuFRyY2h33lsAaWa0cTosXZl5l7Bsh3PCQvB
         r0LxLRIymM0F1Nk+htfneXvpAi71vmK7Y9o3M1PEzKD5QCB8t77009B/CkCIjAOFBAzf
         zNBayT13mv78KKkv6zr+mssDshDku2DU3YEQVkdMUT5R5wA0qdG+80wUCEHY1/EpT1Ra
         dTMMzrfwZX1LDN+ZWReZpidICxe/I+DX3AvtbACTvOmVzIQqeGAPgKLJKHHOYRqMpdo+
         ShhCTPhPUbmOCSKOk5TqBkTkbFf1QX2wAZaPPbGbNC/XE36VV57W1GslRzjRT/a1LXFA
         v70g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695875; x=1798300675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TSaInRovoeNpTsxNWt0ZEpF5IMgXqgBWKDqF8CW6KZo=;
        b=lYoNgteTP3okwLxfIkEbOTUxZ5FIxiMc4T+a4dUDSPcoF7PyTmIPJIAO+SxA020M9/
         VUbQn89eFSINsvI6jESBPY30JwvLq+ijgiBPg1lloFIR8aqBRCRtyDhZ4yluFCUKjNzL
         a7m8ahaQ5DxHBa7+Q3y8id2HXFa51KL/U1z8vUmm4O3YXRwywpPfnkPJLdq9v6gaiWXE
         w6pHhSI38n/SseD0PnGQ3IL5vuVqkBAkyzmd160fQX+sRQEmJo6IVirkPxkv3icw3v7h
         +/lcLlSux6WrUV9aB+rXfhhRkD8MXDXq+TxcgGSt+G7dkW3Jw2jmbp65+5cmN90+nfmM
         rGLw==
X-Gm-Message-State: AB4q+uEyWJ5q3nOdPwO0Lde4Cm0gIDiovs6kXFaXXTHcsSo4zFbrQAaf
	/kez0+/+fbwQ5G2N/vkoQOt5EPTttT7q4q6HeYsw0WWLXervJO6g+gkKC5YN91MGr0U=
X-Gm-Gg: AZFdTZc4iT92JdN6AaBBCVWHWxg0HRpgjZE5IpFvxe899Y/nShPHtoidx4l9awIDZSE
	uqtSoB4/Yudq5X9mRJrCLXyU7tq21J6MDNjqgQrr8We9IA6nmnvRP6jgvG8/iqlUj7dwRkmCdsr
	q2X3uufRzwK8Oo4HQpQsutFG1+iwbqd+/ITgULws3B5rVemzcJhWnaRjjYNnnRRM/3TJR2RSWMW
	OdThc/dkL5eMHsmS8BbucW4tfwQbfBWv9y5LXgvXgJkp750+1bcG+UzzXCCDJv48NZdt5DkJhrT
	7p5pPae+ZXWquAI4IdpuzsQ1zBUOEhwZBCIQfQI3mraV2KlT+OJ9DOnkUeRg/YlYOpw3itUHoWU
	XDvM9ZawzjrgiMb+88sLCqHMlJCw9ztw3vKa1drvPdW5bnxnLIRr7EcYuV36Fs1Cs1FX4SjRb6b
	KBqZXlJLtmQggCevOMeGl4RSnDEnyyZyXSbjVsoM54g+CXeg7PbH+kXYTK/TukMxTeSexWDdsWE
	jlaaeEWJTkwacczf+ZiCKDYCVnSZym4KLu4wNGQkYQ2dy958hdLmpIVSdDzqlwOX1F8pctOM50P
	YG3GT6MKgb5U2/mRWIPImP6YBYXHax+lLfEGnEYzLT1HxuTgHHspToVVPCTV+YXwLfjGKLHSHSF
	EGPgBz7IWabT904+fs3mOLsgm2lCpwlZAIsESRmTmh5lE5SrCQAYBy7WcId92pKhJQHnjJfD/il
	v5QzpYqGgORuNXaqPU0MlFa7p3c0RPCafwHRViZOJnRscW6HSC25EWzg2jgdQIOyQBZ6QdVDUCi
	fd8UrccgV0XnGTjQP6btAyJ3p4j+FmFj36+yooTS1rDtJK68D4rclPVIwaG1QejTZqlabsG7Vnu
	FLaQb4kv2bnNZZ6bbbHHuprk1eM=
X-Received: by 2002:a05:7301:1e8f:b0:386:b745:ac60 with SMTP id 5a478bee46e88-38a9a4dbb20mr2755443eec.18.1797695874663;
        Sat, 19 Dec 2026 07:57:54 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm7495500eec.13.2026.12.19.07.57.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:54 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 6/7] paho-mqtt-cpp: Upgrade 1.6.0 -> 1.7.0
Date: Sat, 19 Dec 2026 07:57:45 -0800
Message-ID: <20261219155746.422953-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155746.422953-1-khem.raj@oss.qualcomm.com>
References: <20261219155746.422953-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134710
Content-Type: text/plain; charset="utf-8"

Requires paho-mqtt-c >= 1.3.17 (meta-oe has 1.3.17). Behaviour changes:
- client::connect() no longer starts the consumer queue when a callback
  is set; connect() and reconnect() throw if already connected.
- The connect() listener is no longer called on automatic reconnects.
- Invalid topics/filters and over-long fields now throw mqtt::exception.
Fixes: use-after-free of WebSocket headers in copied connect_options,
leaks in mqtt::property, consumer restart use-after-free, token getter
data race, TLS ALPN over-read, topic_matcher misses.

Add UPSTREAM_CHECK_GITTAGREGEX for the vX.Y.Z release tags.

License-Update: EPL/EDL links in LICENSE updated to current https URLs (license unchanged)
AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{paho-mqtt-cpp_1.6.0.bb => paho-mqtt-cpp_1.7.0.bb}      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
 rename meta-oe/recipes-connectivity/paho-mqtt-cpp/{paho-mqtt-cpp_1.6.0.bb => paho-mqtt-cpp_1.7.0.bb} (80%)

diff --git a/meta-oe/recipes-connectivity/paho-mqtt-cpp/paho-mqtt-cpp_1.6.0.bb b/meta-oe/recipes-connectivity/paho-mqtt-cpp/paho-mqtt-cpp_1.7.0.bb
similarity index 80%
rename from meta-oe/recipes-connectivity/paho-mqtt-cpp/paho-mqtt-cpp_1.6.0.bb
rename to meta-oe/recipes-connectivity/paho-mqtt-cpp/paho-mqtt-cpp_1.7.0.bb
index 6a0b75fd2c..030ddd0c74 100644
--- a/meta-oe/recipes-connectivity/paho-mqtt-cpp/paho-mqtt-cpp_1.6.0.bb
+++ b/meta-oe/recipes-connectivity/paho-mqtt-cpp/paho-mqtt-cpp_1.7.0.bb
@@ -5,17 +5,17 @@ SECTION = "console/network"
 LICENSE = "EPL-2.0 OR LicenseRef-EDL-1.0"
 
 LIC_FILES_CHKSUM = " \
-    file://LICENSE;md5=c0fa3a632eea67f4079c54df781d1441 \
+    file://LICENSE;md5=893becaed65821436c7356d44c5c5fd3 \
     file://edl-v10;md5=3adfcc70f5aeb7a44f3f9b495aa1fbf3 \
     file://epl-v20;md5=d9fc0efef5228704e7f5b37f27192723 \
 "
 
 SRC_URI = "git://github.com/eclipse/paho.mqtt.cpp;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "c0b43a49d7b7e7b5e7009658ca22f19ac1112c83"
+SRCREV = "7bca7e0a16852d8ae819bf5bf3f0314c8c8ba6e8"
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)$"
 
 DEPENDS = "openssl paho-mqtt-c"
 
-
 inherit cmake
 
 EXTRA_OECMAKE += "-DPAHO_WITH_SSL=ON -DPAHO_BUILD_EXAMPLES=OFF"
