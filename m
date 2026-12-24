Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4830.1798097495852793729
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=tRGqGPmR;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so2481824eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097495; x=1798702295; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vw/fAeyqDmTAlWYSSeO518rPMSDcCloEDhbu4SSQB90=;
        b=tRGqGPmRu5yH47SzoQ0xcO4ALOq3PzwYvbmr8rXeV17xPdrxHSmW5q02pWBuNQmp/a
         1NZO6tPmW384Ga8qyz/xizQh0CIYdr2xPsEZBMIaxEM/D+4yUKEvx01YV+egpCl6IP8C
         U8ufDvFscWYpH1cEHn0Nl9t92sVn6TCpEHf+gZ7JMeOu3ibAkh8goJJAx/J/sbIMTQq4
         z5UYClCO7CgCQ+DrIWWmenmrDUUCl6X6ziTKwPffikfEeR9A7/4vyeIoCzPVpE4zz67D
         0ZDzhoplLm2f0Gr1fiVDfm1s0GhzUzq8ATnODNrTdkCojXvLAHhlwWjZoZnb3d2C4HtY
         sKOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097495; x=1798702295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vw/fAeyqDmTAlWYSSeO518rPMSDcCloEDhbu4SSQB90=;
        b=0YYRcFY+bkpvQLM79lwMd+C0/oPJarymCgbwC8QDEW/+XhSFLis9mCCzsSWKI+X1UA
         nM45Ik2eGNlZjo8AwPnESNwNAUGPlJEEfMv3Au3HdC0vRyxHuNFb/XQEQw0V1BeUbx6s
         USXKSNJtLNVeEmHML+kljY3JQO3M+oTh1vZFH6qXLHL473IgTusQQQxKgVMibh3dEBHj
         vguIRNRMLzeDIvHol/Wnfa0NYs0VEyk4bF4YRz8ETNK4tArYVuzIe79Ybc+TDMGe6+KT
         tx5L5k9MSYbKLCOk7rdhubA/DX/IhBD0h3jIeqHwJCd/1vOH77VczV/NXrfgrOaAUieb
         RqIg==
X-Gm-Message-State: AB4q+uH3KvVhFClvHQYsfGuDq2A42t10rR4tfj4b3qQO5cgCjVz9EDC/
	J43UQuY+sHGN+YWH3oFu/aLU3GtFRkK2UPOpERA2yyZTzwNMRpnpYplkiUZIDRz+YdmwD3IL
X-Gm-Gg: AZFdTZfz61YcfgdvT/OeE/DEU6WIt9fYdH92bjFhrq0hslg5m+8FyIGpoJVDNZ64PTv
	R/O1AK+zp2JRWx0ojM2YS6TkqS0wuFWD/IXWRy3WZYM8UAl0uraukGb2imb8e6VOKsYpny7vaBj
	s3g0P7rzpMnMsBBpNo7jelj8DuO8HW1UmRzeVDRMiOrrZz+GxJVzhJhsKg5br1nBkM98V9Muwaw
	4HFamgS9VO48+DCGf9zlG3VuzBcl5Gt2ORNFDNlAn2f/Q7PN8EoKd85nu0Un1j7q0I6yaheBOni
	rnNCk3hmUFurJGIDz5xmxj5PvHXM9ENbyGSx98FiiXfFZKHCh3nSNCwfcmRjViX7uwjbrL79vwe
	fMlO4s1XthQVmQ+DTMjZczpBvOYPlQSHnLQF67nfe7zSBXWZP9SYc0Iyn5KvM9Ls0JSiit0FBlM
	WCl2b9z82vtVBDnHs7vtucTMFnvRbVqgH7Q9fPGjTuBHV6RdJZpK/X8RRRNRk3bW2RXGxSDCA6+
	gcE/Nym/nVOc+cGmzkGy3fWPm+mpeLBw8o0qxkM5RvgwPiteNxwcCgDk/9Wa1kEnjOKyHiak6c0
	+GWGOUMGM41K3Uztc0bKZnk3asICBd1ue/JAGJvC2OmM53HGwWiZy+36JiyJMOQ9tx1pvnRoq3+
	Rr1/7CBhFu+iLqFyRvjWrb6yMGI/DsjzH6dmePy+LQKLpIQMwgLmCY6DEIgE9NG2Cu66xnWl1Xe
	fY8rQclLW5UnPzjBl05ZfqqBEJxBysuAC361Rv0oFFVdxEdk+Q4cxwjkYV/qka4eiBrFb1gAs9m
	ZdoC0Nq2rb4+3GACN2taAdaWPKI/Kyl3bg8tVX9myAQpH26UHrzOiH9xkHWoobwMDVFcab1voLR
	htOv/hQO1+RyX6sXyIZ1soDFJg==
X-Received: by 2002:a05:7300:7309:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38b278cfd7emr11283641eec.21.1798097495199;
        Wed, 23 Dec 2026 23:31:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm24235196eec.15.2026.12.23.23.31.33
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:34 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 05/10] python3-cmd2: Upgrade 4.4.5 -> 4.5.0
Date: Wed, 23 Dec 2026 23:31:17 -0800
Message-ID: <20261224073122.706846-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135001
Content-Type: text/plain; charset="utf-8"

- the bottom toolbar stays visible while a command runs; commands that
  use the terminal must run in Cmd.suspend_bottom_toolbar()
- new built-in pager, used by default when the toolbar is enabled;
  applications with their own pager must set use_builtin_pager = False
- quotes inside an argument now protect redirection characters and
  terminators
- many Ctrl-C, non-ASCII output and tab completion fixes

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-cmd2_4.4.5.bb => python3-cmd2_4.5.0.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-cmd2_4.4.5.bb => python3-cmd2_4.5.0.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-cmd2_4.4.5.bb b/meta-python/recipes-devtools/python/python3-cmd2_4.5.0.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-cmd2_4.4.5.bb
rename to meta-python/recipes-devtools/python/python3-cmd2_4.5.0.bb
index 4d8656d613..a826961da6 100644
--- a/meta-python/recipes-devtools/python/python3-cmd2_4.4.5.bb
+++ b/meta-python/recipes-devtools/python/python3-cmd2_4.5.0.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=f2a861642858e0858af9dd4e4716bae0"
 
 DEPENDS += "python3-setuptools-scm-native"
 
-SRC_URI[sha256sum] = "b521aaf09b3c46c7eabfb4208369aa27f5d8c8cf819b0b830427b78f53ac7d0e"
+SRC_URI[sha256sum] = "cc9fcfd64f53de8d6c2ecb51cc7e6cf7e6ed1881d6cffbe3bdd6caa76fd10f7e"
 
 inherit pypi python_setuptools_build_meta python3native
 
