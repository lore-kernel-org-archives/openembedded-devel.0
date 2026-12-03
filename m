Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11688.1796296750579583566
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:19:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vaAEMk9J;
 spf=pass (domain: gmail.com, ip: 209.85.216.54, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso2850010a91.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296750; x=1796901550; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQxZt4vO9qyRAHgjhNW0YmNRP6lq6Q/DsHfDGhayXSY=;
        b=vaAEMk9Jossv1KKuekLlus4PgrUSBnlAnF5hftGSyvhXBsPMD6iDzZIWBzVmOtbNiJ
         wBJR5PAOtVex1gudD4unk8fqiW8gX/INrgaXdLW+urof/shS+yCdeKL/pWuTSk7+Sqvf
         U7IgPQe1pz6fc/91EYizt/QI4jfBIAaS4mJI+n8qGqyRWMOH8fo8AuezEjJW3+WrAvgE
         7PDrfx5DI9u/0tjrkMoveVnbuswLc60j5JADhxsn0mSgr2I+rPKemoUSoQsNqnbmuFdZ
         PzO6RXBQHynnFjsJG9g0ZgrzRtmTHoDk4YQjOqFb1mi/xrBpEhdFH59/oelKf5/0e6kk
         Tw5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296750; x=1796901550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQxZt4vO9qyRAHgjhNW0YmNRP6lq6Q/DsHfDGhayXSY=;
        b=b7MpB0q63etyuErikEh+i3seAELSiWiiaF4VrjAu9KbgW4ZQDUynh99J2wDOgpI8HB
         zxLjeipXMdymuyVLkPbeC3s7+VSgfew0cydV4ybgHOOAjHvvXuY5PqYQGlBe0rh866iP
         g38YMj6ZCREPvWVocR7Hki5mlSjDB4e0pGwAP6u9Bq8p+Tf8apX0idq4MPdALP+Fadeu
         fqMFFV5JdenzBHIf+RAb+fjH1KMLR7GBsUMNaPZTURNA807LMvkHzZCEbXZyxcdnIlrf
         MaXW0htoKCG5MfmpdIxoYwK0mjD9H3W0MnNSUWNV/IdiU25G89Oa2pqj/9YebhckB3Nc
         K34Q==
X-Gm-Message-State: APuU4Z/HCq2hWMVQP8zEiobkQYkWEDZJZx3ni9BO+IGaF3BmEqjyszOg
	s55jh3K8RFgEUBML7VzbutGLOybgzG7YE+vEeIHnuJdDeALiZOxugrfB4qpoxGvA
X-Gm-Gg: AZFdTZfokQfMIiLU0MPDk5ywdkMSi0ld60QWfxtMBeEbljWrtZBSNmRNMSgga2jgRPv
	s+eJdcIQqkn7pBun2HzzBLFWtTnSX/VUbHNs5XpZ4BOsUqnIaGY3ywv8baPAJbBynrCbHnlukuR
	d4Ut/uMfmPt7SBGmUCBj6S01FMaVALXdapHgx1qf6KPCCrkWjess1EI4W25fqgNo7GGNAfKQVRl
	e15KCaLeGiQCyLVj+8/7X11afg/p7lFGj/3joQBLxy3chHmmK+Va3WSE4ORRWyLi1txUXmgwxI2
	6AUIjc8WH5akVEKnfCUGlTy5I1nvf2Cba84SFPRu1yPRjAPuIm44WKEBaxJttlXviLSgChTOJOG
	r1W8IB5Sni+Po/pS3Y7Yycc+zG5GfJjwQD9K3ls/8LQh0KzlodWAJadg64DzFjX9SOHpcRcIP7G
	lWTpVUrkyDQHY3q9QGWEqeRzavZB8giwYXwaL8ERXqmpZa7j3ulOy/IQknkxqnRAzThhuTJL+0F
	ZD8USHyd4mwUUIsk9hH7ykkCgbZxNT4hx3HZHyTjwIRvXx/mU0U+4M0zg7JfRk7zu1nycWmIfLa
	Dg8O4KzZANVy3BFTu/iTa85BjPEJKsCygfKynZ++ZIvqmt/0sJcrBPEWscTMAeDbbnaUIR5YaDg
	TwOhdhJq3WWlpfLpkz+WZ5ARD+i7MMehbO86oPUzfqYwQ2Q==
X-Received: by 2002:a17:90a:dfc6:b0:3b5:460d:eb80 with SMTP id 98e67ed59e1d1-3b5460debc0mr19224087a91.5.1796296749814;
        Thu, 03 Dec 2026 03:19:09 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:19:09 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 92/95] python3-zeroconf: upgrade 0.151.5 -> 0.151.6
Date: Fri,  4 Dec 2026 00:14:03 +1300
Message-ID: <20261203111406.4182597-92-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:19:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133982
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.151.6

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...{python3-zeroconf_0.151.5.bb => python3-zeroconf_0.151.6.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-zeroconf_0.151.5.bb => python3-zeroconf_0.151.6.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-zeroconf_0.151.5.bb b/meta-python/recipes-devtools/python/python3-zeroconf_0.151.6.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-zeroconf_0.151.5.bb
rename to meta-python/recipes-devtools/python/python3-zeroconf_0.151.6.bb
index 4111f49a11..78da3d8c6b 100644
--- a/meta-python/recipes-devtools/python/python3-zeroconf_0.151.5.bb
+++ b/meta-python/recipes-devtools/python/python3-zeroconf_0.151.6.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/jstasiak/python-zeroconf"
 LICENSE = "LGPL-2.1-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=6ede793c8b5508eab1acfad7c0c4e335"
 
-SRC_URI[sha256sum] = "28c2ec9d772007eedf11b41a9c9fd3d5c684c17b00721ff8f1ee31b20ad286a1"
+SRC_URI[sha256sum] = "496fc3355e88b8e312705916955245fc261aab03e73cb3022536380d42e4d406"
 
 SRC_URI += "file://run-ptest"
 
