Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47418.1797848329839535530
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DuE0XwMY;
 spf=pass (domain: gmail.com, ip: 209.85.215.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1b324c772so2210855a12.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848329; x=1798453129; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M7+ZcBgFwqhCyH+zKVDibFp14fCf0uf8WdLnxeLv/Bk=;
        b=DuE0XwMYTr/SU7LfDoTWB4/IsKBIdGDf8b3o5MU+6TvMAg6OAyMZs5v67Vcn0HEpn6
         UJcwUjzNqx8ETVO1v/otEPJ/ii64W3HsP9IGO44Lto/qw59Lg5TtmXRd2+lw2wjMprLz
         eGQc8UPWrsRhPP/DxdTYOGy/BwJ9T38hG1/nrRqdamGtZ5uTDqGyKt7Dtn+q18sxvxGX
         J6faxH+vZqhL6qGfVCApeM9AwJeecXs6kvDfFKlrOl+zfzAH+qOp4PWSlimkSSoxecnt
         Ez7/9eCw19H13AnM0p2jbHbB15nhetGBq5AmRLQGJCVUGEHEgmdOS2gMcPgMk8+iYi8k
         jJLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848329; x=1798453129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7+ZcBgFwqhCyH+zKVDibFp14fCf0uf8WdLnxeLv/Bk=;
        b=nZcsddN1EnvYgGNAKR76zc+vjIlj9eKBm/kJtP0V7Rjr8kwu22LPKUq6DcEHiW2Oso
         KNfXci96ZDz2+2t9WGSOOiRQjdzhfv6Ytz7XaFoh4uYSUKZ5MdFEpvXT89ThuOWQKEYG
         Vv7xO1FWLDdg30PfY4ecxEyKj8SoyGVMfpcBrSZ/laJX8Yey3bSxOM/1I/TDmbpgC16H
         pefYXOUSfUMq8u0R5jLvaxON66ghLtF2aICQSaneuB+1buWh5ZZfIrVJjA7RlgsVtVPQ
         MfxADJ2YegUoAXq+pUcXUk1EX9N0dCyokMGjFDUD+3Sjp/gyIkLUVrZNVCLcX/e/bTz3
         bpwQ==
X-Gm-Message-State: AB4q+uG8HLFbVxaywzPtzKcyxJlorWn9BIfvdWejlAs6HZpO2th0LUfh
	iQTzJ0Tujqx2kn27fd+klFc00meUzw86oB81vq1Y7jjd32PCaUStrU0KP1NVNg==
X-Gm-Gg: AZFdTZdcehyntCafgZDp/qMHT73g/11E8/Uoxu5sYcaehj0tKle0+0+lppOnanbCLwr
	kxLSZ49eP5+YRPhQtZL0RHPPSwO2W6Fpnez4KhhyEq3HmrFd2CYste4w1qGUnaH54zMuLCzwWTc
	WXdDDEN5U4Iusd41xPI2B9c5Sqf0fZvxIlle+448Vt/3ftwB0Eqf9ZXj1W8CnrTq04II9dq6ZCq
	s2Z61qGXPgregeXerPINJJoSLPGHyjx1wksuuKDB2Lovq5GSRsrzaul/Fg87xZhyAbkZ4BXVmr7
	Hy0vOr5S//IC0P68P2Oe2IjSV3RbhY7yt5jcI8uqAe9vyD7R28v2GhEuX1aYfnztoW3/kbqSMwE
	4Xt+qWmt+TmLW+oVt+4idfK1anX5pM4acmE+EpwiVdwBGs1tLkfbZQj5s3G23AuQK++JhjW/tN6
	x7vYDVIaNrwHpkufN0gorSIvMdWK9NhZimNGscRvz8EdrOsYrPb7JQdQQZ6gM4k+xTj/4dHAY4Z
	0rBQACEBZ+0zqK9x1KagGYERT7mZESTJSeT10QzjbQMnn8Vz71YYGGLQXkwvKTMqilCrVuQJ/Rq
	ve9TO0U46JlycC8biOHtMwb0jQjIZeH+2sebmFO7+wLINalHw7dhqIH+WSG1h9mOH/+BrQ0YLVI
	IyAKZwKWHJpxSaEKNJ2uPYU/jXkXFH1W8efW0G1vlMuZP
X-Received: by 2002:a05:6a21:2c03:b0:42d:2212:c967 with SMTP id adf61e73a8af0-42d2212cd17mr5129376637.65.1797848329212;
        Mon, 21 Dec 2026 02:18:49 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:48 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 25/25] gensio: Upgrade 3.0.4 -> 3.0.5
Date: Mon, 21 Dec 2026 23:17:35 +1300
Message-ID: <20261221101736.2032361-25-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134756
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Upstream calls this a security release ("upgrading is strongly
recommended"):
- msgdelim: use the proper length when allocating the receive buffer
- mux: set all transmitted data lengths to zero on a received close
- telnet: range-check the RFC 2217 baud rate and startup position
- error-path fixes in ax25, ll_fd, net_addrinfo, telnet and serialdev
- OpenSSL 4.0 build warnings fixed in ssl/certauth
A Meson build was added next to autotools; the recipe keeps autotools.

Add UPSTREAM_CHECK_GITTAGREGEX so the -rc tags are not reported.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 59c0d49f8065f2c8f0753580257a29118b767184)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../gensio/{gensio_3.0.4.bb => gensio_3.0.5.bb}                | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/gensio/{gensio_3.0.4.bb => gensio_3.0.5.bb} (87%)

diff --git a/meta-oe/recipes-connectivity/gensio/gensio_3.0.4.bb b/meta-oe/recipes-connectivity/gensio/gensio_3.0.5.bb
similarity index 87%
rename from meta-oe/recipes-connectivity/gensio/gensio_3.0.4.bb
rename to meta-oe/recipes-connectivity/gensio/gensio_3.0.5.bb
index 0ddeb115ec..500c0f42ae 100644
--- a/meta-oe/recipes-connectivity/gensio/gensio_3.0.4.bb
+++ b/meta-oe/recipes-connectivity/gensio/gensio_3.0.5.bb
@@ -5,9 +5,10 @@ LIC_FILES_CHKSUM = "file://COPYING.LIB;md5=4fbd65380cdd255951079008b364516c \
                     file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263 \
                     "
 
-SRCREV = "e66b91f3359c432fe7e054486908d1caa22630d5"
+SRCREV = "e31c1647019982862342513be3bdbdf9e0880f29"
 
 SRC_URI = "git://github.com/cminyard/gensio;protocol=https;branch=master;tag=v${PV}"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 
 inherit autotools
