Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.70382.1797233327400133657
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hiG1WPuZ;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso939319eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233327; x=1797838127; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scZOZrBXl4OVRivRqHoFHZYml3y/HPKBjSh0yRxmEPc=;
        b=hiG1WPuZXxiKCMEwlVQYJ7Kqyz++/19CHC38tGHGHQmlagOs+e6Qhqz1UO06yHvQgm
         IbHm7P9awFOHwpgwFYyJDwocOB4GXSJatJkY2/3Tew4Az/7iSQW5ImMEkvhAmhVu/roG
         LoZ0i1BR39n+4jU5hoApwhIR6uN/z82gyFF/OxNVDp/2LatM9UdnJrcAW4MtmNWagNis
         dW0xRzlcwZgbB5D250WLnzmixFssTMWl4ar9Kk2EvkSBBgD+scFQlbOCgbZleCMu6ict
         1FEtXWi6qqXHTQET/3/d1mxs4TEQraqnrzbAD5jp7e5khONLDOiEzy+se9CpfXNHFJeT
         pw3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233327; x=1797838127;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=scZOZrBXl4OVRivRqHoFHZYml3y/HPKBjSh0yRxmEPc=;
        b=Wg6xO4bzbbbLK3GdutCG2iaRifcF3znzXKlgCdWSdZPBEQeAZrR5hluNLwyDYbZqla
         IqGFptERMwRZ6DVYrzr6MBt9unv0q4W0TFK0LVOK/tr8aCzd4ysThRPquqd7gsrMM0+A
         DeObfSffl3V3tMY4Wgv5EzZ959vGR0x12y4saofu/oF2JsPz8FWY01Gi40VlU+kTWThZ
         pUMfI7KbubnihWYFbbqnsxb4jUgBi0IKiayQZuS5OL+XUKV6AKTY871NCVJxSXluopxb
         8tPxjQCdsczDtRNj0gxkCwfjZfT4RWbNonxVBYG/oc+qPQwHFxCS7f2ggj0fiNtgRl+1
         05gQ==
X-Gm-Message-State: AB4q+uFlw9Xnn7D0V8xWMWcGcp+2ly7iFkg2nzXwxqh+AzcNDuzVPO7Z
	xwklGphNW28X9is1QyWvT46OhQGVgBorewYAe5nCHqnzn7Bx75g5TRMJf4WkIwBu+xumpVii
X-Gm-Gg: AZFdTZee6RAA4qH7jhghHN5pghklxuZDbG+QRlXIdfXwtMbGqliPJwoYoSfnxTR9CVv
	7UDkg12RQGsYEb1BkO3XqSNmDpu1hro8aHBmpYfGybxn2sK4sfo0a4aFZ8E5RTri7VXIGBRejUW
	fbmLZp978HPv02ergof65H4wNXr8KJadF1aBGKmIeh2i04mfktngBBRoZqCW09LpzFxey9fLCLq
	L+tje655QOG9HiIiKXrEi8ktW23Y+gcSdovr74NrlJpci+Dk0ULv2hpWCXL3GfbYRW0PYKIiqDo
	TM0GtM9g6jtsvHdjpRED3S39ZWFV+2Jywv7sMSZv764z+3Xt++BGJYyLBSxVdZF1k2+Iqn4u1/x
	VFQYvP3d8YKQqGBBAHB8bSfQgNqIUMBJiSAwchAULlKMdrc2i2ls+zu1TydpHr5uxF7ljpgaKFb
	VN9tmW4LFEllaSq4bFTfc8r9LBV9VbG5PMUh3eGi1lD8WzLu0kcKWVmYdOgjb71fFJRGFPVCCoP
	CZP5kx7a2Fw7642nHOPjN7wLg0bIqd/PVH5y+wEmXXY1nafKCfeB3nzukOYyv/QeaRZKvWZ/Jht
	tLhPC1y4f0nRDKgqG4BefT00RcyuMC8YMmsXktDwyfK00mlTOCGcS5x63JP9X2wOVCAZA+0kWPf
	M6WaLLkIsPvFyhknGgLE6rotaM3lHh1v3RNT7rYb2WL8cRQ8FR7kKnL41tp58Q3FngrQy/U92xL
	8tVt1JG6LT3/BtJbyF9rdQWDYMrQjcpPSByc6l/lphA8d7yhhufCNwvShmbRCeeGnnH6vqpGqwN
	jBGOLF9KubQJOd8kCVbrQPxCv0j4JscNB099DHpwYOahei7h9eeeln5qpyclqNY6kyNVc2uob8n
	dlPA9+xrAK9IGmbnL32Tc0Mt++/jlKugspVvAs1DiFrVv6Q=
X-Received: by 2002:a05:7300:2391:b0:389:ae9d:d3dd with SMTP id 5a478bee46e88-389fc9a2c06mr7657317eec.40.1797233326542;
        Sun, 13 Dec 2026 23:28:46 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm23687889eec.5.2026.12.13.23.28.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:46 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 08/10] python3-tox: Upgrade 4.68.3 -> 4.68.4
Date: Sun, 13 Dec 2026 23:28:35 -0800
Message-ID: <20261214072837.1844204-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
References: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134424
Content-Type: text/plain; charset="utf-8"

Stricter validation (whitespace in disallow_pass_env patterns, '#' in
pylock.toml environment values, line breaks in INI labels), stop on an
environment directory without a usable .tox-info.json, and inline
plugins can import sibling helpers.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-tox_4.68.3.bb => python3-tox_4.68.4.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-tox_4.68.3.bb => python3-tox_4.68.4.bb} (93%)

diff --git a/meta-python/recipes-devtools/python/python3-tox_4.68.3.bb b/meta-python/recipes-devtools/python/python3-tox_4.68.4.bb
similarity index 93%
rename from meta-python/recipes-devtools/python/python3-tox_4.68.3.bb
rename to meta-python/recipes-devtools/python/python3-tox_4.68.4.bb
index ed67f2af0f..0108c2df86 100644
--- a/meta-python/recipes-devtools/python/python3-tox_4.68.3.bb
+++ b/meta-python/recipes-devtools/python/python3-tox_4.68.4.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://tox.readthedocs.org/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
 
-SRC_URI[sha256sum] = "b0fef7470a903aca0d09200676d05b326634ae2c00ee5f116499bfe195fc873c"
+SRC_URI[sha256sum] = "4a93500ed1c70217ef6e77f32bbc692d81d3ae29fa9b14945ad99d4c4139f756"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
