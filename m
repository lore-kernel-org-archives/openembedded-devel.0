Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4842.1798097509077913173
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IwxfI1/k;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so419138c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097508; x=1798702308; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=toaldZsZo3kmo8TYWq7GTS3O/9Pc+fkWJHhSbmPc2nc=;
        b=IwxfI1/kkZHwCWaziqzdE+mJmQ1g4dF7aKiME0kD0xNfw1jD+3icOUbR68epr4RBaH
         SAaRvMeJi82LlsYf5xoSR38dyuVxbEX+0OoJELzM5/mw1Guz3ERRk+juk634uVDsrF0M
         lNmb1UwdQpyk2sruN9qFfYnhWLSTeGh0b37T69gQ+r+GrsplkfmSB+HEOz7OK1Z9JfMd
         74Hc0zmAU807yQZrrKdUQpdt7/9p5ooytvvG+3YS5SJePFu4nKFrSqHmmQ8fkkRkt3c2
         apa8uoa4DSwniSJQanxNVX0jHEenIpe/y4gKSR1kUD49i8U5u2zceU9+G6VUTD48CRIc
         Tkuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097508; x=1798702308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=toaldZsZo3kmo8TYWq7GTS3O/9Pc+fkWJHhSbmPc2nc=;
        b=Ttuj70FB2PW0/jMVHIyC+Ib3h/1idgKzA12pIOZBsFZQHJG8cY77r17yJpGHC8hAL3
         hmTIjBOFCmYAU3FkzOUP5rwGfdR+O4iPko5hwlrsbY2c17w8f7/2I+3Z++D/j4xmSb98
         nPxlxR68LBdJFVFb83acc29ztU2qkmSeVaKkj32gmOuh7FNE2XDB37Nsh4JsqTR55Cq5
         6SVq2Ff0IlMLE2KP97YeChHZ2B/COlfsouVRzL2mfl2c30HB0lZ3KBRZOpCX8zulgUux
         HI5VUwSZtcnib5yj7ha/4bXb6LN4i2RO9b3oTh8W7bKXRdVSwwcresdDPx1w/hrfcPcM
         ycDA==
X-Gm-Message-State: AB4q+uG5OFygy1LA/2MwDJ+JPaoJoOh55jLXUjT85IA98kJ66liaDZZM
	8LTsJ3HH70tZKodAIspegvDMbndvVHsAbSTNm1EiNIHF4kl8U9wXzzKnfKyq0GGd9H0sfGIR
X-Gm-Gg: AZFdTZeZIcVX7XECjDr8EX43tzHrfRfLD63OK9zltKcpPIAAfFy37ooCMKpgMMPKP+2
	qKSKwiaA78LYK9dZhAGNPbsh+9aRd1X6Nlagn28PkB89dxCbppFH9zg9FbnA2eDRpbnbf17p+/y
	zwgJhcPI9BDgivc0ARAmmpcgWmCFNL9r3WxAYbp2lpZLdfdkwbZGML+6L/NaFLKHpwZwk/UlA6+
	0gglyv2LNBQ9HdZPCP3WkDmDfvFUgnD7oMKcBFRVkKNSgkoYzt3Hmc4M7+kolPDl211OSpRVixs
	Ipt3cVSoGn+Nmc4YKAD9rJFJ49+M/r7PT5IBKHvYBoy+OYsdoxfGtOw0KyM6JypT+lme3K/QciK
	7+pxxRxYg++p/52HOafbUZ63JbmM00+pUNbWwXeChqPAXdu1L89u4eMBSPj8yypaIzFBz9K3GBh
	85M3K8EcDFZ5VacZtBW4ecFZMVPjOWHlTuvMo9lnygVJ9e9BJjBBYF9zzEYCmyUjVcR0V4KYX2E
	JCwT4hEv9HtJjmxliD3BZ9X7S0iyFSEl6LzJ8BnBI1Q8nYkaDHJbUCXJkR0QGBNcIMoMxFvCyvO
	09JiSMnoNY3AxyPpb21qAcHDzPkxe0LJGi9EdDReJ84wYjEALzz4neOmko34t3LTV86bFgi1r+W
	1ijwMliWZl87+tzkx1unLHf7XLUB0w1DPCYljwONg4nW5lGEEn05wa2pRuNwZlbzSR/+XFiOlAZ
	pGysSswelCmR77VMNOdRzdZztABSzAB9KQwgKmWPwnefdUzSByZMp6J4Y1Yjc0vJScJFaIVv9+f
	m/Fz7CQJbSt02nFmLP4eWWT0ShiZd2pb2M9siIt/8IH5oGtY8qi4fe1N2dQt4oGJeg9P2xcPQrT
	53Tk93ub7GZlVL0BZnMeEqHEAg==
X-Received: by 2002:a05:7022:b158:20b0:1bc:4eba:e2a6 with SMTP id a92af1059eb24-1c9b89493a1mr7043203c88.25.1798097508429;
        Wed, 23 Dec 2026 23:31:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.47
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 17/17] tomlplusplus: Upgrade 3.5.1 -> 3.5.2
Date: Wed, 23 Dec 2026 23:31:22 -0800
Message-ID: <20261224073122.706848-18-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135018
Content-Type: text/plain; charset="utf-8"

- fix a buffer overflow when formatting with a long indent
- fix conversions between date_time and std::chrono types
- fix toml::parse_file() succeeding on some directories
- TOML 1.0.0 parsing can be selected again
- faster parsing and formatting

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-devtools/tomlplusplus/tomlplusplus_git.bb | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-devtools/tomlplusplus/tomlplusplus_git.bb b/meta-oe/recipes-devtools/tomlplusplus/tomlplusplus_git.bb
index 50544b57ac..b9df60b633 100644
--- a/meta-oe/recipes-devtools/tomlplusplus/tomlplusplus_git.bb
+++ b/meta-oe/recipes-devtools/tomlplusplus/tomlplusplus_git.bb
@@ -7,8 +7,8 @@ SRC_URI = "git://github.com/marzer/tomlplusplus.git;protocol=https;branch=master
            file://run-ptest \
 "
 
-PV = "3.5.1"
-SRCREV = "efd80e03356af65c7d4e61c56ffb326b34f8d0f4"
+PV = "3.5.2"
+SRCREV = "2a9b0e63044640a395b332620f55a31b0468c055"
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 DEPENDS = "cmake-native"
