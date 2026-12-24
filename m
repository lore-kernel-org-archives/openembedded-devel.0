Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4832.1798097497925945412
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=tWiXdjRf;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3663384c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097497; x=1798702297; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EHHYebFvyPDIJSbBvmzBcS8vJ3FL9MhDSr9YkvIkdPI=;
        b=tWiXdjRfcwvgeujaqIpalipTQoVJAwJAdrYQTrRcCtyuc4F+47MXs1lkxo8cZhH858
         hGpuzVB4M8tdlsRGYE+f1IJ6Y1ZQJ7ymzfCqEcD4bIE3eBAOBjmOZd0cGkTKrJgs5PPw
         LRPMdFbZIcAzg43XpeCSRoYdIE26aHLpxdKyX0L2xjOPLtMP26g3Sc8rYoy1l4yxPTRS
         BEn0Px8Ckcw41nRyVa3O5cDpCtm/J5dLgpEhGEIrN7ykeMHBu4xXPNClWqQNE/sBD9Q8
         kagky+4VtTJsJc4cTMkLj2gEBP+MNJSVS7YvQsIJlSAa3xKR9F2QeAsbUDER4SYW/tqM
         6Ndw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097497; x=1798702297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EHHYebFvyPDIJSbBvmzBcS8vJ3FL9MhDSr9YkvIkdPI=;
        b=FXoAMk1JD8wpB/QyQdvBhnr9bW7nc/k3jtQYWNe/NtkSKCnSaF3fOCR6Hpn6/Xbf5A
         n85yjEHPLLZ4x6FNwHad1WfA1teA46mux52I3M90cfN24D6gWI0tLBREcFAt/hN3gXFT
         a5Eg/JXut3HdHRGp2gSjgkWhR2x41S0xKdWOQKmp86Pd7JhqA2BiWbhQtTYlXGJzBAYP
         00XGiI8OGkjLMz05AQIsVh2Rk8m0WT+rDSgaKKyjWn8t8KSxQF3+ceC8tHtL6Iwm0+Xs
         BWtSN3F6WH+rKiHtmj2j0a0mY9cN9DdxT8pmdu+400Feqlo9FnPCaP9W+TvUkdzULt53
         lmig==
X-Gm-Message-State: AB4q+uE5ivi+v1KQzZiyRwziqiJVrFIK5S5LTICGx2zaqZpp4li1fQiI
	t6rcxob5sFnsjsv1O2F+6abV9fX5gYWWdYCZKYQV+n5UY0NVsFHbbRfJsIWRiOGbrJ+3GiDS
X-Gm-Gg: AZFdTZcPW/oviEc8r2CCve/9BDK2riJXCzUhVOYBtYLtbrZuifRAKt+nuTE9Kutak7Z
	XUk7LXL8VXYKQBOTOZJK2Bt+8a9umMmoAy+gTe+Ssk6c3YmW8XIPHaXbnx+3qMtJ3xM9pxSSLD/
	+My4rx9rwDE2aNQYlCJb2XX3dDRM9zViGSyrmi8zVt0n3O6DzjfNS+sMeOqQViqfTaX95A2+jGy
	s5921fdL/n+pHzgjxMWrCad3rmqiH6TaMsj9+K7DVWr6U+ElFCB14H8x9KS9aziQcGHkkI1bAkP
	ocksYMqcHYOzTUUY6hWOsaH6DaNDzst9VL9EuFWfeeVd9f7C7mWtpu3EQHJerXIsbmp4BnjlonN
	hb/KlyQlzRzZfWZlmW4qzGmTfXeVFJ3ASG+2v+YTiy988dUK4g2T6vyVal3+yQYohBMnCegyFOO
	xnSvABj5qtzAJknaJloi93Lslmp3MiK4XeD3oOnvXH+gHBHqWP7PiVok78G9V+WI7GA6zzpuYDZ
	fO4lmzf3mfDrl7U6/iDcVJ+LXxkaNF1wDz+eOAeKgOMtpxcpDA2OpYqJrSmQafduXeZED9626yJ
	flGFk1sYS1TLvyPAc43c86/fD0er/cd/bo+YdHxORFoRm66BE+lPYFlz5lA0eQvYkPBEnvx52Cw
	u6QHQ/LQEYW0IVB2ScuEdkOAsldBPBQUM3Zp4E9xR7mWhbvahKEVuR9Agl+mNBFAD8rb4+QxSX9
	RIaIdVu6U4j2WzIkPU/hn/4e2zlQ4ZfC7U33l5R9UOaHbvFF211jV7s9p/ptpjqUwQSxeeBUhpK
	mVRissBYft6OPFI1nxHb9k6057WxammXj+qtzKi9thuf3p/nOkz73kL25OyGTSUinGp213nRdL0
	Ii/JM4NyVCktiGbkXyVKQmbBug==
X-Received: by 2002:a05:701a:cc5d:20b0:1b7:8a24:edc5 with SMTP id a92af1059eb24-1c9b7db193fmr7410908c88.23.1798097497320;
        Wed, 23 Dec 2026 23:31:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.36
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 07/17] bcu: Upgrade 1.1.134 -> 1.1.135
Date: Wed, 23 Dec 2026 23:31:12 -0800
Message-ID: <20261224073122.706848-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135004
Content-Type: text/plain; charset="utf-8"

Fixes a build warning and removes a log message from the PCT2075 init.

Upstream removed the bcu_1.1.134 tag and rewrote master, so the old
SRCREV can no longer be fetched from there.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/bcu/{bcu_1.1.134.bb => bcu_1.1.135.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/bcu/{bcu_1.1.134.bb => bcu_1.1.135.bb} (94%)

diff --git a/meta-oe/recipes-support/bcu/bcu_1.1.134.bb b/meta-oe/recipes-support/bcu/bcu_1.1.135.bb
similarity index 94%
rename from meta-oe/recipes-support/bcu/bcu_1.1.134.bb
rename to meta-oe/recipes-support/bcu/bcu_1.1.135.bb
index ff3c10f35f..401e63d52e 100644
--- a/meta-oe/recipes-support/bcu/bcu_1.1.134.bb
+++ b/meta-oe/recipes-support/bcu/bcu_1.1.135.bb
@@ -10,7 +10,7 @@ LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=884d48c2aa7b82e1ad4a33909fab24b6"
 
 SRC_URI = "git://github.com/nxp-imx/bcu;protocol=https;branch=master;tag=${BPN}_${PV}"
-SRCREV = "c1296a83a0f13dfbfa9e0c6ca4e1835ba3e50736"
+SRCREV = "e17fa3f0e76134377468ed7bf574c0fbab3813ed"
 
 # bcu_1.2.1 is a stray 2023 tag outside master; releases are 1.1.x
 PE = "1"
