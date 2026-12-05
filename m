Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1960.1796453667263488840
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FmTpmVnt;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1951943c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453667; x=1797058467; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NoEGxZpNDrr0bC54mZ5DZOKkH7HbJIKhhHqOp69PP0g=;
        b=FmTpmVntDe+Ua83lzu1x9EvhulyKSGmVQIdp/PBfCLAzb/aJykpb/VpbK3DSnfiGa7
         NLJfXbh5YB3nDJ9Od+4pbzOkuxkSycACP33SIaoVXh0g5E6FKQqcXehY2uVDzBkDGj9r
         M5FF0kq+WdaR5YXkz7WfEaaaOCWcsMbedQKRi1VAp41z7N006TRrx2AdcIDY0JvWI0TF
         wNlsMpTLn1jDz5+oScOJGAO9oZYgRFI9HrD1X+bPmP3DAci5yZwtsP7NqMwHKkP7J8ga
         7iE5fFZzZzNynP8c8ETbgqkAohBvwMAqia59VYK3t6+5Rm/7QeCqwucOiasrhuZ7Krvj
         OypQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453667; x=1797058467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NoEGxZpNDrr0bC54mZ5DZOKkH7HbJIKhhHqOp69PP0g=;
        b=R24W6kkwjNOUa3gpWavrbdW5V3//gPCcUZUMHl+1ZhaaxuofTNBjzR973wtCwfHOuG
         yO+/Aw8J50ITJmyjky1OJ4qX95WTfVsuK9DjwnP9MJV2wvR348Gv0xjfO67xvyY3xsBB
         ybrnCeF/YjbKnGv6X+wDJF8HCMmLylbw4EcwzoqwDgkKj6F/b5vsZaYZlPlw6H5m+kjT
         47b3NM4lEDHfTfhl/AGAQqJctOazpI370TFOy+zBnZbtKNFJ+m4hbC2p5rl5hC4dy7DJ
         8ZbpGu33hX+M2WjPJSlWBBSjNVH7ockcMutNueuuOpYT5nY01oruBw0hxvWlBuLzzjFo
         f2kQ==
X-Gm-Message-State: APuU4Z+sZA6wFy8Oju2te0j0raD2zCfQC1cFikg6fOqsXq0lp5yyDO4G
	5WcK+x4C0FemeDkH0AG4utbqKriBAeqPlTaVcXQyZrpHPZfpPOeRPkLBfgwj6RNf6zE=
X-Gm-Gg: AZFdTZfGvLnX49gTsxJkpvkWnfTE4CC48M8M/hXIdbt/on7zAPTQw+rRHGRTXupVWjA
	LKELWbBQjK5k1aG0skYu5FLQyltbgtH9oYbrZakqMl2xcCmkrCLMFpqOAOHNYneFi2CUS5pmkac
	DBZH8rTnsiOpHhvDpHYP1n9+o6ZTaFTiqFcSx+Q/L74xO5g+710nYmawcXWf+YEYSlPyQo8E24G
	m+SnqHE9POR+maNowEcCmp+MWPdusyTcUOreyaCp66nbo97OQZ8BnVg9qSopk2Grh9uUhAvRh/X
	rjvbKvqOYQgZQIEYuN3+tIJMdHEUEwEu+xR6bDJ4s/X7nDvlZ5SSzM1YOma9oF35JYlNvOJYYPu
	EmZH3tgTVXTJ+zP22Nw5ia059HEK0wnT2/yVqA+1xiVYu/jcnd2Omg0GIgf3Qb+MMZXE+Iai3bM
	Lc8jaOxq7kAEQpGP/h1lgGuyOaf/86LcyMlAb2vp9nBmx8d3tC2B1opkHoKoH1LfM/rZNkuLPU8
	B+BdmZPYNwUBS2p0k+jsJiH43wdhNu/64pDQv8KqjySqViTf8U4HczNnJlVReTqvfkk/j/gteqO
	wrLS8BH42sqtJlDCAfU4GKlFZjU/slRATZt5/a6F0PPAud2QP/Q2T88TYXs+4Cj8+BmlCDfSNpz
	nmZPBO720hJvFDNa2NuUE+YQv6sCN/xFeJBDzXhuWmBab6yU/IR3YSjkynXrjAdyf5mmcJwUUd6
	+B+JBaF3QAq4f4sRyJUD0quAWOb0pgENR2LMdprVwOqXrJpMJNpFBfsi1JKnPMmVq5HGgV95X1a
	42PMEPcCbGoJBTgq+pq2UDG4SqQMwTJQ6RQ5Gm+IQ/yuNoq2/kpOBXicc0qqixIRzHilabGdufP
	wXZ7
X-Received: by 2002:a05:7022:b1c4:20b0:14f:4b01:40a1 with SMTP id a92af1059eb24-1b5d6fd495fmr4025042c88.0.1796453666662;
        Fri, 04 Dec 2026 22:54:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm15681528eec.8.2026.12.04.22.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 3/5] python3-pyhsslms: Upgrade 2.0.0 -> 2.0.1
Date: Fri,  4 Dec 2026 22:54:20 -0800
Message-ID: <20261205065422.1022757-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205065422.1022757-1-khem.raj@oss.qualcomm.com>
References: <20261205065422.1022757-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134100
Content-Type: text/plain; charset="utf-8"

LMS verification checks the LM-OTS typecode and requires an exact
public key length, and HssSignature.deserialize() raises on bad lengths
instead of ignoring them. Python 2.7 support is dropped.

Fetch by tag and fix the git:/// URL typo in SRC_URI.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-pyhsslms_2.0.0.bb => python3-pyhsslms_2.0.1.bb}  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-pyhsslms_2.0.0.bb => python3-pyhsslms_2.0.1.bb} (78%)

diff --git a/meta-python/recipes-devtools/python/python3-pyhsslms_2.0.0.bb b/meta-python/recipes-devtools/python/python3-pyhsslms_2.0.1.bb
similarity index 78%
rename from meta-python/recipes-devtools/python/python3-pyhsslms_2.0.0.bb
rename to meta-python/recipes-devtools/python/python3-pyhsslms_2.0.1.bb
index edd41995f5..eeda338991 100644
--- a/meta-python/recipes-devtools/python/python3-pyhsslms_2.0.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pyhsslms_2.0.1.bb
@@ -9,8 +9,8 @@ DEPENDS += "python3-wheel-native"
 
 # Maintainer refused to upload source to pypi.org, but said he would in a
 # future release. In the meantime, do github
-SRC_URI = "git:///github.com/russhousley/pyhsslms.git;branch=master;protocol=https"
-SRCREV = "c798728deed6d3f681c9e6bfd7fe8a6705f5638b"
+SRC_URI = "git://github.com/russhousley/pyhsslms.git;branch=master;protocol=https;tag=${PV}"
+SRCREV = "893404aea88cdbc96ec4b434e50d0921731a7118"
 
 
 RDEPENDS:${PN} += " \
