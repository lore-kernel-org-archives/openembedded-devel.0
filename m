Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29950.1798694631327512670
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 21:23:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kDTjNzVY;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab58f2d41so18341410eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 21:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798694631; x=1799299431; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TlHhLy6rTeRf8ti9P1T4q/4yJkMKv8cMoH8BDMSeacs=;
        b=kDTjNzVYLZpgsPlm5C79a0YN7nJZzAowrGGZLCGJRbLr0zbSiyms+6CHeWC9S8Vz9F
         J/TvKIlVsmDNA0eYvZC+3SH7ckgBQVc1oLN6GjsPDeOYVedRQCLyPY4ugZGMPNGb+9SC
         daC3nDr1zpanOJ1x0uq/zpmcwdGF9gkcSTh3uKf+wDXZe0i0p7KWEv/Wjs7/imo2ZjRQ
         GgPpN3Pb8rpG2cXybQ9v51gCfvMKWCnTtHczBs4/WCwGsduczkkI5BguI2Br2SBB/zVp
         R4oCIrN2AS4xpSC9S6A1aGQaqO/q60K/68PEa5AJpLfMKDVSnnF4Rfr9RGp51aevgJRS
         m2UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694631; x=1799299431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TlHhLy6rTeRf8ti9P1T4q/4yJkMKv8cMoH8BDMSeacs=;
        b=CysKcbiclI6abpn/dOb/qa/7JU8Oov4baqgEd6sdXbTNz26I/SDjWKCOxBlf0nKtqa
         OYyUP9pPr6lyarOgVNy7oJ71O+61C1uH5HDoCoW6fFtI2XyyMFxXb0Nl/ZzkmxyltFpY
         pOzqPhjKBveFLGCNqptAr5meLl3E1WljklIwc+i2uViJ8w9EraNA/ZS7kTbkRfm5kBVY
         7LReSyuimd9QoJ6kUEU07fvwpy+GlcxGik2MhGW7slMaymTsamCTEqHGdAMV9sSrc8Al
         bjX/X2pxYjVnjuLbz/cB6yFUVCa9BV/SrI79JaKHTJDRa0u0arhtagcQW3nq7Yy6Q4bv
         bZaA==
X-Gm-Message-State: AB4q+uEuqsn0ToLKKnbcq1b0IOeMDHKl54ad1egOCnhlEQaqEtkBK4X2
	fGAttZfYhcPG8Nzk8ywHhDML2yUcBR3f7TQPC8MtoSIlTBRJU40PrDmTFEgBFxrRChI=
X-Gm-Gg: AZFdTZd8ixnEkELCXAqw1giVkQgnAhQrR72kRlWog7DQhhfMOmnoHHXO5Wm42gWOvHA
	YHjFs06fhYUu4ZDqRtpMlWobskDZu6MspaPfnm7Jr/YanqFQygloU48Pt+hlZiGS4sDfBlhBZFj
	BJM2/RT4ULr3MyPyxHtZEdT1Beg+Huwh8za8VbSH/6urhzxmqh6RN0oWGde3kf1UPEO9mPBrnxP
	iOA07Yrc9DGGrg30pvV/hhXVjULFPiUa/7GC7xKkTYUsX9C9BW8baKoN5QWXNdDuvPOZgNxWaD9
	hXaXwAwwIupDi0PF9AiSHnjZmBOpJIlDrSroQrHP/zC9crv7/dXKFogBtqCyOlLWZyqAvjzFkpC
	xuwOkMLSefQ9kO8SCmH5uaU66m/yzLEgsi5D4cQF+smy5zMtSG1yIkeVUPCXrVMq80yDHAAyeSg
	/SNqgLjzJYOGkQZkGa0Ca13SW/iefK5wyDaq9O5ot+KXKUQ39NZSgel1nhiHSxWP53j0I0gI1wq
	ks8AAVV2hUj0UbX/cx0p0/yqH7j1Y3RnPS29WvlTZ/kVey5KCx9sM9C4eY4HrV3nsQzIgcWE4hV
	SFeJjlF9YXbUDIJhAeqryIV1LLcCkW50ONwIQGHM2VDO8IJO1l1mnUDjPXec63RbtVVf6TWeZaE
	Zjv0nVwmBbLt0mRdH5lT60sOdqq8zE8YYCtMXyuQpBCLw98G3TYM48xg/e05K8hY91QD1m0yIM9
	jaTc/cMZm4HExxVqaVRWBqoqJp8vMSiSUa7pPRsLGOumIiyCj9SMq26D24vYJyKqFSlb8HxzuKm
	/km92a3YyzkDfkNaQAz2bKiR/+3vXKYfifzIwQj672grODxdzkz74f0b9nM3wMl3VLWgnFgVb0c
	SskGq0L+2+6J4t/HYPwcwhSjDQ==
X-Received: by 2002:a05:7300:6d06:b0:38d:a31:3aac with SMTP id 5a478bee46e88-38d0a313ec9mr42227673eec.11.1798694630594;
        Wed, 30 Dec 2026 21:23:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm66857791eec.27.2026.12.30.21.23.49
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:23:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 2/2] grpc: Upgrade 1.86.0 -> 1.86.1
Date: Wed, 30 Dec 2026 21:23:46 -0800
Message-ID: <20261231052346.1581252-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231052346.1581252-1-khem.raj@oss.qualcomm.com>
References: <20261231052346.1581252-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 05:23:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135189
Content-Type: text/plain; charset="utf-8"

Matches python3-grpcio, which is already at 1.86.1. Notable changes:

- The TLS signature algorithms can be configured, with new experimental
  C and C++ calls (set_signature_algorithms).
- gRPC now sets its own default list of signature algorithms instead of
  using the OpenSSL one. It adds ML-DSA with OpenSSL 3.5 or newer, but
  Ed25519, Ed448 and ECDSA P-521 certificates no longer work by default.
- TLS writes are retried when a large certificate chain fills the write
  buffer, instead of failing.
- xDS: exact DNS SAN matchers only match DNS SANs, and header matcher
  names are lowercased.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-devtools/grpc/{grpc_1.86.0.bb => grpc_1.86.1.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/grpc/{grpc_1.86.0.bb => grpc_1.86.1.bb} (98%)

diff --git a/meta-oe/recipes-devtools/grpc/grpc_1.86.0.bb b/meta-oe/recipes-devtools/grpc/grpc_1.86.1.bb
similarity index 98%
rename from meta-oe/recipes-devtools/grpc/grpc_1.86.0.bb
rename to meta-oe/recipes-devtools/grpc/grpc_1.86.1.bb
index fd6485c8d8..5ff07c2590 100644
--- a/meta-oe/recipes-devtools/grpc/grpc_1.86.0.bb
+++ b/meta-oe/recipes-devtools/grpc/grpc_1.86.1.bb
@@ -23,7 +23,7 @@ RDEPENDS:${PN}-dev:append:class-native = " ${PN}-compiler"
 # Both dependencies are mutually exclusive
 # RDEPENDS:${PN}-dev += "${PN}-compiler"
 
-SRCREV = "a7de7690dfd1a3d94cf77d36399b18f35cf94052"
+SRCREV = "a06dd0e97b42bebc077fb49c369bffe8308c578e"
 BRANCH = "v1.86.x"
 SRC_URI = "gitsm://github.com/grpc/grpc.git;protocol=https;branch=${BRANCH};tag=v${PV} \
            file://0001-cmake-Link-with-libatomic-on-rv32-rv64.patch \
