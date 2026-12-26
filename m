Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39002.1798270080055436281
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wohbItAd;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so5541855eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270079; x=1798874879; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6iy0EmQa2G274QgMpKXvkv1TSlSGfrPxm5ReYUvfUwA=;
        b=wohbItAdxeNDfLb3B6hMmNTu7wawytWW1Mh9BUWqbVQ2lLN0ha2JrvSVS75g9hyq81
         +hG/ncxi8s/boZ66IC8WiSJyp5q5X7La1vVq7g5ar99b2Zma7S0SmSR0mdf15Qq0ONFK
         CqVT5m7JBOy1QD2RDmSWr/LJZ7SztfdkBU8ri79GAQOLCKGJdsSvOhoeOUr6wmDD5tn+
         Mh8dbYLZfBPfrhtI886KXNNGGApTerzhTuBkm3q02ti3POjWw+KIykrwTonFqjuYtwSN
         j7nkuy5vlk54diox3cq+Gvtj8AM6ZKqP7yVT1rXRJ3r6tB83p93THb+oNdnXSbFNR3wg
         gYnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270079; x=1798874879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6iy0EmQa2G274QgMpKXvkv1TSlSGfrPxm5ReYUvfUwA=;
        b=eZGJGHrwzwPfzIRajrSuFSkgXUS7xBmhjTu3m8dI7a6ckn+jhppWkXMVWgpUuJYPHg
         aBVm3Jr3boMp0T4UBo841iFcfL8ZgXZasgA6gorM3E0d8qKqv26MZp1m049DnCACno2O
         ZXGrl0xDyXzduaKRRoK4A3aLlqEL1N7kjNS0QbmiNdQXPBViU7xQDtOqwcbQkVI31ycm
         Rj2T5r+GuU4VN2r7KCQIcLR6xfI9MRWUCNusp8rfgfcpOLG7d4QVV45Gwc3CvLpshIsU
         mU/wkNrorXqZrGO3IeiOoKfqJK1Cft0aTB7MeMCoBAJGbt4jJPusZ2xC77iywU7r4pAb
         noMA==
X-Gm-Message-State: AB4q+uGTz2hgNd0pd0GeU5HPeLuDskG3iZRFNyJ15PHApEEblzV009XM
	HhQ/0tLH1N5ezcez9chfSH+BJqW41ohEg6MTw4as1YVEq3/8V4RwOeT07U9g1yFgcm4=
X-Gm-Gg: AZFdTZdXaDKJvWxKoJMeR2c83Ih7oTXC8JoT8UAjSlik/2TZgvJRZ18K8J0JpCn0OnP
	RgNhPizU6G9MwIDgvmNzYHAUECGIluxunzvYmKpZPSrkM0Du7WVZEC2hOpn531s7Mz/ewMW0mLu
	61MWT4Z+pD7QHLAoypk4kNIwLvxtofJQCCtPpogV6ev37h2L7cslwkZoqVLm2KwC4pVF0n+ej29
	GRGX+T5pqa/d8GC7RkoNNE+VdlIans0IxHsnAGjWNkv7lrQ3KaWjV5smJU03+oKO524I8je62g5
	B0o6zyMQcJyDhHN549Pu04Dx9VF4enQjbFeWRh/BIMjbxGjS+COjuwj+YK11He8Gw0vy6+AleQ2
	+/P4EVuv5QAl6BG356E4Oy7X1tjqPEcXEfwERMFmvnBN72jr7ORMg2x7QRy/BfSVB8l+qFqu08x
	OKc09pPH0pyjPTsIsBmj2YJEgehIefH0Hi8tmBkpl2oPWx8OlQ3/1XUzZtqJEI9ZNW2n0lTgBF0
	zuYgij4zKV+gA3oWHKWrCn7G6onr7XUpyPth0P9X/9kNqBLbblO9rgVFuUaxCrrJ4W/skWQzZtg
	WRe7c29A/revTe+w73arl7mGPRy+sNaPe5tfwK7vAAvdMS87RbaR3a9qSzx81nvwKxxu/zDh/F3
	8uj1375fdL4dWnlT0iiOvVXXh0yGOJfe7/ClyJMnXu8bhIxvwqsDBlzhLt2J+NUftmZ5JImxUdK
	z4DUNO91PzeLfu102M7iZFbevavdant6N28UjvjlF3367g1A+9XPOuaQ/AOOm3oUnmhiwKNnCWj
	b0M/3b+7JNYms0ImLGtH1doD4TT9EL3wNnGUAYOYPuP0k7kXSIzVjGnF4YaB+ZAmmfOPYgPtUQZ
	CvExGec08ltZS4r5kdjKg5meiA==
X-Received: by 2002:a05:7301:1e48:b0:389:9cff:a14 with SMTP id 5a478bee46e88-38b145b4d1bmr21646859eec.0.1798270079367;
        Fri, 25 Dec 2026 23:27:59 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm22058866eec.27.2026.12.25.23.27.58
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:27:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 2/2] simpleiot: Upgrade 0.37.0 -> 0.38.0
Date: Fri, 25 Dec 2026 23:27:55 -0800
Message-ID: <20261226072755.648024-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072755.648024-1-khem.raj@oss.qualcomm.com>
References: <20261226072755.648024-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135056
Content-Type: text/plain; charset="utf-8"

Incompatible changes:
- history is kept by age, one year by default: after the upgrade older
  history is deleted. Set SIOT_STORE_MAX_AGE (or --storeMaxAge) to
  "unlimited" or a longer age before the first start to keep it. Current
  values are always kept
- --storeMaxMsgsPerSubject and SIOT_STORE_MAX_MSGS_PER_SUBJECT are
  removed, and siot does not start when the old flag is given

Other changes:
- current values are kept in their own streams, so a start no longer
  reads the whole history; the first start copies them once
- a store short of disk space shortens its history in small steps
- "siot store trim" removes old history while siot is stopped
- only one siot can use a data directory at a time
- a large store no longer stops siot at start-up

go.mod and go.sum are unchanged, so the generated go-mods and licenses
includes stay valid.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../simpleiot/{simpleiot_0.37.0.bb => simpleiot_0.38.0.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/simpleiot/{simpleiot_0.37.0.bb => simpleiot_0.38.0.bb} (98%)

diff --git a/meta-oe/recipes-extended/simpleiot/simpleiot_0.37.0.bb b/meta-oe/recipes-extended/simpleiot/simpleiot_0.38.0.bb
similarity index 98%
rename from meta-oe/recipes-extended/simpleiot/simpleiot_0.37.0.bb
rename to meta-oe/recipes-extended/simpleiot/simpleiot_0.38.0.bb
index 8cd7a24f51..9537945c5e 100644
--- a/meta-oe/recipes-extended/simpleiot/simpleiot_0.37.0.bb
+++ b/meta-oe/recipes-extended/simpleiot/simpleiot_0.38.0.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://src/${GO_IMPORT}/LICENSE;md5=3b83ef96387f14655fc854dd
 
 SRC_URI = "git://${GO_IMPORT};protocol=https;branch=master;tag=v${PV};destsuffix=${GO_SRCURI_DESTSUFFIX}"
 
-SRCREV = "e4f80e9dccff7aaee85a03b80fead7f9a3685139"
+SRCREV = "f6aadc99e20b1285d88263972458c485c0ca9c47"
 # v1.0.912 is a stray 2020 tag, not a release
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>(?!1\.0\.912$)\d+(\.\d+)+)$"
 
