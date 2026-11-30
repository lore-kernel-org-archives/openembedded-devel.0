Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.43048.1796073569447174467
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QZzcF2e1;
 spf=pass (domain: gmail.com, ip: 209.85.210.176, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so3822978b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073569; x=1796678369; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCH50J0hWEQGpJlN+bhjSlzUdl0ThNE/jaarmmv7d0o=;
        b=QZzcF2e1mRv3YGChm8p4P4xWuQsp7qhuTyOQjz6P6hqMLiXSVyBCRolFZuzYHgNamp
         qc3KH3AuG3EEdlZESbf41ROwT18GR8vBs1Fcov9m/ausccsWua6uFpHSxWtxur9I2AZw
         /pnfKP21feF/Qk4k3Y1lnzo5Hp9QU3vGlchkAX+4dbN5qyru4uvRxSbEv4qfgXT7yLEe
         4b8wRFBM9cUZMeVLmV084QZGLGX9oc7F9Z7TVSWrMDj05Xt5rD+va3VYTSZUjh7aIUiF
         OEU5wXnozWCWpeua+DmrPPPXLED4lvx5kTLsmybY+YJsmxCKkTvjR1j9tMjHViGIMtgF
         OV0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073569; x=1796678369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VCH50J0hWEQGpJlN+bhjSlzUdl0ThNE/jaarmmv7d0o=;
        b=LLGw08aSbhYuZ/HGdzfqQF39zYxHrZ/OJ7E0OIYa4ajVoXHXPx9rpGI1MMlPvlNvgF
         oDuYjzwwCfbhqS4hGWU3T83/Y8u5yoQra0XHrYRxkGUfbbdLFtsMxIqAYueAd7MVpQJI
         72lHlMgVmON6S0ocMllEt8FiQKTX1oTK80FCteSXRml1kbsQqwqTmE+JjCV0rQhfRAjf
         IpAN+tA6h5RptGHN+aXP177PhKn8RS22RiNA006wQPV4ZylsiZTZs1BUptiEkN+jqIh1
         2YtIavy57GzZnm3LVdgWDWBGaCZpAqavYdMqnQ3iRdYUrgyfHAIwEjJdL4HkOzoR3T0G
         wGEg==
X-Gm-Message-State: APuU4Z/ueNP0viLS3cM7JDHpTQLovY1Tc1QQJi9JJJLSgrRWkjMQnWQA
	2MxFfM9hIJOoepf/d9Yd9gyZmlXb4dUDZy05hhL5VXpyphfb+byTDQMQpthqeeZW
X-Gm-Gg: AZFdTZc7sKFs2J/ZFtm8A/vJrFMULeOTBNOxxEQ+z3kfoDpaUxzhPSsJYofrshuOLBB
	atFuAJSfliy6mbKLKrpHAY1Qall/7w5u+lUKaVJ53SEIc0W3ZD326Bp3bZhoqW8Z2q5lC2/AXmf
	ewFxa0pqsKfHZ9zHZWiioQPt2fQrNhdWcvctrOR9klqTX7/sS9FwKnMS8gfQBTSPVdHFN1PFOZ2
	eU7Jg/H/eT/SoBvxgUbxmEiSoD1Smut/nxtoJghjCmiyzArI0WChaKCQnJP7IIT3Sys1vPNswI+
	mFZBJHKEMQ6Yzcr30a/M13DrzMR6Snmxu1K7jsQzqy2G7Hfy4KqsQGQZAEni1/BZPN90jIe7OJC
	ztyUimZscIhgt2SBmAlT6G3veIYDau//0fsacGhvJ5cnsrarXL81K/4vDZM4L8NhZfu/oH4vJ1v
	QGe3Np2NHxEx1HjCRzX6AwIfuSoDQ4s5C4KdZZHQdivniYJ6sqiYlOO0ngJJW5XX030zkaWNbnO
	Wp4mGqLjTov/KpD+bpWzSDE/L4cI29E1kzl7oTWzG7TIwVwwU9TQZ+WsbfUAFJrfhxVRPoLpUh2
	aQzkxHnOtw3psebczxx37pIifaMlum2Z0hChgNxpXTUinBr1H5TxI/vL/+2B6bIxC6a5R/mLxmU
	6JLAu4XDda1iArYG0xnL9GdGZfWVOl9l5plpLvx3yhnePyZZRnn8jo4zGynLEaZC0KH59rjLStq
	EVZV9gtOYaC+c397JzjOwbC1n3uS0RjvorcpCqQayZt8Ik2s390DH172qSoh/cniNrW8PYUHkt9
	5CDbbGk4shudWO8Kv4Q1PdQ5fx+VQrJ85Qh1h0GKTOLbBnRNmtTOBznIPpDjXxruxRh72dBX2Jt
	87QF
X-Received: by 2002:a05:6a00:b92:b0:882:6d80:e5ad with SMTP id d2e1a72fcca58-8c87bcbcee9mr32110611b3a.9.1796073568731;
        Mon, 30 Nov 2026 13:19:28 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18304563b3a.3.2026.11.30.13.19.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 7/9] ttf-mplus: Update to latest tip on master
Date: Mon, 30 Nov 2026 13:19:14 -0800
Message-ID: <20261130211916.1887290-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
References: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133604
Content-Type: text/plain; charset="utf-8"

Adds the box-drawing characters to M PLUS 1 Code and fixes
xAvgCharWidth in the font tables. No fonts are added or removed, so the
package split is unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/ttf-fonts/ttf-mplus_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-mplus_git.bb b/meta-oe/recipes-graphics/ttf-fonts/ttf-mplus_git.bb
index 8ef3469c37..0ac5669a1d 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-mplus_git.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-mplus_git.bb
@@ -6,7 +6,7 @@ LICENSE = "OFL-1.1"
 LIC_FILES_CHKSUM = "file://OFL.txt;md5=ee870a4a7cee012360178b2f8bccb725"
 
 SRC_URI = "git://github.com/coz-m/MPLUS_FONTS.git;protocol=https;branch=master"
-SRCREV = "5642d9fba3ef130fae48bd6e979985af725f1d2f"
+SRCREV = "30f3f37e5291142fc55e94e7a9597237c118f0f0"
 
 # Upstream publishes no tags or GitHub releases, so track new commits instead.
 UPSTREAM_CHECK_COMMITS = "1"
