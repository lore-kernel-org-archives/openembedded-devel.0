Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33245.1796207060452406990
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 02:24:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ekIUdWmf;
 spf=pass (domain: konsulko.com, ip: 209.85.221.51, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so7724550f8f.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 02:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796207058; x=1796811858; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iCemfYPgyeBn3zE3tL3j6bsm7uvYsLtPDgZI721R+xQ=;
        b=ekIUdWmfFUKcuq3Wy4P45uwaGeTNVKVy27dkrQocGp4om5nCUG4W83Afxs4dm1j+j2
         qEXXAcQ+3oMWTdpZLe1nVNMm5D0JKdnrUrrV5pTxZA38EcwWLW6DM4eHsA7obue2K3uH
         4pvtfX5x8T/W5pOfYDzHPmbKY5BnUNidCuuN4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207058; x=1796811858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iCemfYPgyeBn3zE3tL3j6bsm7uvYsLtPDgZI721R+xQ=;
        b=QpHcPinNUamJLHxBSZWrV2G17F9uUaw/neW3NzmlsbIvNScQ+aUKO8C8qqet6hWj51
         qiX02C/2YVSZd26PB/WmNQyN47ngpaAn+eVMFURJZ7gh11h458LNxKN0ym+9vHyelSpO
         E5B8bYJ4QzAo06jFrymXovvPtTia1bRZn/sVwFdh9v3ZFvQADZUK12zkJ++9zfQBZ1K3
         dx3yvIXvW/m8sXBvWW1VYbRuNzVTU3LKBQX/oUQU+AsftSC+VBqfMTHa/5zettRPjIPS
         +oa4bluaUaoPq8gHCut1rGMBc+tRqDSQq36nj/DXvvhU4me6Vm1MV57I+8EV5l0nN9wr
         tuSw==
X-Gm-Message-State: APuU4Z/qxo8EA2ipH6BiDAJKo13HaU8MqsXaCHzZh6nUfgLvmYf30uxW
	Le8dIlj3D7YfKazeX71gOzyHZbvHdVfALcjpypBrYrnK/AsT91a01v3uyjUPvV6AstFMgWHW8co
	Djiuw
X-Gm-Gg: AZFdTZedkvfJuwz9zNAbazq8Qy3cIPspxGd/lOH5Kz34hRSrD1032RrAoyk9XdiIGbN
	xN8OY2fCkaJCWqqdNAkUGO7lpJj6vou8WB4iIWqlnQ0XgUVZjohXN+dKkt8yAlIu1ZQpjyJdVGB
	j+lWbCRehbx2aejUrDgMIvTxl2G4mrn+XskQjEN5966PV8KKmwWbtIRMJ7JtUveFNgVdiO5Xdsi
	hsQUxIVg9rqJvjmhQKtyxBRlhrIt6bdUbw2XZdFSKa/91Huzwpl/gg5WZgtA76Np8/RebCDjwft
	UNsPo06KN1+RR5ORxUVs8AecvdbpWEOhnAjhUC0qhHVtYVu2K+Cp9yBEWpHLC53iRu3RgiRrW+h
	Bu2jeB7i4ld6naJfSqnoqOU5gSzPoV2i+bf21qpohKisKeNm5D+ke2Q+4tq1dkTYHgAZY3xtRV6
	FdRW3z3Mow9S2IgMbhCoFwtC/wogb0bHid8H+xCyYNEXHWb4csHT/JP3M33SE44v1HtxhPY+q0m
	oJW1AR1q20sdcMkqcoudDugx+MR7xggMFK1pW66ajrKyeyBToWruyvTdCyFp6Sh7Js0cFmaYBcu
	huTPjD9JIlnQ8lI+TBuOlVsHA9oj+vqao1XL+a58FsNUqp51k3C1jnQHuFY9ZRWtWRl3h/DUszO
	wqUS5sCyoliaM+GGyskqVE/PJmv+7eXC0evFi9UXq89GmI8/Dy8E64w==
X-Received: by 2002:a05:600c:4585:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bb8881b8e4mr816141365e9.17.1796207058640;
        Wed, 02 Dec 2026 02:24:18 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853ca452sm1030949455e9.15.2026.12.02.02.24.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:24:18 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 2/6] gsl: Upgrade 2.8 -> 2.9
Date: Wed,  2 Dec 2026 12:24:11 +0200
Message-ID: <20261202102415.431921-2-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202102415.431921-1-leon.anavi@konsulko.com>
References: <20261202102415.431921-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 10:24:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133827
Content-Type: text/plain; charset="utf-8"

Upgrade to release 2.9:

- new implementation of gsl_cdf_tdist_Pinv and gsl_cdf_tdist_Qinv
- specfunc tests are now more robust against rounding differences
  on different platforms
- gsl_expm1 is deprecated: use gsl_sf_expm1
- Bug fixes

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 meta-oe/recipes-support/gsl/{gsl_2.8.bb => gsl_2.9.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/gsl/{gsl_2.8.bb => gsl_2.9.bb} (79%)

diff --git a/meta-oe/recipes-support/gsl/gsl_2.8.bb b/meta-oe/recipes-support/gsl/gsl_2.9.bb
similarity index 79%
rename from meta-oe/recipes-support/gsl/gsl_2.8.bb
rename to meta-oe/recipes-support/gsl/gsl_2.9.bb
index 88e03b623a..9fce81f39b 100644
--- a/meta-oe/recipes-support/gsl/gsl_2.8.bb
+++ b/meta-oe/recipes-support/gsl/gsl_2.9.bb
@@ -1,7 +1,7 @@
 include gsl.inc
 
 SRC_URI = "${GNU_MIRROR}/gsl/gsl-${PV}.tar.gz"
-SRC_URI[sha256sum] = "6a99eeed15632c6354895b1dd542ed5a855c0f15d9ad1326c6fe2b2c9e423190"
+SRC_URI[sha256sum] = "9af74cd9f2dde82f36eb9bab12b6c56e408f2f635f56e0b117cb29ba6dd1b31e"
 
 # GNU_MIRROR resolves to ftpmirror.gnu.org, which round-robins to mirrors whose
 # directory listings are not always parseable; check the canonical archive.
-- 
2.47.3

