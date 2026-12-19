Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10351.1797657129196152693
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=X8Ms1K6O;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso3953666eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657129; x=1798261929; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UMnns0husMATEygfohQeIRSFkeab8We5oTCQP1PSpro=;
        b=X8Ms1K6OKJ9WfslbledSUAeXTgbaPVW1EC/W7SXsFAs5U542x9uWYAbLKNWy7LXEwg
         uCAs3SfCqXO7W5RMzd3io6N9v60x1aWSxT9wWPO4oUpEEAoBflHTu3Cad0RXjd6q7Rre
         K3mqhu++BRFg0YXBzOZUm1Jk4M0b5YwnUvFek2/bh5+QdXo88xAIofpudp+M06b3DYEJ
         BIwmQOfUclUhtk44sE6JccvnxDbUQ246/jD/7Aqjf1j+IGDXX2v9eDYz66S716G5YNK8
         dmsfwPyBXbH6Yn0YyDun3xXtoshL2ZZyxwB6rmIYglyoQG11LVYwXwnKjQGCQ88Zn4Sj
         iFWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657129; x=1798261929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UMnns0husMATEygfohQeIRSFkeab8We5oTCQP1PSpro=;
        b=e8BUarv4NAioR7YCtefWH2SjLd5foZm9I3aIuiEmgVJSAa8PBrijD24+7MgnvTiJjB
         Qh9E3vccfvXml1J/krKrGt1K/8zxnnX4S8mTaRjKST7m7O+hZPevYQxMV6dAznjptN3G
         ZyrJhYIgkvJqsTjHdlLF1/4QJYusizf3lKNwwiIfQ3yJAxrjRsnX9/TWn8kZ2fA9mwe1
         ObKBoAYT2iHItDPgyMc2eKbZSvF34jpj/3YYrZZFWSOfI63I7mkvw53oa6LCfxJTyeJQ
         N4HqRlmfNHqKEnjY7KX7w/l4l9drzC4iFlCmjWLUOrK3J90+Es7+0h7useJ6U0RZHHmk
         0A2g==
X-Gm-Message-State: AB4q+uHdJWgCTbQXPllLwcTWOk5pA8YoznCXxk+5/+cdd+nJCpnSfpse
	4k425lx0S4MBmQG8QQQ5t/Afm5qbMP7adxvwTvsLqmIYc4p6KOF7/JL4p8nQJVcLWFI=
X-Gm-Gg: AZFdTZf8LIOK3DDDbXZX8v6Alj99D8+mS3tTBe7hdPBGhpE2pC7EysmjRh1VHxXQBkK
	8ygBtkLk4DINB3PuXEpX+POo6W5FhVfbgBUXQczUsLL3hvxI2ISpAXHxFwtq4+can5VUw7k0YzF
	qF+CesCkxivsEdX9XEzvS+T9SakSv2r3KRCFHmxi/ydSg9TNp3As1BsEd+z5e37xc5mqbaAeNW0
	rfF+BsBxYvZJbEDE6dkH7kh7BnytzDAlTfVAqH0BYdaM5W41R6E2DcOI06ISqT0WZtwDtCpkToX
	JZ+5D5E6KAcCoPmQcntQCUq46tnH1/XfOzXLVifSgbcFn58GgfYe0iEuAehtzq23w6Pm2i/ju5f
	zl4GuS90O6TsrLzhJwwx72XTgCavCMfMVvZirrAxf15gpkhV7TviAGWJftU1E25abatpNjzUdr0
	m1kYaTNLjH41CnfYvSILwRift814xDs2Tog03dDOTHxS6bMJfSRnEss64g+CWKAKJpWAli3qOQX
	Yw/02WiLC95pweLXUdXCJzipm8Am0fziWnXMZbXjyNYaJ9TtmRTJfI0zFPkeOUGCGKwzx6uNsK7
	pjmwpzz30jxSiAXHgTouuVbOtayEyET8/5TbHRb6pTnN9x2D4Bn3XhhogqG3PishMWrctkHFWRF
	2v/QzTCvOjbY8rZPibkQKbo0ULg6CapqwA5rFalcnppmm9WMNxmcBtMrGT8l+B8YL2fh2jw3BWX
	58yb42N8ASx7YNqNoIQ1MMjJToTtXbJboFjQiEICZ31hy41T5lnEg52tAY/ViuXrjYegj+pMlz2
	fpXFv0ABJo7QjvAHOWBLiUdDJyyBa3ctsxcfZPAlEEEnb7KN2UlD23+hafYbAna+qOr8Zg41kH8
	I/dDZxysE6Je9M1rirQ3VHssHg==
X-Received: by 2002:a05:7300:3b21:b0:386:ea31:7123 with SMTP id 5a478bee46e88-38a9a36261amr1081799eec.25.1797657128536;
        Fri, 18 Dec 2026 21:12:08 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 22/32] python3-filelock: Upgrade 4.6.1 -> 4.6.2
Date: Fri, 18 Dec 2026 21:11:34 -0800
Message-ID: <20261219051144.75146-23-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134689
Content-Type: text/plain; charset="utf-8"

- Reset inherited locks and the singleton cache when a native fork()
  bypasses Python's fork hooks; keep the descriptor of an expired soft
  lock takeover within fork protection.
- StrictSoftFileLock restarts its wait when an unparsable lock file's
  change time advances.
- Skip option filtering when the constructor accepts every option.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-filelock_4.6.1.bb => python3-filelock_4.6.2.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.6.1.bb => python3-filelock_4.6.2.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-filelock_4.6.1.bb b/meta-python/recipes-devtools/python/python3-filelock_4.6.2.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-filelock_4.6.1.bb
rename to meta-python/recipes-devtools/python/python3-filelock_4.6.2.bb
index 3717a79393..8a504a6f9c 100644
--- a/meta-python/recipes-devtools/python/python3-filelock_4.6.1.bb
+++ b/meta-python/recipes-devtools/python/python3-filelock_4.6.2.bb
@@ -9,7 +9,7 @@ CVE_PRODUCT = "tox-dev:filelock"
 
 SRC_URI += "file://run-ptest"
 
-SRC_URI[sha256sum] = "b72b07931ad7e6033dd8c056d539727a97ada691de0b78cdc4c6cdc917fcc5c0"
+SRC_URI[sha256sum] = "0b1f2853ba8e2497316a5c8df19f02c2d658d3c4374a24206a5c8a0b071f874a"
 
 BBCLASSEXTEND = "native nativesdk"
 
