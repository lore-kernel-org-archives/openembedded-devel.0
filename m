Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30612.1796191584943823465
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CbIsK9nc;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5b910c838so3030008c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191584; x=1796796384; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F7yl7z4LH3xDxqxQwszyVkrFKfw/DxFTBRFgxNup73k=;
        b=CbIsK9ncZVXU7cSpXAB2zUJoTgjKzQ3KA/A7wXcwacjZzw5zBPujCtxxvAKoegWxqO
         eO6U7hiYqbsWne9jluPL1vElFvT0QDRVMoAfhHPwR2BC9jFBxYOHuQdz/ufZRkKuPl6P
         tcaL3ipE+CPN+AWnZkcWjg9hWMpSga08i1sF2nlZSdiE6bI+W/WjQjhzmy8A/HwmKUeo
         ZZX0keXuLnBc30ysXiP51C/FXxzbYaNe5SGaj3XKr4ceqE411Wtt4FISwGMCR4aBkjoq
         C9m6LiaAgZuALMhWiOr39U2YOtN+4/H5sct4/LdXpNE99TB4nX8zKyb8kNbGziHm1d2z
         H4wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191584; x=1796796384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=F7yl7z4LH3xDxqxQwszyVkrFKfw/DxFTBRFgxNup73k=;
        b=TdbgcrWby4/Fw0wo5RCRRNKUWC5touaIkYOzOHxisTT4onkt3Cii/yEDo7o8HJOg9j
         DY6Y7lkjqndEFNFGz3M2yFaw5XUn/uQntkdolXnT0nEqx/WDCznZ4iGpzIMmFeDJYtkM
         Ri6YYrG7ghCdJj87c7pPq1l6ivlqS6EhnplaQNbilvavcK98UFtMkv/nwHutTnB+9Shl
         WL8rYzvbiRqWD+P7evViUIJBYRSdX7kD3gjzrUM4x/DKQezQx9ejnPbdwdR2f8fxxmYS
         WXitBZQ+6VJ3wcuKXYhfD5x70xZ3TRn5oahX3PYgTT32+8rafsn1LaIKDXU/8jyG7aj+
         e27g==
X-Gm-Message-State: APuU4Z8IJnOGLaTNaBx/LuSumhlEDznB3678jbTvrLLXLLxeLXmX/16e
	/lmZExhWoCQuJGCio1M2VZ3RgKJm5QJQYG6Oy1uB1PHT2MKUZV96JVZ7yIeHDB0r
X-Gm-Gg: AZFdTZcmWccbNmTG/nTYylMouIOknjmJLMwvI1f+kmFj62ArY4QwnmTM0R4NFdh96LL
	qGvKyp2jrrz6+mUwyBb+Vku/twvfT1JEIfOsAqYz0oIvbLACbLysnJTJ7tSo21ATVHxWKUcOSBa
	wPevDwdt0WizOX+GyrSRlLT3uFykqWdTODnETczkz9JN46gQfl1NWz+RxERxjmyuuxOLD8vRSs6
	kv6u55sbUd/DRdMlOVFXxuxZB6iK08LyR6Oo1awW4+1Q4uFxRW4+CSk4RQJNj1VU5E+Kkf50MFO
	nfp7zip9QBhVlPoNra+w7SXtHZKCrYOQ0utIF2BEk9ui0m++EaNFVkerky9ZVJFOJRdvK0c2B6H
	HjpN93WOSemVNZhEcvipWf0oZkP0o+kB2yHgwzW4AX0WfaU7oGtbMNokDz0rcwhiFw+pRkJMCRM
	6cnwAkylWQVoIx6YwishLH9aV5NPgI/sRes/PvVWXG/Y9lrwhd6pBqQlx/2mNshWMW/EbxQDjlh
	qJ7CfBqDRtn4mtk2BqPB0rpYSFWaENy85aiRsCmnw55R/8WlXS+TUc0QQ2jVx4RSYrnMrlpM0M/
	ueDl+yYXRQVDNkPRnhKdgfdN23OiDBc/QAgphzNuaEJm7YaSjmyz5G+8iu7C/nNlSvZSGXDme59
	bkqE6KjB3/W7oFal45AEUam3ZVxNzJfjvl/JOt8XlJ+pD6/8539SdbQ2NbKfm7W6RPhmL5WQitb
	esyiUUlDZUbtmK0yVRLEVusUi45AdQLwfs37yrN81F7L2PaHawcea5SpVST5y5KqVzksZOTqcTC
	okoYGWgbjqmHXugyz+8fOO9Ltr0UdB+Tq92LM/EycY9ZV1EVydlb1QxWqOHU1tgMn7p3lIidNBf
	d3+FG1FSIjV0eCit19SHGKr3Vw==
X-Received: by 2002:a05:701a:cccb:20b0:1b2:3448:840f with SMTP id a92af1059eb24-1b55686ffd7mr33749929c88.7.1796191584063;
        Tue, 01 Dec 2026 22:06:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90498541c88.8.2026.12.01.22.06.23
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 11/12] wifi-test-suite: Track master commits in the upstream check
Date: Tue,  1 Dec 2026 22:06:11 -0800
Message-ID: <20261202060612.3378528-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
References: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133821
Content-Type: text/plain; charset="utf-8"

Releases are not tagged (the only tag is v9.2.0), so the recipe was
declared UPSTREAM_VERSION_UNKNOWN. Name the master branch in SRC_URI
(SRCREV is no longer on it after upstream rewrote master in 2024, so
keep nobranch=1) and check for new commits on master; this reports the
10.22.0 rewrite as new commits.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../wifi-test-suite/wifi-test-suite_10.10.1.bb           | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/meta-oe/recipes-connectivity/wifi-test-suite/wifi-test-suite_10.10.1.bb b/meta-oe/recipes-connectivity/wifi-test-suite/wifi-test-suite_10.10.1.bb
index 85eb6ae5c8..26290b3684 100644
--- a/meta-oe/recipes-connectivity/wifi-test-suite/wifi-test-suite_10.10.1.bb
+++ b/meta-oe/recipes-connectivity/wifi-test-suite/wifi-test-suite_10.10.1.bb
@@ -7,12 +7,13 @@ LICENSE  = "ISC"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=0542427ed5c315ca34aa09ae7a85ed32"
 SECTION = "test"
 
-# The only git tag is v9.2.0, older than PV: the real version lives in
-# inc/wfa_ver.h (WFA_SYSTEM_VER) and is not published as a tag or release.
-UPSTREAM_VERSION_UNKNOWN = "1"
+# Releases are not tagged (the only tag is v9.2.0); the version lives in
+# inc/wfa_ver.h. Upstream rewrote master in 2024 (now 10.22.0), so SRCREV is
+# no longer on it (nobranch=1); track new commits on master.
+UPSTREAM_CHECK_COMMITS = "1"
 
 SRCREV = "12e85fbeca8ca21a632d18e55089a8a7606d64aa"
-SRC_URI = "git://github.com/Wi-FiTestSuite/Wi-FiTestSuite-Linux-DUT.git;nobranch=1;protocol=https \
+SRC_URI = "git://github.com/Wi-FiTestSuite/Wi-FiTestSuite-Linux-DUT.git;branch=master;nobranch=1;protocol=https \
 	file://0001-Use-toolchain-from-environment-variables.patch \
 	file://0002-Add-missing-include-removes-unnedded-stuff-and-add-n.patch \
 	file://0003-fix-path-to-usr-sbin-for-script-and-make-script-for-.patch \
