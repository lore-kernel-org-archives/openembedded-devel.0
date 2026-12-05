Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1963.1796453673086733565
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dMjw09xV;
 spf=pass (domain: gmail.com, ip: 74.125.82.41, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b546061d58so3894814c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453672; x=1797058472; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MRbmrl+KqPfklW5DejXq5sz/Sh9b7UmTCPzTBR2bryQ=;
        b=dMjw09xV8C/Zy8F5rCvTyFR0KKQU0DT/JWfYj62NUuWqY8KbdBQvMEdHujSwX0qPzx
         pprTqzTus3buCV15MnCez7FuQZZuA0K/XMd1gfALyOUCqstDUd1Mr8T733zJcC+T4G8r
         WIexkQwYoYL/zhvKnjQT6p8MNNetRa7towPxf1rgo6w9smsR+VdRo28oFi6x09IyyrL1
         eX3sozmfNiDrtcrkx+igk6Y5HT0UX7xO/3W7uE38PQlOQK3DViu5psMNzqNdTIAO8Cpx
         bGmUbd+AJmEV7RMaAQBfOTe6lywKxBPQ2aUh2uQPpKOXASNvrHUqQxY8PkeqoGe2idXo
         DHNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453672; x=1797058472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MRbmrl+KqPfklW5DejXq5sz/Sh9b7UmTCPzTBR2bryQ=;
        b=TuwFxpNlRyO79FN+ABcUrRH0a/8ggYcE90PCOzishlfUm/qXyWMUjLjW8TP83P2kUn
         1V4pGxrYJOfVUDyatjCLGi/MeAsmq/A4ftpmMLhJu5XnUJBOChCv6fFLJmbY8i8j9kMB
         Tal3pqOaqajBLb9UE+ziNdRvD1wInZQWX1jb2BZzgpYIxkH0tZ2k/Scs2IXAPZu6uppz
         6y9pUbzbVPKs4Mr/nnqxJ2/Oo1MOoq7BvjMYfdpXdvmSxrVawYxirz5yACzQi0L0ncyj
         A7foWYEeuTyJrZ3g5z3imondpnADZtlTtgEgo2OdPErL9jH4H+MDxlhYeiVMBoRr0Fwr
         cC+w==
X-Gm-Message-State: APuU4Z9I0ZSyjcO65e5qEnuRAi3WL3IjJj96c6Ny20rS6Z7nMWIo+uBT
	uHcIO61gZksIzThKYyRaROkBSAYE3r9v2arN4SUEHeU+qThL9tyUgetL9ywpfL97+KI=
X-Gm-Gg: AZFdTZd72Iwb8DI13lPOz83okOXLX68lrFoO8qVqMmer6F+VIHYrqJInNL/UXGmYgLv
	Y+Ryfk9CzAIIQOqKPQlkNUaYX806yOIPnt8Ik/UiOGgrKqJ2zgp0aJ8IlX+TSD1pR0/8EudrCE1
	g564ypXW9L4E6RkwGjMwPQNaescImBGvReRgqc0RPT6wcSQ1sBQKGHgthaVoWcKbo5AShzBYXGP
	tMSay5PhXAu8gMZ/9c/za1/xZKNmnuMTA8XFAbIhRFLsXHmMuVEtKA33gYFLXhuDVE/vrqNa1WZ
	atvEysokSmW05QulAbts/tZAVkP26yB4p+2KcPkOeJ13qDoT1L6d5l736482lLw28tIqQi5eT/0
	qWrVkoOG6tViJMA/W4gRSQO79OXUwsPtblOehljdtpP0Bzz7LqQOeg350GIOHBS/cBhWfhAVPLs
	RKKjsGqlhD9jdSw30B99f6a+wsmrWkMwd1LhZ8xQi25bF+/fgJQI/bAoWQ6LfImm2q6ptwRoa5B
	JpouypeW2vpqaxyo+V+BdNPM+ZdSidbK8scqhZ9kkdgdMRcN7qjRNlVdk7jD6cDjaSAyUc4mKq8
	LhcjYjDH/gMwbBVsE2LCobJdIWVSYDE/6b/gnUu6CR8YqBqvdTdcSp3gz9gF4HFU6OfqGZgBPTZ
	0hLLyShg1FLmD57Ss797c2Uzj58pFYAbWfsBwykPPC4n96YaHV2khtmfsKZ2FH5DuOKMCiPhdw/
	FK77jr5NaoS7guUbRIf34PZXPj/nbokCn8UMWLYpE5tZmyTPmU/mLm4qVxSxyNdE6I9ZA6cLFMy
	4HOKc+ldPAx2A6T4ZbfEpr6U79fDojXSdiNWa1e5NsloEKNOMdnvnEpCY8o3QXhQGsLAuEm9XGP
	YGIjUhfGyHpowBqDtdQBrLRNbg==
X-Received: by 2002:a05:7023:e4f:20b0:1b5:d5fc:eed6 with SMTP id a92af1059eb24-1b5d7108a88mr4095138c88.28.1796453672298;
        Fri, 04 Dec 2026 22:54:32 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm13683092c88.14.2026.12.04.22.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH] libsrtp: Upgrade 2.8.2 -> 2.8.3
Date: Fri,  4 Dec 2026 22:54:30 -0800
Message-ID: <20261205065430.1022806-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134104
Content-Type: text/plain; charset="utf-8"

Reject cryptex packets that use RFC 6904 header encryption when
unprotecting with an AEAD cipher, which is not a valid combination.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libsrtp/{libsrtp_2.8.2.bb => libsrtp_2.8.3.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-support/libsrtp/{libsrtp_2.8.2.bb => libsrtp_2.8.3.bb} (94%)

diff --git a/meta-multimedia/recipes-support/libsrtp/libsrtp_2.8.2.bb b/meta-multimedia/recipes-support/libsrtp/libsrtp_2.8.3.bb
similarity index 94%
rename from meta-multimedia/recipes-support/libsrtp/libsrtp_2.8.2.bb
rename to meta-multimedia/recipes-support/libsrtp/libsrtp_2.8.3.bb
index bfcc8b9022..d0c6f4760f 100644
--- a/meta-multimedia/recipes-support/libsrtp/libsrtp_2.8.2.bb
+++ b/meta-multimedia/recipes-support/libsrtp/libsrtp_2.8.3.bb
@@ -9,7 +9,7 @@ LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=2909fcf6f09ffff8430463d91c08c4e1"
 
 SRC_URI = "git://github.com/cisco/libsrtp.git;branch=2_8_x_throttle;protocol=https;tag=v${PV}"
-SRCREV = "448c27f9d976330f42f000000d6a0719b63dd073"
+SRCREV = "64e5ecf17f546428a3ecd23851489a959a8ba0dd"
 
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
