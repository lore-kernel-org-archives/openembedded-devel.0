Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6998.1796974418983778039
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0D1FVmsj;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d60183f9so1237460c88.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974418; x=1797579218; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lt0+UoDEZ3Mx9L2cpcdsbJGB73yX22UmE/D6PZTEyV8=;
        b=0D1FVmsjYI9yxaFVhEmcIpEwcWJkfehnfipY+dbYYQCe7bhRO94eYBcu+5tybwfb1m
         SjWV+GxLuqd0VqQGTbKM4fuz07cA1v7sepEdXwOml1KdTb3/gejiWS82dAzt2g1Nb99G
         iPEOWcSfccudQ3P/HxwsoGtMstDpHRGbjKprQivZBbdzbAyZfdsRJUL+lJptDUnz9h7c
         jt1fGWO1oCj53jGkpb6tGBh/NJRUlE1pQkRo54GhRz9kI1UdsuYp5NRmIuyi4HqxSKNi
         ZphnduYQF54anL3yFVB1Aq+Y+qLnXRGVX0JfrSp6safI154dEoQKxzU60jLYNDRSS6ne
         PmnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974418; x=1797579218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lt0+UoDEZ3Mx9L2cpcdsbJGB73yX22UmE/D6PZTEyV8=;
        b=R8gM7vp4CJnkMYRTgIfxFSj7LsAoqrNKoj2skXw8jJzVKHr9dbLWUYQr1GL8NWAdKI
         rz9/BViNyMCWIGaaXYepR0SbuoCd0TcDvFF43a1/tmlKazmFe4Ri6YQ4F9KQ/NhBwejw
         WDRe2v5V50vrrqBY4rX3s6iu76BIJrkmIYu5ev1Oy/P/fCMldCu3hi3QZaSdqLf2Yfwd
         X0rdGp2zfOQITN8d/AkgW7HOsC/TR5HdW+54143JnZzSGo6/un7AdFJHVY9myCaDbReV
         AfgN99vfXrcfMWsp0giX3p0pub9z065WBMyfcSnU2c0A3sIk86kW/+5D+GTZVpE5WIca
         mwMA==
X-Gm-Message-State: AB4q+uHGO/XfIWt6FcqVhRpZkrCuEvib75sRExRXUeYfjCML9OM67HJ9
	Jw+EUNZgl7YCzCzPWmRzqkDN1tLE0wcMXCrOBQHMmGT1iP4fkYUITlAMNmodj7w6b1MBvg==
X-Gm-Gg: AZFdTZe24kd16bSXfoEnpZLh1ADSX2wybCOvC0ACPE8dQhTv5M7R54/GFUnLdff667p
	FoPYuraaFgsXvsH816XtYSfKTtV+lzvrJX6UBFIaorlURAQep3DSCTi+hv3t6FH20s5WWOSMPFE
	/5UaMy+CpZVbeXTQ3cySz3NvVbF/NhMeqUS9+higed0V5pVfEFwUOckv9If89Hs3zy+gMwu4z0s
	7vU0ls+UogZLhNX3ALuxkMAXr8MyZx11vkx/8L4tuGoTMOoZi6i9TgrIqPa7kMNiasJaWybChkz
	pZOPPC6weUkxL7Feuz90ziScwXIkTw5hvjycMx9FzKGbtveGttyJwDtJLt6aY3QSWiuzezZHiRi
	EnDRlCYm3YIUEP35PlRvD2HtG6vyWijGCxqBJ2HltP6aFiUbwWw9Y+Y/GziwcEIrvte+V6kzMBH
	v+pKtM/x4MnPr9CaUrKTkt310gGteoelzAapIvA1N/B6OmWxEvSOwDlOU0NtcolruPs24YWuiTh
	lVtwvtxKDImmZ180sO+3medNmQ4yXvnHqxtyb0AUOe40CuTCx4VgK7kvS350yjIax1i5kHDs31o
	mLSdduqU2Gv9I/qM7Dm7jsWKGXgbdjZkUN4KpX0jX8t6nZ0Gdw+ZXKIqSrXgi/sPfDOUbpWhTSv
	PIZ5Z3sK0rtOgESEZFyf3KU3unXZ8iIzpm0H4RCsJ6rMoCSOibSUWfPHP8ciaqzKRxa6+3l79QZ
	ofKn9zu0yh5IR08Fl/QIcUKRkbtJlW75QbBt9ms01PQdMwIqBfVWMY5r3UMlEl2LohoZ2pPez2e
	45UfIdSN4FoxfoYYir/E1C2UyLBeGkxotPsUfuZrLPmKllIJwbM49g/Ew255nzIsdZgdAUC85Kn
	AT431bQhaislW5OGbhunos0LmQ==
X-Received: by 2002:a05:7301:2907:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-389e3445df7mr1890513eec.3.1796974418258;
        Thu, 10 Dec 2026 23:33:38 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm3324908eec.24.2026.12.10.23.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 3/6] python3-portion: Upgrade 2.6.3 -> 2.6.4
Date: Thu, 10 Dec 2026 23:33:30 -0800
Message-ID: <20261211073333.2956062-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073333.2956062-1-khem.raj@oss.qualcomm.com>
References: <20261211073333.2956062-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134331
Content-Type: text/plain; charset="utf-8"

- iterate computes the next value as value + step, as documented
- iterate returns an empty iterator for an empty interval instead of raising
  TypeError

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-portion_2.6.3.bb => python3-portion_2.6.4.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-portion_2.6.3.bb => python3-portion_2.6.4.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-portion_2.6.3.bb b/meta-python/recipes-devtools/python/python3-portion_2.6.4.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-portion_2.6.3.bb
rename to meta-python/recipes-devtools/python/python3-portion_2.6.4.bb
index 7ebc349e11..6b23ddf164 100644
--- a/meta-python/recipes-devtools/python/python3-portion_2.6.3.bb
+++ b/meta-python/recipes-devtools/python/python3-portion_2.6.4.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3000208d539ec061b899bce1d9ce9404"
 
 inherit pypi python_hatchling ptest-python-pytest
 
-SRC_URI[sha256sum] = "4dd6a68bb1cd7a553d9b1f556818708b973c4a8855244e0af79e2586bba5794e"
+SRC_URI[sha256sum] = "410996f1f09e80c02e5e8105d0753d5d65e787b4fd6b827f6950dcd05ea94908"
 
 RDEPENDS:${PN} += "\
 	python3-sortedcontainers \
