Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4100.1798774270908282182
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 19:31:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=msoVhMiS;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b6202bd026so2794436c88.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 19:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798774270; x=1799379070; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qvDoyhCtYkMyDEDAEfeHkmywS2HkBXZOgHGlq4OAxQk=;
        b=msoVhMiSPrZ1fZXpuDY9S25K1/fcIR5jGxrMZt54AR+V3C7KTV1/HTNnAXALQDXtfi
         WFQIa7xTTtzJzytUcIGXcBJtYir2fB2TBoTf1EzcLuTQcvPLpg3poyT/rHVPIOPJaFM8
         Fwf5ThfKr7cxlzOhY7teG7E2vC0MFS51yDedxj+MO0o4A4Uow5egp/PaJzNc12fWO/S2
         1tORjyvnGFnimCCq98y1LcSfCO0xwzVoFxyIQm1KIsu4t5NgbHNWobBSHWtFUdnLSYqT
         vuLNVf5MZ8yzGT7ny2dwXbYIqP6OZ0+3jiyHpJWS6uTXj7v5qsIcMIwfo5hn1sVeLx6d
         bj3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798774270; x=1799379070;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qvDoyhCtYkMyDEDAEfeHkmywS2HkBXZOgHGlq4OAxQk=;
        b=TtswXOHT2NZjd5X8WDKEQyqRfKTfeRqMhjoJKmJwkjywru0+BAuPlyuTU4weiorcpK
         XPOYaz/jCemclwuw9JIzSQi7zrgqDuRoEONZ5TxYTmJd7GkPsWQS//MewwWWcME/qtT9
         zzKfdAQv1oyaLjARgj0y4dSmsnZ4CP9wJbKPSgedU1kFiwFVGemgir2HiWOBj9LzEs9d
         RQuLLjuiAKmBtbjlHruV/Gd+eZiVqyNVGsUmKCMKxW5UVbAoh/W95GBg3US/1M9FCYUj
         7ucvxuoNPO2lRUNPSuNDElPPPyFtVqDWo9xY8ka373Hi6lgHaZkjkzZMKjmGbKdCjhJi
         c02Q==
X-Gm-Message-State: AB4q+uGgmXi56IqkQrlCKwQDKlNjHK32HGRxjMv8hzbLGLnc067sm7Cn
	Qs+Rke40Q+0WB2C8+Xr2YV5dytxTN+Jpx5Y+vEPfknK1HBR4TEU9ckShzH3Om5JOgZs=
X-Gm-Gg: AZFdTZcr+WqDmd8I2Yn98/AUP9S5zhvqoMWPiVTANZ1NP+sRzNNvC36tfgUHuqvwNYy
	RVDNbONNBWsD3MfzLlBqm8tCecXNGLN++S0ghjB+BwYxrlLhx7CyE2AqIhCn0VpR5eYzKOizNDx
	7N75TeqDMWcSV3rog2OTYRW9MZEVBLL+SZG3D5inYr14Ij07FJQ36jN75VzGaXIhA3ZLOGgO56a
	NWtH+PfO1pcXtXMPp5hoB9uunMirH6bITIoVFg84zcoetl4nnJ/B8X5L6/oXse9jNWvB2XC535d
	tw7mE7j2QBJ2mp4PJ6102MAa7kE7npO1hIEfEzEWNklj6P5WtCBo+knS0PgQp+LLc+j+jsp7Fmd
	ev8L/gYZ9BgoM+78I5Bnl0OuVHc7NU/3JGhT+o+fIaxB3kJQiTnAxAfdlZe+LW8S6HFFsrSP+cf
	fG9uG9Nvs8P4s3fwRvmfTQmseHuE/V2/gCOeN2zt7WNBcIdtmth8UY/4j07jP1FDRo3eA3IKYZk
	uYQJypoRUfygqAJTvXqWUYjn6+cRC8GSK3MfWD4SJvT3YNEGn9hT9ysQs22c1L2DRgSeTkfipwv
	9YfcOIiGo9GdWe1OjsMrc7rXaeN91aD8rbqCCDmp0AY/3o4EurL4ogdbB4rXTxMZN3AUO0JjdrZ
	319+cJYstAYczYg49FW2szZ18GtA0ckJ5S8Ll9MlRLItJpdcrbtHXJbJcmuGiCnUxLX7cRENQHT
	45LrCBfA55xQzxiOkMfJeJHaJsWCNOmYRJJI5zWg7GoUYrsjWiW+TXJ0kbBNNGLe6nzRzEEsP2i
	wp2m9Vzns2dyIgYisCYLBWWaqXP6+PIsIIbzGvgiVKrqToifhxN3u2oLDTe9jbsZm1lXD0ekkNC
	fQbZtWZz/knkljHym2iVFuKUx/o=
X-Received: by 2002:a05:701b:4582:20b0:1b5:aa3f:5eda with SMTP id a92af1059eb24-1c9bbc5bb1emr29983550c88.13.1798774270043;
        Thu, 31 Dec 2026 19:31:10 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm119605611c88.10.2026.12.31.19.31.09
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:31:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH] weechat: Upgrade 4.10.6 -> 4.10.7
Date: Thu, 31 Dec 2026 19:31:07 -0800
Message-ID: <20270101033107.501260-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 03:31:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135240
Content-Type: text/plain; charset="utf-8"

Security fixes:
- commands sent by a relay client are checked against the option
  relay.network.commands in input callbacks and exec buffers too
- several out-of-bounds accesses and use after free in merged buffers,
  bars and the nicklist
- hashtables use SipHash with a random key instead of a djb2 variant
- limits on open IRC batches and repeated SASL SCRAM authentication
- buffer variables can no longer add directory levels to log file names

Behavior changes:
- a server certificate that does not match tls_fingerprint now stops the
  connection, even with tls_verify off
- the "weechat" relay protocol returns an empty hdata for pointers that
  are not in one of its lists

There are also many fixes for crashes and use after free when a callback
closes a buffer or removes a hook.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../weechat/{weechat_4.10.6.bb => weechat_4.10.7.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-irc/weechat/{weechat_4.10.6.bb => weechat_4.10.7.bb} (95%)

diff --git a/meta-networking/recipes-irc/weechat/weechat_4.10.6.bb b/meta-networking/recipes-irc/weechat/weechat_4.10.7.bb
similarity index 95%
rename from meta-networking/recipes-irc/weechat/weechat_4.10.6.bb
rename to meta-networking/recipes-irc/weechat/weechat_4.10.7.bb
index a616c9ea67..36c5758fce 100644
--- a/meta-networking/recipes-irc/weechat/weechat_4.10.6.bb
+++ b/meta-networking/recipes-irc/weechat/weechat_4.10.7.bb
@@ -8,7 +8,7 @@ DEPENDS = "zlib libgcrypt gnutls curl aspell zstd cjson gettext-native"
 
 SRC_URI = "https://weechat.org/files/src/weechat-${PV}.tar.xz"
 
-SRC_URI[sha256sum] = "914263792e669252e0c0be0f4d671a182934efc2be4ab71576e5ad753cbc4a09"
+SRC_URI[sha256sum] = "777462cd46fe0cf22ee9af60a943a19ec9855b2f37c24e5d6da67769225103b6"
 
 inherit cmake pkgconfig python3targetconfig
 
