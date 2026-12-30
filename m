Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8642.1798599032044418744
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 18:50:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=yiU9y22i;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38af265f23cso14976010eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599031; x=1799203831; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9NDvpS9FbYyNvYdc4iDk7anThkkvA9qsLNh4KNgKQ2g=;
        b=yiU9y22iadyalcb11yn3NAtpyj9Al/3YDOGMW3wOPVOabwfBjdhabAlfD/F5Hjh0HE
         prrjgZ06Q1GpoaTkNXm0nrgrq36GVd6UGUj3O4B75EPF0BAC/nGYPB8ISsacoelcTvM2
         P20mBXxN2Z3g9r0DlzVGX49OYCEKa/x7Q/6Feyw+1qOvsNXYlmBnEaSmKc3P2SRupai2
         fNuGcvro9SaEK837VuGz5cBN9kSdtsEarsiRU+mb+dq0jpquls9uckxB0XfK/tw9/ysb
         cgyg/JJRcZ3ZrK4HN4H5thr00aXwbCiyQVkgse0hDPJSusqgAXXVgIbUeu8dw8uWyNe+
         +Zqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599031; x=1799203831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9NDvpS9FbYyNvYdc4iDk7anThkkvA9qsLNh4KNgKQ2g=;
        b=G1uZ/pW76nS0cToIaLTg0tpIBEOAaFuTkwXlLCpELI3YErlzw51HtHZqTVEdmWPQbe
         wBWGMeluP9PMlG33Qd2vdtU39y4qyMAr/adN/72Ktr1IwOVOVXcaw1s40FiyK6PiinSK
         7MzGC59V/DVU3f88NdXMvu9S3so8WEkqL4JckPJyeQ6IQAvgCFsX/y+KU7EkVEXEnwv0
         onKJlU+DMRaJ0QGZDYw7Wqj8ycn8Xu/CVVsGSSepO44sRIWLNhM1N/maCEcyk/NyHRyZ
         i7BbgGKGCE7brTZQSX6aztTMUqwsTNwsPCNjIcd3azHeBQOjLEt2eUkQcYueh0sEMpQ5
         6F+w==
X-Gm-Message-State: AB4q+uFQjqbgDXpwTcd71mr4lXG3Wgpq5Z+4LnC6PVFOzdTA98T+MtB/
	1/gH9zwH7z92Iq860LSwRbyUn9FQRhPwnZGQRWVt+172EpXeo+W59MYQu/dmd/GMFAc=
X-Gm-Gg: AZFdTZenpb49Jg3uDxGb5S7Z0NvbDqzx/58DV6zfvfi2SkVS4n37JZCZvACQ6DyX2Vh
	FYwfbyUbYbx+g4/SqEywQpe9yYAEOt1jWHEEeWXh16pPJkjm1v5ASdREtacRFQDKNouMJeh5mIp
	VkUw2lk85u0d1Kl+k/2IxyUmN/YQidBDwbaTut6GwUg5v6NOTYvYl6FTgwXKjP5iNm6UXWUu2gH
	e0u/JGa8h/cBYdylqCBvw2WZi2z/EoRMkWjrlah0um2dHlVCAd0oLNVBfqj6eaGcLCsXUiXYzwB
	cIYF5tnXUu7+BsKlEmr1IvTwNNJFDkUEZ0/7kfjT6tIw/v/tEtLKyAAobIuxPA42I854k8f0COZ
	oTVurbUBPkbKZp7O7k7k+tOjKbpwUt79KJwpkKoqcnqLfTHvptOcNtKtV0M7jreWYDB4NTNGkc9
	t8Qn8xT2uAzorfvKyKZhcOqrzpGmYsRgBWNJRKiJpSFnfPVSEU3DZbNK+6LiIf9Lh3hKCTCA7S7
	NfXNEpM/iqkpifLACydDewO20Yv5JT7BNus9uagEUKSNzsoJWhKW0u4H2tfv+w/4bxDsTNEtzkU
	AQ3AVdIrwefJR3ETI2VTA4yiaKCsiNmcTk2vfcRULhXziYdO2toQqwmO/sX3B5VQdsyfbN7buVS
	HIarIZSt5enusrrvvqdaUC8ohI7L0LeUHx7lYJiz1NFCgBKi1C+HG+6fjyHsVf4D+0HRCVJO+nr
	WSQRXYeLkWN2RKgk1AkvFftByU2asWkAz2+SZwhKNrJd7myp2U8HHqNjKn/n1bMM88mjie0vhNh
	kY9+0Y9XuhnKkbBKEHWHw3KLd+lWIxsXfGun4OBHvBDcNteKaBBXVwHtFpJBpdtaKiiqv8wzE9B
	Dm+hLi+r2kkBNcH1Fw==
X-Received: by 2002:a05:7300:7312:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-38b27835644mr34607124eec.26.1798599031201;
        Tue, 29 Dec 2026 18:50:31 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm36914816eec.19.2026.12.29.18.50.30
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:50:30 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 2/6] gensio: Upgrade 3.0.5 -> 3.0.6
Date: Tue, 29 Dec 2026 18:50:23 -0800
Message-ID: <20261230025027.67153-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230025027.67153-1-khem.raj@oss.qualcomm.com>
References: <20261230025027.67153-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 02:50:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135156
Content-Type: text/plain; charset="utf-8"

Fixes many security problems, upstream urges to upgrade:
- certauth: a rogue server could impersonate its client to another server.
  The protocol version changes; it still works with older versions, but
  only connections with 3.0.6 on both sides are safe.
- certauth: several ways to pass authentication with allow-authfail or
  passwords.
- crashes, loops and wrong lengths in the mux, telnet, relpkt, ax25, xlt
  and ipmisol gensios.

The release also fixes gtlsshd, but this recipe does not build it, because
it needs PAM.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../gensio/{gensio_3.0.5.bb => gensio_3.0.6.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/gensio/{gensio_3.0.5.bb => gensio_3.0.6.bb} (94%)

diff --git a/meta-oe/recipes-connectivity/gensio/gensio_3.0.5.bb b/meta-oe/recipes-connectivity/gensio/gensio_3.0.6.bb
similarity index 94%
rename from meta-oe/recipes-connectivity/gensio/gensio_3.0.5.bb
rename to meta-oe/recipes-connectivity/gensio/gensio_3.0.6.bb
index 500c0f42ae..eaf904702b 100644
--- a/meta-oe/recipes-connectivity/gensio/gensio_3.0.5.bb
+++ b/meta-oe/recipes-connectivity/gensio/gensio_3.0.6.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://COPYING.LIB;md5=4fbd65380cdd255951079008b364516c \
                     file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263 \
                     "
 
-SRCREV = "e31c1647019982862342513be3bdbdf9e0880f29"
+SRCREV = "5f3d55620600f9bbf20ccd47b70bb16bde7cf36c"
 
 SRC_URI = "git://github.com/cminyard/gensio;protocol=https;branch=master;tag=v${PV}"
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
