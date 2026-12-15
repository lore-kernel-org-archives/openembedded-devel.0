Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6944.1797372289045862893
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:04:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=aVL3mUUr;
 spf=pass (domain: konsulko.com, ip: 209.85.221.54, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso806324f8f.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372287; x=1797977087; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PNXuA9z84tYHoWEXnVRNC2AdkJHcD/C4DQaybe+VJPo=;
        b=aVL3mUUr6pyS9GeqmTVdvlARGCJ/Mh2XO3r/Grzreq3tLqfoDMC2znalSUF5342h/f
         XEgUGpxXWqDUKOpJzejxksQ1nJComTK+eMxszbDu/gf3gyp+FYZhT9ud79bN4hXwptbk
         tNroFOt7ul8OP9VUBZ2raCbFn751R2n+EmVnA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372287; x=1797977087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PNXuA9z84tYHoWEXnVRNC2AdkJHcD/C4DQaybe+VJPo=;
        b=bx8vKdz5hDd/V8MOndWZcixX8THV2H0tzfHfvPL+Sd3JiHIkrJ/s1BmhRl5PZ0UJQO
         HBtO0v7WrLCl/FNvoOhKuRt5GjogUlzOQGUi2U5KpDYwvyzaLXyr2sU8ihjej5lZV6rI
         Plel6An7ij+X3kD+M22QLpu4Xf51B1o1VReMDzQP/DatHPLEnP1yJzeXk2xqTxyf8dpK
         t8yYqfGw1WCyvtI66IsNZqh84yIORCxLmcGNUPYHhgp5wTUhLv6+YNLRIpgt0RD611dj
         CafvXVqB1eSWIwElTqpLfY8RpMxzTZ9mam4LNB48QramrMthQpgMFWEI7MrVApg2o2V/
         t6Xw==
X-Gm-Message-State: AB4q+uEsNItLCaUrWhyfhc29PAQuo/x5tAGtxrVP4m7RngVsQ0E7Yrc8
	FOXuDGdpnLdl9pO09ZrwKG1uUBz087U7I+FHUFyvMGqE/LtSs/HB/4U2OPcbJIJglIj6Iequozo
	K6qWZ
X-Gm-Gg: AZFdTZdX054W1XXz9njNlbskF1oMw/3BIOW5Po0OHkeml2Kk702ml9tkKybR1JDPUGC
	O1gNRDfPz4zYZLUXcy+rvAft1dOscVn+7gX72vi9qbYaibE1xdXsTOXPsjJS3rFVhBvtB2LRJJN
	xkHEq0nOjozfpQeRs9zcoi+mnZeqjIOqT9NnSBhAxLILZWsWVwG0b9lwu5CWTFkmoUjbMpWVEu3
	+wP62Vbi14+vPCoiBUHWUsCKHdtRQS43rdhCfYP9ZJWxHxuUus4zMGaVLm5WVtJ3rJPf9EBpkwi
	h3AdJ4wGeAv4WPSDi4ECWCBBr8d4LGrfOh4bLSrefSi+PLjt40rdbPRM9fZp3bbIP4+t0VpDBY/
	8U8TEQedoVNQD3tyEckGpTMqPOMCcFAbyxIARzvTWDHozWeuDoe3gndgl9hNoSVDSQjgueBhqPM
	fHF1570Hml8gUL9pzs0PJ2dkMGppPI+wW3amK9TzexteG3BkX5aSIqH4FpCwCFKJOMCdGt+CKhi
	AODY3x68dVzR9oZDVHToRn0J9dLyiPlHw6mcWpEBifOxQsSL1Q25K4DxCqg25spMyEGS+OUgcmT
	bl86Dj4NrTbHLbTTt149KzkIj/pCOT5xUdnKS6DN7Rs3w7fMGq5u1SIubVDF42YEOWIK1wXX1Fm
	toDu61P4Nl/PE5NqZENb7DKIYSpr9TCgcaU6slyv7/Qzwoz5gDPqmIwI2iBWa0eWd89fKqluyOC
	o=
X-Received: by 2002:a05:6000:24ca:b0:4bf:2f54:8389 with SMTP id ffacd0b85a97d-4ea5bb7e164mr1125271f8f.9.1797372287676;
        Tue, 15 Dec 2026 14:04:47 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:04:47 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 07/21] python3-grpcio-channelz: Upgrade 1.86.0 -> 1.86.1
Date: Wed, 16 Dec 2026 00:04:23 +0200
Message-ID: <20261215220437.827542-7-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:04:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134493
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.86.1:

- Core: normalize HeaderMatcher names to ASCII lowercase and
  restrict DNS exact SAN matching to DNS SANs
- Core: support signature algorithm configuration
- C++: add ML-DSA to the default signature algorithms
- Python: clean up AsyncIO server callback references and string
  decoding

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...cio-channelz_1.86.0.bb => python3-grpcio-channelz_1.86.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-grpcio-channelz_1.86.0.bb => python3-grpcio-channelz_1.86.1.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-grpcio-channelz_1.86.0.bb b/meta-python/recipes-devtools/python/python3-grpcio-channelz_1.86.1.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-grpcio-channelz_1.86.0.bb
rename to meta-python/recipes-devtools/python/python3-grpcio-channelz_1.86.1.bb
index 47ad9a2ae8..b9b2f620d0 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio-channelz_1.86.0.bb
+++ b/meta-python/recipes-devtools/python/python3-grpcio-channelz_1.86.1.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=fe8c552b7748e45c00ac55ac0257f6c9"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "c7342a2ca5ab821051b04ec23e82d4e384a36b2fc2c6f5f0f8fca662268645fa"
+SRC_URI[sha256sum] = "7cc421333deec393f4773bd2d511b62bb20b2ecc8a7ec69388cfd2a221a633c2"
 
 DEPENDS += "python3-grpcio python3-wheel-native"
 
-- 
2.47.3

