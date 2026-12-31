Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26844.1798678719365924527
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 16:58:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Cjy6dhCU;
 spf=pass (domain: gmail.com, ip: 209.85.215.175, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce4b5e2cbadso755796a12.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 16:58:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678719; x=1799283519; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSGNCbvj5e7JahAvvcJD46azaE5FsqHOVFqyU6z3HYg=;
        b=Cjy6dhCUcHKWi2Pa8bhuRfenNov96amqfQR9YOTggxn1KzMsiABJSNa88S+rPu1l/V
         Ckuu7+LJXRtmrsb8soIZHi5+CCbk/JJ2cz8usUVCmI11YvMvntqXCeR7msgI0j5qnPyj
         ZehEI05DtQgzPJreZ4PEqZ4FJa9imfcJxY1Shp4hoT2pTYiKoPVZTiHviIEAsZjR8ULd
         XZnLjEHg6DeuQdX3uTob+vPkBVFWlIENG80rw7pJEGBNhrfYsumvs/kE5HU2/zjCIbWr
         C538zCiPldCtKkrpIZ4Woy6h8NwQVrSf2sxQDYUEX1dhsBQhQNkO/jRu1l2YMzIavN27
         s6Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678719; x=1799283519;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iSGNCbvj5e7JahAvvcJD46azaE5FsqHOVFqyU6z3HYg=;
        b=q0mRquW/1D16cPzuVKd+nVQexh7SzUdJmKO24Mq3tqBosyQBisCQyPZTemE3ppRIPd
         v+UrUlImD7qV8A8OKBvSvENMUgA5sTk0Szv/zNl3mJ+/HYTD4ZNQh8nTtM+dJjNpbkeM
         BXXLpsPVLREyzEueJ8iV++D/sy4uFjq62RT/GhzZwPRLE1SrFF3ktn2aLjEJw2EJFcog
         t2vRqK0KFolGGOIIHAsOK+LpN60N8CrKuGbPv8CCHmbIuJwRgNJBA9x88ITBxNqAK4He
         2PAtGc67znhNm9TYbBb0PN1fzIpokMhAQZYhmqvlDYFcj3UQdVikuyYs3rUC4QKcTt04
         c2pw==
X-Gm-Message-State: AB4q+uHDLfZ8cbWUhVcjt8nxJXvsaq3fcBCW9eTrm9hR3MA8yI7Vr9Lc
	xeBFWdHyh/d+H/1i6gc29dLuvNtMdhDEpKlIZg3452RAmySyH65ORZrbASGFnKeE
X-Gm-Gg: AZFdTZeAICLvSaYvf6vSMtnAljm+OjuNf5PQPgJeU3Vn2JepR5WBY4AfTNaSZAZ2I2X
	QQls69RO9hwiNZuikwykcuhuOftOc01hZgxArfAugytJ70w3pRXYTJtL846i92HXEKeZhGBI/HC
	MYnkDI8upaYOk6EoopWdphqWBrjMMrPoG/7ngpx68EI9bjzQcF3eSCuiKp/KCKLQ3du8duCW0Mn
	WZNOGDEcjM6Al40gLTGxNmcdZ4yBgsjgqmQitnFTBS1YFd0AqFJpVe3OIKV7ibH4gFysDmngCuG
	s+OtNEIuQ6fnLwEl+ntazaHPaHyg+NWmrH3WgPU7vTi+P90xptDWAqoc7lRmIn5KbvnmUbCFZlo
	JF96dGx7FVzfTPorp38i1NrZcJHCkAH1Nc2j9+8Ymr6E2OdEPXOqt2z32yH13wMhYeGwdlr5C6k
	DK74UGM5+HtGaXlv1xfmEETSHtYA8TwQNBPNidNfGskntJZHrSJcMI3AwvXWYKoIjCkiYK3nAfX
	AL6r9YyhnPUEennBEaANqvydhaFlOGdjgnO50D8PdMwu5xcDu7dmwDHZmjE8oTaBt6QMOVcX2JK
	6SeeYi3N16OYWPYv40u8WHYOvxdgmm6oXDuv5xNkVgoeHJx33ceaIJMGvZrATZjQ3ValObVF0Lr
	bt4nRbXcB/cgB+1CJM+HjSReA0W8/NF5E05v2phYZ8+ld
X-Received: by 2002:a17:90a:e16:b0:3b9:b6cc:380f with SMTP id 98e67ed59e1d1-3bbbb7d3e3dmr15811221a91.41.1798678718672;
        Wed, 30 Dec 2026 16:58:38 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm11954337a91.4.2026.12.30.16.58.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:58:38 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 6/11] remmina: upgrade 1.4.43 -> 1.4.44
Date: Thu, 31 Dec 2026 13:58:07 +1300
Message-ID: <20261231005812.2017834-6-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
References: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 00:58:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135179
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://gitlab.com/Remmina/Remmina/-/blob/v1.4.44/CHANGELOG.md?ref_type=tags

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../remmina/{remmina_1.4.43.bb => remmina_1.4.44.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/remmina/{remmina_1.4.43.bb => remmina_1.4.44.bb} (96%)

diff --git a/meta-oe/recipes-support/remmina/remmina_1.4.43.bb b/meta-oe/recipes-support/remmina/remmina_1.4.44.bb
similarity index 96%
rename from meta-oe/recipes-support/remmina/remmina_1.4.43.bb
rename to meta-oe/recipes-support/remmina/remmina_1.4.44.bb
index ab48dd7c89..a5fcafe636 100644
--- a/meta-oe/recipes-support/remmina/remmina_1.4.43.bb
+++ b/meta-oe/recipes-support/remmina/remmina_1.4.44.bb
@@ -26,7 +26,7 @@ DEPENDS = " \
 DEPENDS:append:libc-musl = " libexecinfo"
 LDFLAGS:append:libc-musl = " -lexecinfo"
 
-SRCREV = "7be0cf2348d149c6bf5bd882fe91d3bec7d6aebb"
+SRCREV = "03bb026b5fa1646115d1775367ccbfa27ae598cf"
 SRC_URI = "git://gitlab.com/Remmina/Remmina;protocol=https;branch=master;tag=v${PV}"
 
 inherit cmake features_check mime mime-xdg gtk-icon-cache pkgconfig
