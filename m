Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33085.1798233562566827682
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xLnKEASa;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so5240242eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233562; x=1798838362; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hC5ZjY9f6NEZf9Z+pVPuhWEimlhT5EzkUAKonWVQwL0=;
        b=xLnKEASa9kpmN7f95Jo1vhLLsNfnj2bZJjGqfj4otY6OYBmHb1HFIQzCn/Fn7ypozg
         XThKc1TG/Bi/xpLRV388fXZZtBvfP/Zli01c+gWUYb1EG6C4bxg44qwmmmF6DwOeHNPW
         syXdUoqaw12lwJinMPmI44rYQx23nxoes5f9BM2j+iakPMLEagFADNHqawOmyoUgKVAH
         208Nh6f+eIJursEQAO4569+ZNPHB6McbtWYl9F7ijh+AnveIYINXxq4kW7SO17UevWj1
         9gjwf6iC+KCjPi7QFvk1ryPYgKqxh+ygcrLBiLJ74ech4Ke7AJHOlMV1ofjMbaItqYxx
         fCmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233562; x=1798838362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hC5ZjY9f6NEZf9Z+pVPuhWEimlhT5EzkUAKonWVQwL0=;
        b=wkB1qtBj4njPBCtC4puKVlNzObvCSJ06WupNLp/RT/TuisCXS/5Fb5f7+GQlY1T3Kk
         zTZUpHWjVNjEdZR5wWfhnXf/IZfn2KWGv8dJqXmhaIdfXi5HN6wmxUAV6gWADCKSPDrL
         1xg54ziZoRxrNHELJg3c9gjIQUR/+AqQr3L3k+jgsr+1utlcSqriogvHS9vVa1GENGLy
         4uOQyRyhSReK4cjUm1o4o2h7VJ2lJ+R8/RB764DZKrPFiRLzAi6M/4gaLjYgeK3Itnmg
         Q2l3NgTZqjFx9l21wdIpHaTMYxoghXLAEqRwOrZyVhSm7VZ/MYX8lPBSIxBPwXgmzXl+
         DyUw==
X-Gm-Message-State: AB4q+uG3ta0L84HSIn8OpD0ba6ez2ujaGtSlSeMt8C3D48HtvzNJO2Lz
	65PfnDamU0a6ZjxljKcyhDs+aUhv1F94JoD/6/n+ZJmewr8zitCIsST9YX2BzH0/7cw=
X-Gm-Gg: AZFdTZfxqHGFw2Y8uxm8+VHIQoiehWdqVzUOI9TD2GJvEcDP1q6FTT/aJJit6uhg6pq
	dYogVgY+YDFsWnLIHrtqnF913GKXSsArHl3rGdMlteWl6POxmyyx82i5CcsV8PVIiXj2iKWxUjx
	LiHo3tqifANvDVDZRVBfIDe7qiiD0JVUJxswKjsm3Df4V+q+G13LGQFycU1BIeySgjQNFqIY1RM
	tePANTHIL5x8BuLKM3Tytr3MEtmraR6CXy6q4Vyv4NWq/oLDPxUFmQ67CAJ7PiGiZCUGOcRWJtW
	fVLSe8dqvcysFRiMg0gJ0ADlf6Fp9mED0WKJShRIxKCCfKoNdPDW655w6fpTEOshDFuHg73OAuK
	VbU1XGHPr16BtDk53TygCDtGDDWc3pyWVfhbyPkm4m1lqoA+sfjjURh9cRCv57M4o40ugCcmbZu
	b8KqAna3yfGR4kNyOo9OCW2xZDpqXF7xfGql8gVjbIgHfvINDtAwpWOhlDgNeF4Oqi2Vdd7Jl2g
	+A9KsIMUIo9G0y4WvxsrwadDY5jtkwE56ujh1O291xjMT4q8bEVwYFOQU5b/lHgj8FrUQFNbqW2
	/6SmxUIJncdrW0euNa19GX1ViqAKHKEqYOHTS86llSug2KBYjHmWlDtghLgrjPPYn/JgJ8gyT8O
	BiFzluN2aP8UGjEPFPxGbcypL7DclgOQoqnau/7i/+HzGg8iw+b7i1yTi7FLhG7pZc+WzOcRZQG
	HYyqOpktmnmuSPdAMt0G8biKxzaTnzgq4uGK3uQmygSqODlPV1EhMzMqutmJmta1i0J/EYlkPR1
	XQO0PYU1xSumgh+t9JCkMpHyJuef7W4/qBtZwt3RPj3oKG0HdO6zwV7E4Sm7W9rvYFhryeWi/at
	6fgh7P7FGpspZ0+hC7RRnXF5KQ==
X-Received: by 2002:a05:7300:d70b:b0:38a:9f0f:35df with SMTP id 5a478bee46e88-38b27aebe58mr18366728eec.28.1798233561974;
        Fri, 25 Dec 2026 13:19:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm18896281eec.20.2026.12.25.13.19.21
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 5/7] python3-pyee: Upgrade 16.1.1 -> 16.1.2
Date: Fri, 25 Dec 2026 13:19:12 -0800
Message-ID: <20261225211914.3868265-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211914.3868265-1-khem.raj@oss.qualcomm.com>
References: <20261225211914.3868265-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135051
Content-Type: text/plain; charset="utf-8"

Only fixes the upstream documentation build, no code changes.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-pyee_16.1.1.bb => python3-pyee_16.1.2.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pyee_16.1.1.bb => python3-pyee_16.1.2.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-pyee_16.1.1.bb b/meta-python/recipes-devtools/python/python3-pyee_16.1.2.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-pyee_16.1.1.bb
rename to meta-python/recipes-devtools/python/python3-pyee_16.1.2.bb
index 0c2512d38b..1bb759afb8 100644
--- a/meta-python/recipes-devtools/python/python3-pyee_16.1.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pyee_16.1.2.bb
@@ -3,7 +3,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b2b1cc8797dff32cec5d783148fceab5"
 
 DEPENDS = "python3-setuptools-scm-native"
-SRC_URI[sha256sum] = "2d72d5f560ee9091502ee07d2dcbecc9e90bc72e588ec877a9ba90e432a54438"
+SRC_URI[sha256sum] = "4f5a310ecb8200aa9c35ee9332c964ab3eb241f1572e7c259fe7050f5c9a62b8"
 
 inherit pypi python_hatchling ptest-python-pytest
 
