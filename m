Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25711.1798440287618303838
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:44:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rtfBD1v3;
 spf=pass (domain: gmail.com, ip: 74.125.82.41, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2759959c88.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440287; x=1799045087; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hR17qPabXjmLg6sH76kHveQJm+VqT25/CfkL+gl6VW0=;
        b=rtfBD1v3w8/tLqSAe+YVPNCHx4Av5QKKDSfNbHADMCWzb4Cu0cVudzcE7/wgBKfF4c
         o2/QKvGc6MUsX9kjAoxhya5fabTa5eAUDCAkDh85R/AwqBCnaL89BSAfMJ17z5J7c42T
         s2FjDjfMs4I8fNnxDGP2fDXppW2y0RBvS7WnqXqRa4bHXjs+YGlymOhcZLDeCSTBqhFf
         aK1uSi75VxS1KrSNj55pjtD/nH4fw06Qu0DdMz5t23nSmhCNAMJtug+80BsoLf2oLzFE
         LeCyXAekxnRD8DW3+moGa9+x1uM9C0+vmXX7fLPG6ECYewEfqnHyxeY8mihUJKA/Tr0X
         LMIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440287; x=1799045087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hR17qPabXjmLg6sH76kHveQJm+VqT25/CfkL+gl6VW0=;
        b=KBRhXbh33OQdxQQCRL4uGUjhInl+t/XWQlBMNoR5jBSajLVpPAbcPCMzBWGTeOlTpY
         Z6bh03pXmHqdaCHyF1y5PfnyA8/srN2rmMeIm4VRlJ2QtQFQQJvxJfUZWJk9LCKw0hM6
         GGcb8iHTjvTfeJqkWpnCyUgUuLB8RJFpeT0pCNzfnwvvmnjtuDEZ9pcs8q75i/inc4lV
         1Wlpj7XRpELcNILHzPYz+1w2v/ezgpSVPf1wGsln1d7Cmo9U8iBw2CojyWPR6Z++L6th
         g02r03X3+q4A5OQt9+o0o7qLXxchziWPYcJEL2c63CtLKKgvOtKACVI+xIWgfsxzLsE7
         9tAA==
X-Gm-Message-State: AB4q+uFYCheTDzDnud1SZRbLqu1RTmPGjYNtgSfZXO3vrszgF0PPUPLo
	CWZzFe38M14aTf7oMEWFw+M2odoFDPU70fzKpEAZ5g5k9/YgcrMEwHPtqkk0AUCjwSk=
X-Gm-Gg: AZFdTZe+Qif3wK71VpShsfYm+G13rUBEXT1B7ibUsLqoNeczaZBbUbx7rC0KctMCzue
	wHmqL7tZ2Ve44NYOxmRVk5bcxA3xvsDMPZDcbEv7Vk9rdoVqR+V7uHXTpNg831jnnCfUvzxt1pb
	f0L6QN75mUFea04lXrIX7xtVESzIuipDl7ffA4gea0VOt0YaomQbtmyq50Gy5tWuvyZqyRu17Qw
	ZqNHXL6CfW6S2HjjaqSJou4l7LdAF9P7k5yJK2Qsr4QovO/fWLHt/OuLrToChvSZV9G/61EUJT2
	kfCYP1SIa96yIR6iNt8GyByzh0R9apx0PNyx6uG9RWPIUL3Yb5xJgowNdGOzOvvOBhXgNhtwjWT
	BJwd1hOX3682LQOmMl1AAlENqJpMk0bCLzj2EduQVWxCGY74ilcyn6b0CtUNpHac6Qtgug5r/OV
	9VN065v5CHeJ94tKzyoMpSf+IWIj26uvdhRS67vjEqXlNWKo592hj/H52hAWzRHTVHjoICr42hT
	oC7hRDXsg9leOZzS/mek6txA5RNIKmffow/ioRh2xaOLlZaymrecY8X2NmlykhILsf13BttDbF9
	Acyif5tSgP4L1iGXjAb6vTUtJNbWBS2wqd8XSaX4BfxBqNhdBrO9a1Gvg9tDbVIqLlZf16Jbick
	KJ+gIq+oMkEKwYBdQgLgjM0niPMK3Z7otr8EMGx4XbeQ6/+WDysJoYo2j9Zhx6DLT7vaSKmHkGx
	a/cXDrx2rxHLlwy3s+L0w2n72IyfdLti6JCheBd9cxI313KPbPchrvig/Ies6TQN0eLcchjkExc
	pW2Yx5E+Ddf/UM76/jLAOCYJiCgZAsLucReZVZVg5ZKjmLQ+ht/fOWsQtbQYW33gsPh1F0bURVP
	Y12oGzOELoaZTDQ4g0H7IgIO7Q==
X-Received: by 2002:a05:701a:cbe2:10b0:1b6:195b:e76d with SMTP id a92af1059eb24-1c9b8b31cfdmr18272605c88.22.1798440286954;
        Sun, 27 Dec 2026 22:44:46 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm70205459c88.4.2026.12.27.22.44.46
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:44:46 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 1/2] ngtcp2: Upgrade 1.27.0 -> 1.27.1
Date: Sun, 27 Dec 2026 22:44:42 -0800
Message-ID: <20261228064443.1120111-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064443.1120111-1-khem.raj@oss.qualcomm.com>
References: <20261228064443.1120111-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:44:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135089
Content-Type: text/plain; charset="utf-8"

Restores the state of an already validated path before a new path
validation copies it.

The tag is on the release-1.27 branch, not on main.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ngtcp2/{ngtcp2_1.27.0.bb => ngtcp2_1.27.1.bb}             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-networking/recipes-protocols/ngtcp2/{ngtcp2_1.27.0.bb => ngtcp2_1.27.1.bb} (91%)

diff --git a/meta-networking/recipes-protocols/ngtcp2/ngtcp2_1.27.0.bb b/meta-networking/recipes-protocols/ngtcp2/ngtcp2_1.27.1.bb
similarity index 91%
rename from meta-networking/recipes-protocols/ngtcp2/ngtcp2_1.27.0.bb
rename to meta-networking/recipes-protocols/ngtcp2/ngtcp2_1.27.1.bb
index 7a3cfa5cf2..654ae7679c 100644
--- a/meta-networking/recipes-protocols/ngtcp2/ngtcp2_1.27.0.bb
+++ b/meta-networking/recipes-protocols/ngtcp2/ngtcp2_1.27.1.bb
@@ -4,9 +4,9 @@ BUGTRACKER = "https://github.com/ngtcp2/ngtcp2/issues"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://COPYING;md5=de0966c8ff4f62661a3da92967a75434"
 
-SRC_URI = "gitsm://github.com/ngtcp2/ngtcp2;protocol=https;branch=main;tag=v${PV} \
+SRC_URI = "gitsm://github.com/ngtcp2/ngtcp2;protocol=https;branch=release-1.27;tag=v${PV} \
            "
-SRCREV = "7e02290f4b90f7986eb7ff298e90e0cd30e10403"
+SRCREV = "5fcdec946ee8d1dcf1ebb55cb71ae6d228e28d5e"
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)$"
 
 DEPENDS = "brotli libev nghttp3"
