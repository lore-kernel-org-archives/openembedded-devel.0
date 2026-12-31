Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33515.1798716682769765135
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 03:31:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=d3HAuoqo;
 spf=pass (domain: gmail.com, ip: 209.85.214.173, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f76f7542edso56545095ad.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 03:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798716682; x=1799321482; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aFOwGMdP2AYx0KucHn7ZW8YFCD+52RJV3ztWYs8MzTE=;
        b=d3HAuoqoo57nd0+vu/4JB0zzeFdNOf5nP7yH+ZxoQyPlRB97TaeVvKHYQ7wEj0T/W/
         EOsl/sRTlp/U46lEDuP6afGZGMsPYui56uqOkKMPV5G8YqP0u0dskRNRmfTLtLyyN6n8
         qD9MxXDxn33y0JFFcIXwqgWodOT+Ov9DBffMjuJECP8yfBeYoabF9w6yu/Jh7otGUGm0
         VO/fi6k2hvcpNOQVx7vFj4W2dIZFm1CCis/CEcqqPeU+RvAvslvOCNVe8k0KEilyoih3
         i9BID4VVAk7APbqgVCbpyFI45jncRJua8BMvF0FQFE13XsL1jFg6SEaElvtbc2iXfvGs
         LoOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798716682; x=1799321482;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aFOwGMdP2AYx0KucHn7ZW8YFCD+52RJV3ztWYs8MzTE=;
        b=ouye5bRql+ZKlrg5/KaiLpR30Sm663y0w14RSLuU0DDqvz/Dt66xN5QgmsCqp6CqOE
         l91fDKLMLYhOHJpdImcm44GnP+VDST1Vc9QsDFdgQaU/FDBqkz3QccPKVSISUTFCSVFR
         +x2Xieqh+jbvQaIKKgF4VGk2eYLLLm3uC2Q55CLhQd78Ow8t0QH0xMVgFFC1jfJsHNcX
         m0lP02/ChBRYhcnvKiJxzK7BZfhcPl+5b3BlO9NaVUZaTwz+DQWB8JGBMtOrs3MFNRwv
         s+DHFTy2xSUrxx3ZcAtd2HuXh0SSjmdjoUdEMNc5vcXMPWtTrtPlaTTsoVv7vrcBJNT4
         9QLA==
X-Gm-Message-State: AB4q+uHjSOShEyOB/dvu2P4lt/ZFnmapROfYQSnP+EhpyuqOyQF9r7Dt
	f4autY6n9pLXGjNaOUZP23qaastLslF0pfMMaXoEZ8aUbBlxhE8QizkCnBpXRA==
X-Gm-Gg: AZFdTZc8YUZg6oF4ZqS3vx4huq8MVrdUy95mK/SlUH6CsZXdeMiCUhyuhJEthnBMhWs
	qLE+g2MXr6HjMDVRiTmYGk4XHszgLheyr67JuSnQ0A+KddXIHZc3LmkBPG4WbBNchmTeLCzd3Kn
	zb3FFcOS50gncFIfLy2WY8QApYpGsKRIjBcC3QS7/9EkDJxrp73cOPccKdEx8B8W52mm6nFaom5
	VJr0oYAqfrcl5b9xGr281YSwHfGRJUeLW0aykcvybjo4K+/nfoW1RgHvzXNQVwGuFA0aCmPrK87
	D/uifOlrChNTNKxHEKkttE7GwFB1z3kNHAyMk/+//CVfAQgj/D+HjPeiayk5Y0q9x9ranQg/JJj
	cDstbBij3R6pgozfF6nMm1QVJILxSUm3S6mky2YDckp2j0jQTqOoOoMN375EM3GCaLAnWyX1k1f
	eCCTJoNCkSxzi3y2GWYsolcsJ1KEp1eCGl16b6du0DDv8NB9lcVeyUVXs1pzri7VusypcNYWTUd
	FVZlLEnDi4PqlCU4PhAp7mIchA+c2s6dtOfGpUooJykxrUb0z465hspMHOvXdGGNCIkNunQV5wH
	UzoikQjdGEie4YU7MnKLqiHH5U+K2XV9/jqDkaQJX2WgE26Y5sriHBErloVwKCTJVRcMChAi//v
	L5VfKu4GqEbTO3JPsMbA2vn5i2dYkEWVOJbJOMHy8HxD+
X-Received: by 2002:a17:903:98f:b0:2f7:523e:5fad with SMTP id d9443c01a7336-2f7723811bfmr238703505ad.48.1798716682015;
        Thu, 31 Dec 2026 03:31:22 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm219994235ad.76.2026.12.31.03.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:31:21 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][PATCH 2/2] ntpsec: update UPSTREAM_CHECK_URI
Date: Fri,  1 Jan 2027 00:31:07 +1300
Message-ID: <20261231113107.2427016-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231113107.2427016-1-ankur.tyagi85@gmail.com>
References: <20261231113107.2427016-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 11:31:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135205
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Fixes:
$ devtool latest-version ntpsec
...
Logging in as anonymous ...
Login incorrect.
INFO: Current version: 1.2.6
INFO: Latest version:

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-networking/recipes-support/ntpsec/ntpsec_1.2.6.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-networking/recipes-support/ntpsec/ntpsec_1.2.6.bb b/meta-networking/recipes-support/ntpsec/ntpsec_1.2.6.bb
index 9e2dfcdf8a..ea173527af 100644
--- a/meta-networking/recipes-support/ntpsec/ntpsec_1.2.6.bb
+++ b/meta-networking/recipes-support/ntpsec/ntpsec_1.2.6.bb
@@ -19,7 +19,7 @@ SRC_URI = "https://ftp.ntpsec.org/pub/releases/ntpsec-${PV}.tar.gz \
 
 SRC_URI[sha256sum] = "8023beb9a0c86a93f0bf94d43fd388c71a6fa54d80bcbd747d899915191bb592"
 
-UPSTREAM_CHECK_URI = "ftp://ftp.ntpsec.org/pub/releases/"
+UPSTREAM_CHECK_URI = "https://ftp.ntpsec.org/pub/releases/"
 
 inherit pkgconfig python3-dir python3targetconfig systemd update-alternatives update-rc.d useradd waf features_check
 
