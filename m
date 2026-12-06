Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3465.1796537448265383108
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 22:10:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dsQZ1AoN;
 spf=pass (domain: gmail.com, ip: 209.85.210.180, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so242461b3a.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 22:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796537447; x=1797142247; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Xzp4ERMtoOWooXWCUg9y7WxljDVzhG0/nTPF5Z8gy4=;
        b=dsQZ1AoNo1vbv2AuPVuQuU4vZ+mXrqret+dEy248xmgDVGrnW209cHiOlVZkoCK566
         afdCyss0mrEUlPbV8AEWojVxTVf8vF+wZs2dLKZxoZAo3E9980M7CwCS+pv+5cjaW3Gk
         Ng0rzRSPBCEwuqzHl14In9Zr7BiXIwmFk2O9ROSxmRPqJIF8ibbbPIfDtHuN0E1OmgdO
         XpvMdYuIxrroV2i6Dk7clxhjjx8o8cuulz79V4UxMAp+Lwa/clAcQ38xZEhbiYhwNSe4
         lnMykj2zzSx5AcoRP/PtdmVN0VyMeEjxH0YYcpeAoYydT5I0TiQc/r8Fx3VwPZuCmvx9
         5ifQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796537447; x=1797142247;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Xzp4ERMtoOWooXWCUg9y7WxljDVzhG0/nTPF5Z8gy4=;
        b=Cu7v6StTzrPQNmM0vMuMpitKGDtZEXxQu2bhgxMz/LlntYsqPHV5nDbGYQapQY4n7U
         KSm8NoWXUl4KOwsxBDGsqbTXItQY+2plyaRdhZM3owUpzRsdHa8dKWrL6LYw6zqRACId
         awmQkfitx6nxAWeCSNRPzKdcoagAYKAHnxZRA3eH+y8U+/HcjZlix2dQt+sPVam6T/iB
         dParNqb64NPn+JL/g8CrIc60//bUKZR2QMgML0flo1NIThROZEjTt3cUjAqdJquY/wia
         Z7cATrVt6CQC6YPm7ztJxFqCby1fJbcMFgVHDoyGYADq2xKOPcNDXcdnur7hGcVwC6F4
         RbUA==
X-Gm-Message-State: APuU4Z9uKG/Fa4rcxMLP2UOtsGR/1MWTY3uiUEVF4G2Z4w3XcHVFKOp7
	bKVPPYtkkbPYELzgeTn1Toeml3s7xUVva/T4/6yQfxk8pR0eOjb+DCsirD1ptQ8C
X-Gm-Gg: AZFdTZexRLQ/UgJV882P6ba/NZXKWHsm+IeiW1EHHFIWn2TzQ6Ro9r7CIXuiuR7Y5Tq
	NsRC3CdiEFoEem6S9udYnH4sufZFBWb6z1jiIYnh3COEw0QusXbQ7lS9lbSDbfKJWlGXgivrcWw
	LBThI8QUggJ+EbvZbyFcdCYlBqI+M50uy4njMs4ILTi4RO45/FAfok4XglP8XtFwgTC1huIvehs
	BfvGsxgs7ehZn7BHWjm2p29quPFO2Zj0zg8nXTri+mFA2FOUXAq4DC7Dk922m5jyTkqqhExoxPe
	wXBrK0tOeX84UG5liZxlshbI4z+eZJqHxQcJjnFnPjNAu6Uy16h14AceeSh4NkY1idWEgsg1Kdk
	BGtPXcZX9yIi17e9n2pmbifpybC3R7TWEw19W6Fvh6j4JCzH/1JKeIzT6Por61vsxEWlWH+vUNz
	luBJ81n/JBv6zBEFBIZoSJNL3SD19aAhUSthzlP9xdG+qCnYEnmIeNa0J13ZO8zA0QzeVjE+F6h
	/G9U70oDnomAUodDVv5l8sfB+P01McpDULdaUyS2un4IJbCXfrBkZ9L+mCcRihJjPgYSCSpSPpr
	40wRc7D7dUnPeI4VfuLHCisEe7Px4vSm/FxVT5JAovdE6vf2CKgbRWkMyZ5q5DB5
X-Received: by 2002:a05:6a00:408f:b0:881:fffd:26ab with SMTP id d2e1a72fcca58-8de2d426708mr5978486b3a.24.1796537447499;
        Sat, 05 Dec 2026 22:10:47 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f0101fcsm4117685b3a.1.2026.12.05.22.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:10:46 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 0/3] ptest-pgxs.bbclass: three more fixes
Date: Sun,  6 Dec 2026 06:10:42 +0000
Message-ID: <20261206061045.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 06:10:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134140
Content-Type: text/plain; charset="utf-8"

Three more gaps in ptest-pgxs that came up while running the tests of
more PGXS extensions through it.

Tested on qemux86-64 against PostgreSQL 19.0.

Babanpreet Singh (3):
  ptest-pgxs.bbclass: accept options written with a space
  ptest-pgxs.bbclass: print the diffs from --outputdir
  ptest-pgxs.bbclass: treat an empty exit status as a failure

 meta-oe/classes/ptest-pgxs.bbclass | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

-- 
2.43.0

