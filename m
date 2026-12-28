Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25846.1798440307965396857
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lWIyGigE;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a3a7cb097so9497865eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440307; x=1799045107; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AB77X7rmRoJjsmnvgOTXcEE84whnag/OI4Oj9SbsVZ0=;
        b=lWIyGigEJWdASXH4OLwbcb5FHLGiQqUizFwaYj/Q/6UgFE2iyUvBqTDnPY56ORQVJo
         USDIDJ4cvdd3hBxO0V/niwp6ZckbVCx2Ibw2GyuOLoH2hRRD6Ec74onIuo9wLcTSuCu8
         vBWt5vRHvHyKwzV5u/UzqbB1cJxRkkf+SiKOBGKgRN7xNap1ZE+n0ILT7iNvnVodbeBB
         eeVVL7VJ3BaPpWb6j0DmwpboY1QgsJEj47Lx7cR6BVdonIFR/NAWtpGfozcxNpMDwK8W
         j/3P7bA/YDOYS0gMXhyGkf1GFR4kJZtSUF3MTpWjO6C40T3NA3P0jGqSc/k3yHPnBRQi
         UA1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440307; x=1799045107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AB77X7rmRoJjsmnvgOTXcEE84whnag/OI4Oj9SbsVZ0=;
        b=uytqcwZxaqvurg8kE1D+LotlgNksM2Rx30PmxuWBs7F7H0nPGJoWk/JQ/cmeNkKwxg
         ceWCm+L1S/nFkzRQZZZMwWQFT3Hu8hdPyHjF534xPB8rH43pI4bLNOayk3w1+yY9Fc3j
         HCOAd7got2z0103SHISVmmKU+YpdGTwwhrS2W51o4rEJPSoeC6TTSC/yaGg9MEZ4Csyv
         GUUmF+1FqSs7lTcLICRGR1WgSaSJRYQX3lyT2sqivGz5ivpX7X1D2dipDXvpV8qTHeKR
         232M3AuVC1Y6CcvY5Q9mD+cDOmVgp3io00qP20samqvS4UL/sO5JOIJERjus3yGCqTKu
         ec7g==
X-Gm-Message-State: AB4q+uFFcrYkQCx4yhvn/u3/68zWQfYN6teOeFXFOyDd+DnE5vrEnAJ9
	d5G6/c9vPIsyTNSh4XCy+7LcTX/iwCpxkennxAEqwhdJ8IJ6CNp1JgLXFuLM3OTdy8E=
X-Gm-Gg: AZFdTZc5SZtMNDDtEcG9kn0iuBljO9ZGgukt36YCOLL+lGND7NXZPms3iJS+il9HM5U
	H8v2i2OsqpVuTGYLPj4+d8tQk6UunAlPJ4pDm5Mx+8NVPWWm7XYYi9OHir+OaWddnBJb49/kR3R
	BuDZM+/Bfm/lwm2jm04JCe243S+d+Ku7F41pbHAk3RiX25rrsujQPLSvIzLLvB2uTDCDKjucCUR
	iNbCDkCbTec4hn2PlcfybaRMGHNm6Z+jmyeI+88IJ4Kol9/h8vUopY4HugbDiH9FNYsP8MTn046
	3eX5SX6CyRPgl7d5qv96zMwMlUqKwNm6YuEKQCAVTwllJCXgnjY0+YKYgGBK0VlQJnU+pRPoO+r
	/dqisKxCaeYiruA4tSXtc5S4IfzVTd6LutZ3v+hBf3USTWvsjFseYXgfSR4a6vYOLp3BK3fA99s
	PB1+N/1svGffLLzvBTHdDF1wccYcgDdAZinvFS6sK5Q/xUcCWo7ajjl6ivOnCL/aP1C7PU+R0ly
	Gn3rWskDmAm2t1LXAZMwtAdZIQRlmesp5MyPRsZ8Iy3wC51S4wFHqFV83o3xYMFpSaKOucREM3z
	UX+cM1omzMtXhbttIBHNlHY56PJXfu3j/5vAxnJB/oqGaNb954ifmxTUgjmuNIK+MLKNe7YHIy6
	rt1U2istTjCQOxMj3RFUpCqwH8GCCezb12rsE47JpjWW22KDkJZXNFGXvPG1IEH9e5nqadfu16I
	KEaBN8bS0nrOlDK8kDPc6C85KWe1q4RBOAyaWpsnT/16R8RwydfQ+CzfF7ToNIQ8/gT0fiyCvov
	ROtgxlHOYS4UQkncJ6oOKkKbfeNErlTq6Z0oPb/mxmNg8jU9VrN5UAvom6bJfO/xZ5/agxdCZPS
	z+aLgmlnOG18U32ehNr6oPyNpA==
X-Received: by 2002:a05:7300:c8a:b0:38a:b1c1:9bb2 with SMTP id 5a478bee46e88-38b278f580cmr30270771eec.25.1798440307299;
        Sun, 27 Dec 2026 22:45:07 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.45.06
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:06 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 18/19] libplist: Upgrade 2.9.0 -> 2.9.1
Date: Sun, 27 Dec 2026 22:44:47 -0800
Message-ID: <20261228064448.1120267-19-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135109
Content-Type: text/plain; charset="utf-8"

Fixes several ways to make the parsers take quadratic time with crafted
input: hash flooding with dictionary keys, JSON tokenization, and JSON
and XML unescaping. Also fixes a signed overflow with extreme dates and
rejects XML dictionary keys without values.

Add UPSTREAM_CHECK_GITTAGREGEX to only match release tags.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libimobiledevice/{libplist_2.9.0.bb => libplist_2.9.1.bb} | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-extended/libimobiledevice/{libplist_2.9.0.bb => libplist_2.9.1.bb} (96%)

diff --git a/meta-oe/recipes-extended/libimobiledevice/libplist_2.9.0.bb b/meta-oe/recipes-extended/libimobiledevice/libplist_2.9.1.bb
similarity index 96%
rename from meta-oe/recipes-extended/libimobiledevice/libplist_2.9.0.bb
rename to meta-oe/recipes-extended/libimobiledevice/libplist_2.9.1.bb
index 838e6e9bf7..11a060d53d 100644
--- a/meta-oe/recipes-extended/libimobiledevice/libplist_2.9.0.bb
+++ b/meta-oe/recipes-extended/libimobiledevice/libplist_2.9.1.bb
@@ -8,11 +8,13 @@ DEPENDS = "libxml2 glib-2.0 swig python3"
 
 inherit autotools pkgconfig python3native python3targetconfig ptest
 
-SRCREV = "aae32844f2d4db2e19eab077abe9cc6ce0f6f16e"
+SRCREV = "dcf76c448032c1156165a77a10974405f9eb4988"
 SRC_URI = "git://github.com/libimobiledevice/libplist;protocol=https;branch=master;tag=${PV} \
            file://run-ptest \
 "
 
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
+
 CVE_STATUS_GROUPS += "CVE_STATUS_LIBLIST"
 CVE_STATUS_LIBLIST[status] = "fixed-version: The CPE in the NVD database doesn't reflect correctly the vulnerable versions."
 CVE_STATUS_LIBLIST = " \
