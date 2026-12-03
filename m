Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11812.1796296534664104121
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qwCFxh0M;
 spf=pass (domain: gmail.com, ip: 209.85.215.181, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso8521114a12.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296534; x=1796901334; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=psl+bS08LGQl4sAfireVnYJKFEGYdrE4NncXAUtd/BU=;
        b=qwCFxh0MW5TddKYEer5JSV8GHkS4FbJAQ0zk7ieTSXZ1jWDJOJHAOQG/TLMCHSzltv
         Nm5wHAbxK3+UJBET19821PX6ljK5CwXhVmevTswu53mqbj0FLSU4JVlDdq6BR6lI7s5z
         UMT1TGfqEK8LMBJrziPWK7et/TDF5BoXFQn7ERayV7KHUqSTyNj15RNlmfWgh8ZLVyij
         M37pWBKTBDKiOxp+sb2lyljT2WERQCWdhHkJr1erxJQNLSIm1FzZB67xMQk1nMKLlXob
         Jh6k75GVGIWnvuB7EMVXL1lxBTUc9hr+svSc4iI/fZM3fh+XUIYgbxi+kxFdWGfyHlrW
         HgnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296534; x=1796901334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=psl+bS08LGQl4sAfireVnYJKFEGYdrE4NncXAUtd/BU=;
        b=0hEJ/Ekx+inmu9Z9zN5jgZcw4/bPUf0XUq/D4+2hbkL/eFiatHFtxYQV1fhkhD7HgB
         vmJ7s+Du0a5HGCqO0R5VeYWDJWL1GBmzngnXotg9peXc0sgKF4PlV4WACZ+CqE0Jv4ff
         eA+zNp0NgYVSivVigMwW+OdmvkaTgRRkau9tPKG5rphKCbCrI/3RA0b/saiAnxGiOICU
         pkrkzho6L7HUfhHo+TKXx0xZrCTfi0UhMgxOmBj0T8PLoUswTqj12XTYxUp+0BMqvHli
         IBh5z4dFuTUtKqeSZaK8CuwtAPBF25K4f5FerELh8olqkTv+glEcU4Sm992yJ1WLEOtt
         +o1A==
X-Gm-Message-State: APuU4Z+i6crAB2r0uDrFKPDN0s2ykAk0fG05o22NeEe56EN+3XjUm6OY
	eRG0VU4Lv+2acNP9VpR1JW+S36JX4hHZpmNE11Q7FKrR/2bro2rydT8L6HofjYA1
X-Gm-Gg: AZFdTZfTwqcePo1TIPJsXu5D97euzXmE26jjWgka7yLfdoTFEWBU+qkmGJw5f3S5wxF
	LuR8CCcJKh6mty74kdX234T+ZUO1pkXToqzEa0dg/W3NhVhmVsuUMY/dCLjmJ6NyCS+HwD+qqUh
	FrsGgZqx1TcQ1hBM8HsWLxRPZEQ95k8655cFUFsC5M1CbELzhOO8wQe4BS6H4P3E1LJ1iG7WScI
	PVAbZcpKc8/58D5hOIhcSHWFw+iotYe8KPDemJ9lQa0QmTXZO4j6ZJ62ua3kWGhj+BSeMoXB/Z+
	K3PB/+MAwFTwSKwCVif5pYC9wWEUWpZlZLBe/h1Fr1dW547vJy9Bdjw7GyQ3bb8nf/bltAvvveV
	DBXVnoj+G7fKZrS5h4Gvio2/pDKd2B6zuQy8IE8nib9mwone7BBozaHjg+6NngmRVltBB7KsZR3
	e6oU5DJix36hPF75cchYmqJa7G1uTgySdGGwD2NAUX39YiCvVJcKbOiUiGo0I3eBOd2yrSJUMCj
	QrERN2WEeiHxOcNiUMm/4pkG0CZIDyg7oI1xkJC2uPJv8Th0RtLh8lri6R2BJNqjYmboM2NVs8G
	SGfVHwJDJtu1oHhcDWkiwUhyJucI8uoFYCW4U4UVE+fJe76YPDaaz6aCNRFdnkWlnABTJ8ophxI
	MMBR6GDFV4bpshEoEshnJ5Q==
X-Received: by 2002:a17:90b:2516:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b567cd823emr11253457a91.17.1796296534049;
        Thu, 03 Dec 2026 03:15:34 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:33 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Chen Qi <chenqi_hycx@cetc.com.cn>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 25/95] iperf3: fix do_configure failure for native variant
Date: Fri,  4 Dec 2026 00:12:56 +1300
Message-ID: <20261203111406.4182597-25-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133915
Content-Type: text/plain; charset="utf-8"

From: Chen Qi <chenqi_hycx@cetc.com.cn>

For native recipes, the prefix variable is not '/usr', resulting
in iperf3-native searching for wrong location for ssl.h.

Fix to use the correct location to find ssl.h.

With this fix, iperf3, iperf3-native, nativesdk-iperf3 all succeed
to build.

Signed-off-by: Chen Qi <chenqi_hycx@cetc.com.cn>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit c3377db45bd338a41874409d0a512d8b0be35c24)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-benchmark/iperf3/iperf3_3.22.bb | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.bb b/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.bb
index 31da6f52b9..e6d60f611b 100644
--- a/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.bb
+++ b/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.bb
@@ -26,7 +26,10 @@ inherit autotools
 PACKAGECONFIG ?= "openssl"
 
 PACKAGECONFIG[lksctp] = "ac_cv_header_netinet_sctp_h=yes,ac_cv_header_netinet_sctp_h=no,lksctp-tools"
-PACKAGECONFIG[openssl] = "--with-openssl=${RECIPE_SYSROOT}${prefix},--without-openssl,openssl"
+PACKAGECONFIG[openssl] = "--with-openssl=${OPENSSL_ROOT},--without-openssl,openssl"
+
+OPENSSL_ROOT = "${RECIPE_SYSROOT}${prefix}"
+OPENSSL_ROOT:class-native = "${RECIPE_SYSROOT_NATIVE}${prefix_native}"
 
 CFLAGS += "-D_GNU_SOURCE"
 
