Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13702.1796875478367844245
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MI+vwmrH;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386ab9ab619so2889505eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875478; x=1797480278; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cz+h7gfEmMchvQlX/BOYWtJARs3uAvx23w7Sw9NUglY=;
        b=MI+vwmrH7MTFIq3zeep/Pco8hHjyFviBmLYc8/ZwnYLUbZKPTDdqrUeI6zJhljaML4
         LDHkOmXCCpO9ilP77roCIPU4/OoYnPFOw8wqPZ+pwiwxU624HiAH60WQuCAxHutGSsBc
         sqLzBt1W9FyNfOOAV8WHHam60/1vpyOSYmel58HOUu0Ng6nOZXuwAuhzIIhtfRmfPxKk
         J3ZBKVPPqc9rloVDoD8APXMRZLFlDQwqfLIXejp57nziT4evlp7r2ochKngbVgbEB5/z
         HVDJ+S29HGeoSpUVl3k/q2XPgINTIUpKIffrwYmBkpNAVp5GT18QgEpGvxcYWJtzgZ4b
         6uZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875478; x=1797480278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cz+h7gfEmMchvQlX/BOYWtJARs3uAvx23w7Sw9NUglY=;
        b=e6j1lHcxns/bmN6YDzSmhQR1Eqq02Lt3muZ4K1Ik3iNLxK1gyAKfoiuCfJnRqIqnL/
         fQT5xDN7IDuv2cCgNKNLIqvwpQMo97SY7V1BVPynGGm4JACKaNTwaw4woz9jnrHUMyK9
         UhVuZ81vOboS2ozaYHbpwncrBfjV/lWFAh5EYB4S6JngvSHgqV60AaAV3psA7xDytfwi
         0Fl8Xco5e5zVpY2tnQrRqClhmoeyP+CiPNVSRtDYTNOu6TsYw6odIiXnS4+Z8iqQFYGZ
         tYuhv0Dt6/S8aKosUcQOjj+gOiTJIGw+ItcH/RMsmSJnEFJmQy3/URB34VE4XLTRgZ4d
         JtUw==
X-Gm-Message-State: AB4q+uGEshLPtgpL+wwJeaDRT3YpnYQ0Cg81mofiH1Ze1/jTlHTPdio5
	NHvV7Aeu6uvlFapIw234+BQShJvT011ChYLCyKUpipYxSQ3BRUzLpZAN2+6AxLMLip2PdA==
X-Gm-Gg: AZFdTZdOXaegWoA/g2Tw7cxQSzvnMPIWSo8/ke2tIt/+p+1YxomLKft7qBbnHsvviAk
	2r+CuBcKPejtqGpmikHpAcYDJVZCCAQeZc1vHWmk+Hqmf0PkQSEwI3GeY05P2FQRvUMElZEsmjE
	R+cD2Z3NilTArzPB4jlCL6PELvm3dxe4eNSEJN8i0SnJnXldniX5He6fRoYfpV7FR2seeVvUQvL
	8/ID1oKuO0NzwXWgJxIFfvZO+HzGcTnccHHQxTMoJQVwjyHqL7hu7zTzOIwz8XUnXtm0+o4yyyt
	eLaTDs4Y1YEplsFNzxoYqolZddNm9BgFJaJZWreDCUM5GeszzTk1yhU+Cni9YxJGP1nJZr9uHLR
	dBFC6IKHfPSpCSysnrafdNs03wHGudpze3zpyg/Ai6kLf2/y7THc/IGllHzXX7GtB5/mu7CNklU
	t9QtxuTuSMwhq88YLpHlniU7kVBC0HZ+u/k9NSX92vgGJ1B3ZFmbyzqcAw0ahz1jvWYC4FgQSez
	P/ZTafp79SmrLAmN+7arrb4n8xdQdd27AUY9QOMbR5ISAj+8mcD85BPM3rlcGOdvJwR1ed8pFdA
	gp2m24zQta52VRPj4TZ5+adBdevB/JigyKiCRplQBcMrTf0kpquiMbjw5rrY3WlVI1soHQfCPlp
	RRv4FtV0GizvYQjK2YnOf+Q6Z1RuOp4PtC0YBoyvf9FqgXqczNeNwrZoz41YvuMpAK2IKI+vT4f
	BurX29+wWDBGqpBzZUQfQZOq55hV2u8h2m9Q4x+a+bNvPGxNWD5PJSqayHXC7fdkXMQadKCu5Nf
	Bgi3MahShvD4ERcW6D/I6GHsuXBmgE7rgfo5dQp2zZ7RS0Ytigv8lEt97trcg+3aFDyPDa0dSKw
	T9xZGg==
X-Received: by 2002:a05:693c:860a:20b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-389bc354803mr4798705eec.15.1796875477684;
        Wed, 09 Dec 2026 20:04:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm18470247eec.27.2026.12.09.20.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 1/9] capnproto: Upgrade 1.5.0 -> 1.6.0
Date: Wed,  9 Dec 2026 20:04:26 -0800
Message-ID: <20261210040434.1701628-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
References: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134272
Content-Type: text/plain; charset="utf-8"

Security and bug fix release:

- KJ HTTP: validate the request URL and status text, reject whitespace
  between header name and colon and obsolete line folding
- schema loader: fix struct validation offset overflow, off-by-one write in
  the validator, validate group scope identity
- limit nesting depth when lexing textual schemas, fix segment size overflow
  in message readers, clamp the RPC Exception type enum
- WebSocket: reject RSV1 on control and continuation frames
- kj: fix non-atomic reads in atomicAddRef and futex state
- pkg-config: install kj-tls.pc only with OpenSSL

Upstream released v1.6.0 from a commit on top of master without a
release-1.6.0 branch, so fetch with nobranch=1.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../capnproto/{capnproto_1.5.0.bb => capnproto_1.6.0.bb}      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-devtools/capnproto/{capnproto_1.5.0.bb => capnproto_1.6.0.bb} (90%)

diff --git a/meta-oe/recipes-devtools/capnproto/capnproto_1.5.0.bb b/meta-oe/recipes-devtools/capnproto/capnproto_1.6.0.bb
similarity index 90%
rename from meta-oe/recipes-devtools/capnproto/capnproto_1.5.0.bb
rename to meta-oe/recipes-devtools/capnproto/capnproto_1.6.0.bb
index 1149913c2b..bbfaf5b9af 100644
--- a/meta-oe/recipes-devtools/capnproto/capnproto_1.5.0.bb
+++ b/meta-oe/recipes-devtools/capnproto/capnproto_1.6.0.bb
@@ -5,9 +5,9 @@ SECTION = "console/tools"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://../LICENSE;md5=a05663ae6cca874123bf667a60dca8c9"
 
-SRC_URI = "git://github.com/sandstorm-io/capnproto.git;branch=release-${PV};protocol=https;tag=v${PV} \
+SRC_URI = "git://github.com/sandstorm-io/capnproto.git;nobranch=1;protocol=https;tag=v${PV} \
            file://0001-Export-binaries-only-for-native-build.patch"
-SRCREV = "373e61ec89e2359f1c362e9b2eadc552f4779306"
+SRCREV = "32e1cbc716342d1cf8b196e8cb0f3dcb00b9aeb3"
 
 S = "${UNPACKDIR}/${BP}/c++"
 
