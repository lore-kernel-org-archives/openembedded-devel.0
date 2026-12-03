Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11668.1796296690297363326
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:18:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=H1mUuLQJ;
 spf=pass (domain: gmail.com, ip: 209.85.215.182, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so3817433a12.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296690; x=1796901490; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kmnB50IJbxxOrXEvgXfFNIfxbPgedo8EKktKAHf7EVE=;
        b=H1mUuLQJoT4nklNtp/RUvsvFXD+yV9pvCzjSDI24EGsvXttmk7rwQJh4rw7uYP1Ta0
         wwlT4eV4xmMaCxMJXI62rijj4oeDWCkILr/M0owJ/CijiO/Vke18KEVsINQ4ac2JKnew
         cjTnq/rc+AU2p0xsAWg3PW2a+GHaeu6yQihpdBW3Q8FycaQNV3NkuZKjnGu8pU2k3vYc
         sCfwSLonHMakkG169tTbn6g4wRWwS2RfdAQIA/N+VPA17ecYVZyJBTeDxf2DytKmdbIz
         O3J7wkb9RhiyHaT8PmaTCXLATLU8l6FumgvZi3o71nZm3Qfvqt4PhuxeMJr4REhn1/VV
         GJbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296690; x=1796901490;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kmnB50IJbxxOrXEvgXfFNIfxbPgedo8EKktKAHf7EVE=;
        b=gyRqRCbF5CODwIXQ8b8PClS8U4uR3KNmcwcWcL5LgrcNCu/mVUSxsPq08FIT9BUxS/
         WeYfct23TwEOqIj3AcnuyqkWXxfN89HT0pwpaL58LiztnIMPh0eO3Atp9RxS+3H5zxD4
         hazSZZ1KtWqhV0OpArFkCUew/FBX+I+MLyaPvlLkEOPHjLlVYQ+XvPns4G9Fza4ayR2x
         lQpOO5ihCGkTb66+EL6x/ILrYmlNNuXVPZdyZ57k+pLOHdfMdbqukR/eno/hY/XAMQa7
         a8zT4OBsGahhBI5AVkzFzabJQyYadtKMImbtQumhzltfSf90PrQkPwakJErsbMrD4IIe
         w0Jg==
X-Gm-Message-State: APuU4Z+Z5M6zeOxcFqahYJc3Tv5oPpMAaWy7LG/efE8jSZe18jeLL0dF
	1q/CGz9+g+o94eYuCJ3TyCbRV4i+6nMbzuWM5agA94kXaV/1I4U9yNL64dtoCt8S
X-Gm-Gg: AZFdTZfROtNoLa5mfP+toJhagwK+P0v4d5lDB0RR71CwWkLhpEFCP+XYXfsZYg0ItUf
	MjJA9dVGqXcpCTwkTuaYQv5CLKz0NoOgMMFdJSTyTV21SXg1x5wg80ffeUpIU0ezXwPBc17J1LE
	VN/utky8vLSNcPuR00lc7PYj6x6NVHeOXb8CSOnYm6RJhnG0VmRi1w0qX6kOS8ATxnJ/n/QiRl7
	O/gFu4tA2fhjO0TcoK5/DWUj1ob3mpeeRfXC/av7DyCSufJ7wh2m4tvF6//V0Cp15qnpfgU5Btw
	RUoh5lwQ2XkVpwD9g5Ztacx2EOsmElzL336HUheWC6TnzPeOtIbg98CMQU9uv1DQpMPw5Bxo4Xy
	PNvq8zC3+1YnWiY7EZYj53cAPKN6G7b8H03Tdj8+oehAuOhYajIgdVKhYGAciKgVURHcHn1zy0k
	7luWC0Pycbrera5/R7r68US+sp5aykq1zMhY6EJCA+34VFeGVgDqzf2dSxOyki6zHCzIE8vF6Zh
	OgTA7e3jemg3QvHDA/hCoMi3XdL2Azu8OK3CINQBMxUGSHyVac8gzIJ2u8LdBMvfaYqQj667o85
	PNgvlDQMuYDUC0JkXtVvNGug4U3tQzPeuaWMqqwlkwggQf878qHMgF1Sc+7ct7din5n8Mm9Iyfw
	zdI/wGVbvPy6e2uhs/ptvVw==
X-Received: by 2002:a17:90b:2f47:b0:3b5:cf2c:bec with SMTP id 98e67ed59e1d1-3b5cf2c0e65mr1136887a91.44.1796296689712;
        Thu, 03 Dec 2026 03:18:09 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:09 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 72/95] grpc: upgrade 1.84.2 -> 1.84.3
Date: Fri,  4 Dec 2026 00:13:43 +1300
Message-ID: <20261203111406.4182597-72-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133962
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/grpc/grpc/compare/v1.84.2...v1.84.3

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-devtools/grpc/{grpc_1.84.2.bb => grpc_1.84.3.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/grpc/{grpc_1.84.2.bb => grpc_1.84.3.bb} (98%)

diff --git a/meta-oe/recipes-devtools/grpc/grpc_1.84.2.bb b/meta-oe/recipes-devtools/grpc/grpc_1.84.3.bb
similarity index 98%
rename from meta-oe/recipes-devtools/grpc/grpc_1.84.2.bb
rename to meta-oe/recipes-devtools/grpc/grpc_1.84.3.bb
index db0725db3f..3d19b4f018 100644
--- a/meta-oe/recipes-devtools/grpc/grpc_1.84.2.bb
+++ b/meta-oe/recipes-devtools/grpc/grpc_1.84.3.bb
@@ -23,7 +23,7 @@ RDEPENDS:${PN}-dev:append:class-native = " ${PN}-compiler"
 # Both dependencies are mutually exclusive
 # RDEPENDS:${PN}-dev += "${PN}-compiler"
 
-SRCREV = "41ee9aad18b902ea75a6ff5505d71dce6082613f"
+SRCREV = "df3cb48d44b5bddd0f49620d4f01dd29e2ac5443"
 BRANCH = "v1.84.x"
 SRC_URI = "gitsm://github.com/grpc/grpc.git;protocol=https;branch=${BRANCH};tag=v${PV} \
            file://0001-cmake-Link-with-libatomic-on-rv32-rv64.patch \
