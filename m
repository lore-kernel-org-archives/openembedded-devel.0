Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10333.1797657099057699850
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zWEbjnRc;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so4054786c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657098; x=1798261898; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=df/sKM/hqc3FbfGSAZ3dgToF08gLJDbZwjIn1j/6et4=;
        b=zWEbjnRcgbbrgjoq6z2jB28dEzjWxDmvz7aRJPyoTtQ9Nj2HAF/RXgUNqv4TA3Gxim
         SYo2f9+jS19vxfKm+R7Hu9InqDRuc0XE0hYjZxKJ4FNwLmJw1vpSJSbiCN+9wOmpA+p4
         N8qN65IoJ5oDM5er0XJ1Wv5+61ayBi74MKVKlJ2gw0p9ZINhCVzKdQYm83ProeKTNxu9
         V1A/h8XvU2GT4/7SMeX1Q9ooKaPB6VaN2XX5YchmRNS15JzWu9y8XL8iH9SVh8lprAtY
         JGOrGxvCXNE6iw5NBZbwYJR5p2GpeWlhOh3ryCtlpWZln9mEygD+cx9z+Wgv+51bBZA+
         rODA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657098; x=1798261898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=df/sKM/hqc3FbfGSAZ3dgToF08gLJDbZwjIn1j/6et4=;
        b=ynReARh7U842wWH4sEcgUI7UksZcJQsJR1s+hervi1rTOjTw+gZJHBILsiy2LrkTPS
         J4hGmPW28DfZd9/W5NmegPKNFnLkkBupPBQoX97Tvsg8bClHSa21tAjt0JhoGy3cCTRw
         IWc7IKvcXZbiWxy5Qw6QMdUP+b+6cIKZJ/7ZMCgOu4/lcEPMG9TKWPoet+HwNbMcc8Ny
         WqVJ3RBu0voF0D8oG9f1Q4Hq2XKEdwdX8qcp5ux4QvNOUt+WPnyqMuFHl1CXwcBaDIe7
         Om6VWFh01W+nKWO1LvbH8vuqpE6dSjnDoZLDinQJmyDBakQpJfyu17n15c3Z9QGZWftX
         VHog==
X-Gm-Message-State: AB4q+uE3phteKXHg8n2b65E+GXiPDRjDX7WTBZUdc34Sz9qrEO0GoDhJ
	box2nfwncC0F+Csy8FOkelBqN1yl3bXaQeMnVVto+hAiObvVP6FL3qfnvgQxLGIpciM=
X-Gm-Gg: AZFdTZfVJvQpnnwvVQX8ZuoOxmSZqIUOy3s0w2QzzSAov+0Rf2pOKEAkklrWCHcv8rZ
	Y7XIj5Xtx9two5Cxwpb5ikj63Flo8j1yeO4NEp+oHwyhaFvm6n+RZovffnpiTvRfV6tMWwUPiKW
	k+dqtyCLAGOGchxV5sMbMxIn+zdg2WGGOgHUzDbrgWsYJE4Is41mVdsc8JjbfpbBVkH1Iq9LBoL
	hOy/08jwVigzKwqrASuLGwOZh9quYjeXVuyvRa8rrdrwC6Xk6jV0vAAk5fRCxB7rYJKWiLspZLS
	WN9NsRMZ3loznlH5AeRPNkt9j5zgS6tjGWn0Sad0kstS9obbkuVegH8VeXW7CIstSf3QWQKjInJ
	YqxqlQZkTDM7WU5k3kD3kLwV566wgDNnctENQQk/umCQY8yoFkAAnBfuMiT96sCvhzA6hMSJvts
	M4EEmGT2TK6Mccshi2ikyE+oVvFIjhAWjtMsmzBGC8eHzZSKuDoLEiS/ZZamQD2dpB1fZacUbNh
	cMouy6HWHHjPVQ47QIUc9LDO0qx5/qv+yjuSo2ru0hgOZJXC25N/21esYh9zUfbv57Ox79lfIxp
	cj1LQJLbu0fpEU9dE1UCZb0guEYJtXEACsDDiTKmTY9ljgwFOULcb625KnpacfOs3KK6CYHwplZ
	B5OpSe96wacutdm1PVZUSMQXk/baKpG/e3Wo6LltWnOE3t1vtpAkP3r9wkh++Q/t62X7X8nxUs4
	aKNXvUNHGU3uj3ttF9x7Ay+IYfEAUruNICv1r3RivQI9lzAFSTDYG5CVTRxJKgk865WCoAlP8w2
	3ncTKJJaAT2NCC0Vl8X4J1ybUiSOPLET/98kvQDmmFNRWDY/RBZwTPXvVPxGOcWekTDXiiKGLLU
	Ukm74CXO9911tv9VEgYJmzpS2w==
X-Received: by 2002:a05:7023:e62:10b0:1b5:c472:7e83 with SMTP id a92af1059eb24-1c14f183bf9mr903054c88.11.1797657098387;
        Fri, 18 Dec 2026 21:11:38 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm2485223c88.14.2026.12.18.21.11.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 07/12] libnvme: Upgrade 1.16.2 -> 1.17
Date: Fri, 18 Dec 2026 21:11:24 -0800
Message-ID: <20261219051129.75099-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
References: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134661
Content-Type: text/plain; charset="utf-8"

- MI: PCIe command type support, nvme_mi_mi_controller_health_status_poll(),
  AEM ack and set-features payload fixes, reject oversized responses and
  async events with the RSP bit.
- Hardening against malformed device and firmware data: NBFT descriptor
  bounds and allocation sizes, discovery log record counts, base64
  decoding, firmware download chunking for partial transfers.
- tree: read the namespace UUID from the typed WWID, hex-decode the sysfs
  EUI-64, free filtered-out subsystems, detach paths when freeing a
  namespace.
- fabrics: fix a NULL dereference in nvmf_update_tls_concat; a scanned
  DH-HMAC-CHAP secret no longer overrides a configured key.
- Missing symbols added to the version map.

Add UPSTREAM_CHECK_GITTAGREGEX for the vX.Y tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libnvme/{libnvme_1.16.2.bb => libnvme_1.17.bb}            | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-support/libnvme/{libnvme_1.16.2.bb => libnvme_1.17.bb} (91%)

diff --git a/meta-oe/recipes-support/libnvme/libnvme_1.16.2.bb b/meta-oe/recipes-support/libnvme/libnvme_1.17.bb
similarity index 91%
rename from meta-oe/recipes-support/libnvme/libnvme_1.16.2.bb
rename to meta-oe/recipes-support/libnvme/libnvme_1.17.bb
index c12090a355..066b59bc2b 100644
--- a/meta-oe/recipes-support/libnvme/libnvme_1.16.2.bb
+++ b/meta-oe/recipes-support/libnvme/libnvme_1.17.bb
@@ -11,7 +11,9 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=4fbd65380cdd255951079008b364516c \
                     file://ccan/licenses/CC0;md5=c17af43b05840255a6fedc5eda9d56cc \
                     file://ccan/licenses/BSD-MIT;md5=838c366f69b72c5df05c96dff79b35f2"
 DEPENDS = "json-c"
-SRCREV = "07d6c32c10fd63fad141cd0120314a055695de32"
+SRCREV = "f5d379122aec4dac0b13b9e92a845e1b32d002d1"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 SRC_URI = "git://github.com/linux-nvme/libnvme;protocol=https;branch=master;tag=v${PV}"
 
