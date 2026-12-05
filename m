Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1391.1796496431041328820
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 10:47:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=q0gYWjle;
 spf=pass (domain: gmail.com, ip: 74.125.82.54, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so4981237c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 10:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796496430; x=1797101230; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OoksR01N4w/68/bP2fLbaVSoEcHAbDMM3sJZvr+Ga40=;
        b=q0gYWjleBTRBwOUZv+U2zgiQfHSYX3S2xfV3ZttNUPogAgdIFo+aLxtarGQETMd17c
         8VZlVdqeRtGza2fiGITEQj3WPykFLy7KbJbUyn2cBFZoHXgMu+7T8NG0Nsmj1hmIvHot
         X6abEgKUBCEAlvoXXEljbBptjers51r5Pe95pKzX+/qm0oqGRzs0M85wGQxF8XIBapnS
         elZtOZJkBE7/5D9gbji60IW/iw2pdlnkUDN+JCO+mVwu8RSGd5J5aWb8sIIRtIhaijKR
         Ean5GMAegz0aX+AvlcGEzTyfleN6cNY+zE3N9vNyJFxhlMCIRmEgEqWIy4A65U4VbjHP
         0uUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796496430; x=1797101230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OoksR01N4w/68/bP2fLbaVSoEcHAbDMM3sJZvr+Ga40=;
        b=G6iesFqyRP6922HOyFhCAi8KgG2yLKbkJDU9AQLR7faCk5xhgRMUQQwGdjYky+yM7R
         jhuxbVuTyxzncqoUQhuyud2nFERkity/yVEssbzT+qvksaHpSsTdDz07OLzqkTylWX6B
         oroyZRmg1FTuiar0tKMZqvva6HN7VHl97BW5ZAOXh38KOJQlUFqE6FQF1NNpwiut5Cmh
         o6NcsXNm0uvuoCcOSpCKSwc3bN+0YmzaG1VDnSWqEj9SunGPhqinQdxt+lw8oOjsalvr
         iddin9lZ1oxo2AW8VAjI38o9HEHt2qtLGhLPPnIfiLJFzSUEBCQF5OOQJ/n7NX/dzt3h
         /yzQ==
X-Gm-Message-State: AB4q+uGXKvBArbZdi+GESDFiqbN6Z3/b5yLEKQWFsT0WxYqVySTBaDNE
	pXWWGZ/70tdwq+MzqVh5Vuo6oi7lgAMWmesu+X0KNXSmmE8dAtJjX31SqDgFmuZRlJjuRg==
X-Gm-Gg: AZFdTZcwKK0tzVElE4Z+or+BqxDQc4s5nt3FpgJZ6RbINqPP1lZXU+3uJx3VdiYIgRF
	J1AAJt/3OOFXFQPTfNmJvZBV7G7ACU2VNOuGA6LEeVneXcCg3IpaKvmsmDqdJPD/5QRh5NWs2oW
	THynWINbHy2LIL2aqTi/0Eo3/gf7Tv+fE7hsT6QFgYqrz5UNVP2qStvvf6HF2jNdtilAgFzKSZe
	gP9bhBP5vKx29adusmeZi+Nn8gVxbI08AQP57Aoahv/Iwcq2PfPJEKOjruZ1U/jDMsK9mXT924Z
	LOCyZAOo43O+PwhGcBaJBLmM5gNwpPVuYZYqFFQYZHcxWPIFe0/JN1WKpmOWnyVzV/ie0MwU5TC
	wvryUK0jLGwCDwQc1ySEIoL+cSYe6+xidqwmW5ngLE3fTo0+uzFgT21zBX0xhTyVLcQlouGHxMz
	VHORqh07Ov6aWcS6bcDHnJ0aqryb94SEBSC6Y1wt7AvPAqCClc9OSpAKxt7GJqCQJNu182Pw4su
	ciRwQAm28JJP/qzav9Sb+ZtDM9fpBTHkBEo9YWSYctVdIhuHKuBcrSzykx2UY4LtImF15FtRld0
	bhYz6a9vqCnBr62TMkLsCbnCXH61q9PEtJUACEPYLkhoQwWFQTOTlfaDoN32eXD733OR6XrwxV7
	eOyxXaMQlfUV16/0itZaQo4Hkw9gGK1ZFMGLnG31yiy6zjw+K6IdM0VEDRWdGMc/5YyYDp78VaY
	a4Dlz3zP67JR72uosTQVqA+fhqZElJSwVNGe3dZ/0f9cTANyo6nCn7o8nt+OiCdJa5nNbf+5Ogb
	hVebnCF37+S7yY918agyz/B1qmO2b4hMCDAJ3PTGgPj53TwRcrdTDGrU2zduBksKXz80V8gxpao
	3q+M
X-Received: by 2002:a05:693c:8098:b0:376:6530:248f with SMTP id 5a478bee46e88-3875212fff7mr6740831eec.24.1796496430221;
        Sat, 05 Dec 2026 10:47:10 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm35089208eec.18.2026.12.05.10.47.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:47:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH] hostapd: Add an upstream version check
Date: Sat,  5 Dec 2026 10:47:08 -0800
Message-ID: <20261205184708.1238160-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 18:47:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134115
Content-Type: text/plain; charset="utf-8"

Point the upstream check at the w1.fi release directory, which lists the
hostapd-<version>.tar.gz tarballs, and drop a stray blank line.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-connectivity/hostapd/hostapd_2.12.1.bb | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.1.bb b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.1.bb
index 6252b44da9..f8f2c584fa 100644
--- a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.1.bb
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.1.bb
@@ -12,10 +12,11 @@ SRC_URI = " \
     file://init \
     file://hostapd.service \
 "
-
-
 SRC_URI[sha256sum] = "994bfae6b4277401eb34a605c8183505408ee85eda4d9648366a4300aa04931c"
 
+UPSTREAM_CHECK_URI = "https://w1.fi/releases/"
+UPSTREAM_CHECK_REGEX = "hostapd-(?P<pver>\d+(\.\d+)+)\.tar\.gz"
+
 inherit update-rc.d systemd pkgconfig features_check
 
 CONFLICT_DISTRO_FEATURES = "openssl-no-weak-ciphers"
