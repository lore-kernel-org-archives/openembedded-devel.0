Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4829.1798097494893000581
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IndpC0k2;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3498088c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097494; x=1798702294; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vxYBArhKhZE2AyQ/TyrVdO/qgqEGzyGarZ0HXlooMUI=;
        b=IndpC0k2gpkHHY8Aln1eF0cKU/F4L+IDmMn+6ot2l9KFe4598d+uGlyU/FtLV3TA/A
         r7e1KOG7zAz4M1LxgmcrddvwCyyE671XnOYWvdBdgOO603TpMTxy48oJVWmytQFP9CGy
         kZDK9mkPdc/iCjZ9wKDAjPlts7Fh33okYkxUcWgGLkx+xjHQliczI+ioE4PWzhu3c+/X
         kD7imTKLAbpnZQiGodebOcWnBbB+OKrghohNW/cYFxwIxR/VL1wtIS5XxDtqwKResbKt
         rFCiAXKlbSA1AVO4UhS7XpHHe8ZTBYXcMRuL9Ic8hxPSV2PyjbYf6EZ9v7L43XkgmHwN
         gY2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097494; x=1798702294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vxYBArhKhZE2AyQ/TyrVdO/qgqEGzyGarZ0HXlooMUI=;
        b=mx6NMx17bxt8+GGvDq6gOikXfc2t206ziZ+mk/xMCXRFTDabsMyjr9kmg3QERAVCzP
         qPZayuCZ3qSeuo9BcnXlS5gsQQYThRJrC4iiJiTyp809anrVGBA2NKalkPWdKX2XtUmw
         uYJO+xIwv2znAegOfWLgm38MhJXcC5hh2Yd/kOEfn5ng7IkwM54AEZkbp8zQlBiKKepP
         L83NlLwjzom5QboJkFmSYI1y++CLo4LIrZtn3hVC3NH45t4WfJnAdovd/fNg15beaBsX
         3Cs/odNzT2uGwFp7GqO7Tdlo6x7Jtxrx0PzbEsmMxiLwK86itpNSsFOB8xLxA4/BSkQY
         jzpg==
X-Gm-Message-State: AB4q+uGxVhMNZv9RwNa0TDz/o6IC4zzjfEpj3SP0ocgJOf2bNHns/WRF
	iAtmYMB0pFJkf4s8CrP6zYB6K3O5n0sapvz/VD8R0cMlw+KxpmpWuZfWpleI0clAd7aedJyS
X-Gm-Gg: AZFdTZdSCGjZE6W8KGuj5BPkbehz9V71xS4Uq/7eqkhBFg+VYlGEtZeLLP2I4YSL3sf
	QK1uEJAyQ+iFSrOMWpDs8Xd/SWlNxToZ2jKw5gGiYEzxp3Eugb0RykceCVIOWv3JoagMkoXtQ/A
	I3/8cUFx8pSGsCqGaU/0m85br/D7pEwDV7x/6FzLVdsSWuqXTwsxetNvIKmca65QlGz/1pCwwlX
	EeuLeNAtWQJPs0X6imM02UeHmUhU52+NOO2shgCwDkHBKln+wC5u8C68Uz6UPYisaNMmImGWpTS
	Ik5rf5YgSTgcBsHtEjgtH6l0ZLr+evNvix0+SsQGDKy+/Nb2Y89zGp7XxQRwWoR9BmyJJImU5HU
	fVBdKN8MqGbi34HZLw7wKdnpRSBCPmnlb69/Uol04Vxqyg5zl6vrhtNtDBxZWAEhQR258yBjCSg
	QTIqQ0q7zOB4p4nqNWpQx7fnTeE40xkgNoDQP9l2MaXr+Zc3UQH9DItrZoMc042FeHP/t38LQ4L
	g8Ea6Kuy99B7+el0TzFZnAbPkRb0+m/uOxCVIC+/lpybcf48SARjnh/+zkTsnUQocKv7gFuwYqs
	K8aPZA9CPGzj4Q6yisyw/4L7S53h2OFPl9qoO0Ze+DvY1axS2hu+qej4/bt3mNtvBYn43KZVkpx
	7QGLn7JuR9/N+BpAuYX18fvxR8ExemQ8b0LaOkB4lav7UdfcpaJvpCj22+DXri7EV9H/D28MNha
	/oQg1uGmiol3BG0bS6O4FUtTipkpdpOZYrGFMvmcQoC3MvXLOy117SF4xtPPtFxakKLmLrIpx4n
	uP7ZSHLNOB7LEPsVjoPr2TXxBmohqfE/IfAKsIYbTQXPA7ZCXt6Z+CY8JEbahHZ/2pGQrZYBFnr
	H8JMTurJZ49zcSL6j5Hvr+Jfag==
X-Received: by 2002:a05:701a:cc58:10b0:1b5:6e71:3f0b with SMTP id a92af1059eb24-1c9b8f0d488mr6993572c88.18.1798097494141;
        Wed, 23 Dec 2026 23:31:34 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.31
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 05/17] libsodium: Upgrade 1.0.22 -> 1.0.23
Date: Wed, 23 Dec 2026 23:31:10 -0800
Message-ID: <20261224073122.706848-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134999
Content-Type: text/plain; charset="utf-8"

- ML-DSA-44 (crypto_pqsign_mldsa44_*) and SLH-DSA-SHA2-128s
  (crypto_pqsign_slhdsa_sha2128s_*) post-quantum signatures added
- SHA-256 uses the x86 SHA and ARM SHA2 instructions when available
- WebAssembly/WASI support removed; zig builds need Zig 0.17

The soname stays libsodium.so.26 (libtool 31:0:5, new symbols only).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libsodium/{libsodium_1.0.22.bb => libsodium_1.0.23.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-crypto/libsodium/{libsodium_1.0.22.bb => libsodium_1.0.23.bb} (82%)

diff --git a/meta-oe/recipes-crypto/libsodium/libsodium_1.0.22.bb b/meta-oe/recipes-crypto/libsodium/libsodium_1.0.23.bb
similarity index 82%
rename from meta-oe/recipes-crypto/libsodium/libsodium_1.0.22.bb
rename to meta-oe/recipes-crypto/libsodium/libsodium_1.0.23.bb
index fbd14a8181..469f784a2b 100644
--- a/meta-oe/recipes-crypto/libsodium/libsodium_1.0.22.bb
+++ b/meta-oe/recipes-crypto/libsodium/libsodium_1.0.23.bb
@@ -5,7 +5,7 @@ LICENSE = "ISC"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=4942a8ebbbc7f2212bd68a47df264a4f"
 
 SRC_URI = "https://download.libsodium.org/libsodium/releases/${BPN}-${PV}.tar.gz"
-SRC_URI[sha256sum] = "adbdd8f16149e81ac6078a03aca6fc03b592b89ef7b5ed83841c086191be3349"
+SRC_URI[sha256sum] = "7a43b97568d3a6b6dbfe1ccef8f13a7a0a04d8ec06499c0353014d5bfe47adf4"
 
 
 inherit autotools
