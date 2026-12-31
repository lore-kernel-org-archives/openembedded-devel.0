Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34440.1798721634605046705
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=c/0SS8pe;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2a394335so10708495eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721634; x=1799326434; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AKes7gWBj78Naeuoc2eg3csEjAw2LrxnOWx9pCqFH1o=;
        b=c/0SS8pe1JzsmugPAwmiWr1BRhjv7eJ+RCOK0gC5MjJwqiPn8HOOCx8lqU1UJE6UzF
         /3vB8v4F/lr+zbu4GMb4iMjwjOUa122kEjL+h0oylbgyaOmB6+bTeyt9qZG5g5xoX0Qa
         DkNJgoljOb2WJCJsW4ze1P4hmLWCvUKx3Yl8sdXgWJyHw6DqZ+9LQyf87H6/NSMjdYhc
         KEiomI7X1aZBZHvbgK51yP5n/CUJKHr5BnQ8KapeVeoiJDxdE0M5eSq9ZKtnXtaN6e4J
         IN/IhesU2BFInuK4POKHmdfj+9myto/71eNK0LUv+f9AnRigUkIEUdA1D/dRtNkQ21if
         N18w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721634; x=1799326434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AKes7gWBj78Naeuoc2eg3csEjAw2LrxnOWx9pCqFH1o=;
        b=AoM1sudp9f/l+HdhlKuyHMhCdCBWsNiJFDLS6NRPuubVoC2t4AS4f6RXDkOhEg339Z
         ZbtOdy5qUyTBwaf3m62ZRDhcQ959UVnPYFedsfYUNlzZy+KH4dsdW7LabCJJPYzmBWUh
         mscdGH+/jVTy6SxS2wHCjPKwDjQKvpfRnIbRvFRGQQpa44ArNHHFLQYMurvHEdZoqebB
         K1+FviPjKHTQ9pqlXHCZlmpRwEaX7qhNJutf7svnRHLsK9PRV+QewLJ16z0zYTZ+ljj6
         tym9zW8AE0USlEd9GzLOG1mtKAitxd3EU0vPNl5f2nDeSAVvJ07x60/5XGAUyQwcTzA9
         sGQA==
X-Gm-Message-State: AB4q+uE30XECtm51CQV8p5/UZZA1VxgYCM6enSur4DDQQXNA0D+9emW5
	6qznE0USbXyLT/o9+qVv3irMX50UOl5vqlp41i5zDG15tMK7/MpT1iupQdKlONywjUw=
X-Gm-Gg: AZFdTZcpGHFrRZBAyRG5gMlhzqnrVbDUQOEoY4913TYpJw38AKED+iDv4sgtTbU+e5+
	opzq3sxEsGlqGHKiyA1DmLKIOu/OYNEDS4mL0+cA4kqMdIWM53X+AZ+xO4k839NDTsecfPd+aLD
	qSWyPx3tL+FzwhKjsgik46ZJfqu3M3xbXjT9Z72lMzdaKw6+5bKKN8V2rHmgCdFdC0RpzhIGeLw
	EfE2WqOSyeDeDhaYboDAXv5Ljh5n+VZ222j/uoKJDHC2RQJVcwydM0CcJgeOf0zJVC79pKwDPTg
	zFk8w8+hmiPxbY1RWodVLzCH7ygoUWCH2tQxOolk1kuOsW1e3SSP8nzMQ2JiUPLn+0/R95guBDK
	hAr9JKaPmCKNFdhYt4rhjnEEOiRitG1ypsFT1iWipO3BtufaiUkJwCV7T9WdnV2nMEK9Xn5/TVD
	9Sks6Dy8MwVuzWK3o9XbsC1wXlg6vLbozKDxGluO80UeoorysuXxjR/5v66RUwrhLyx+tA9XZPq
	NpZfKrbxqacSYhO/jTgxUdA2NQoYc1j1wXqAED0EWknoXGIx/z/LatS5CxpssJnEPflIii9JhQH
	/rWIgiGeO3Ip3u9fNZArQeh5oX0BesyJjcjAooZR7tRfdlCjecGpfdH+rAATE/Xfb7rhTbx7WXy
	bSnJGOXe4jAD90o2apZQY+Vy5zTVH2h9GOpeYOpNUhqgpc13L0gVjNLT2nX3Ub8lcR27oKW/JwC
	FIAtLor/14uth8rgd28oY3C6w2EU2sID/Nb42HL1dHdgHH7bWY2Opk/gHubOYyxew/mgfBSn7zo
	JdCXfPZHv/KpDuBOlqdLA890eyFtUA1PKoee07O/VDuEy0dU1pbvg2oCsKdZZdCMLGfS+/VH3Op
	KfgtHv4XxVwL7mK37sTp1I3ontQ=
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr41566300eec.8.1798721633881;
        Thu, 31 Dec 2026 04:53:53 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm83041925eec.28.2026.12.31.04.53.53
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:53 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-xfce][PATCH 3/3] thunar-shares-plugin: Upgrade 0.5.0 -> 0.6.0
Date: Thu, 31 Dec 2026 04:53:49 -0800
Message-ID: <20261231125349.167982-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125349.167982-1-khem.raj@oss.qualcomm.com>
References: <20261231125349.167982-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135238
Content-Type: text/plain; charset="utf-8"

Fixes the name of the menu item and updates translations.

The autotools build is removed upstream, so switch to meson.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ar-shares-plugin_0.5.0.bb => thunar-shares-plugin_0.6.0.bb} | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-xfce/recipes-thunar-plugins/shares/{thunar-shares-plugin_0.5.0.bb => thunar-shares-plugin_0.6.0.bb} (76%)

diff --git a/meta-xfce/recipes-thunar-plugins/shares/thunar-shares-plugin_0.5.0.bb b/meta-xfce/recipes-thunar-plugins/shares/thunar-shares-plugin_0.6.0.bb
similarity index 76%
rename from meta-xfce/recipes-thunar-plugins/shares/thunar-shares-plugin_0.5.0.bb
rename to meta-xfce/recipes-thunar-plugins/shares/thunar-shares-plugin_0.6.0.bb
index b270ad0838..97cbbee5b6 100644
--- a/meta-xfce/recipes-thunar-plugins/shares/thunar-shares-plugin_0.5.0.bb
+++ b/meta-xfce/recipes-thunar-plugins/shares/thunar-shares-plugin_0.6.0.bb
@@ -3,11 +3,12 @@ HOMEPAGE = "https://docs.xfce.org/xfce/thunar/thunar-shares-plugin"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=59530bdf33659b29e73d4adb9f9f6552"
 
+XFCEBASEBUILDCLASS = "meson"
 inherit thunar-plugin features_check
 
 ANY_OF_DISTRO_FEATURES = "${GTK3DISTROFEATURES}"
 REQUIRED_DISTRO_FEATURES = "pam"
 
-SRC_URI[sha256sum] = "34d4d69d413e63837c5083506b4dbf65f1fd2efe17667b1d7ad0699e1e2eb07d"
+SRC_URI[sha256sum] = "c89c33605e0819ccd1bd9c3fcfb201f96cbb809aa2ab384dc52bb1b53e139117"
 
 RDEPENDS:${PN} += "samba-server"
