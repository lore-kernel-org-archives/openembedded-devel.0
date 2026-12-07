Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12572.1796634887913447837
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:14:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=C55+WVDS;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso6985282eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634887; x=1797239687; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HD5ziqmEGAh2TIP2KWiq+2GFPDj6HeA+6q504J+pOQE=;
        b=C55+WVDSDxYoVxU9hQ5PS5hapt4do+IXMOaVJc6PMByo90qewmAtHyFGSads2JIqyR
         8SZtMpmZbifba/rp2iRC/q3D3D3XLEaDlqZOSSurRd/SP1KFx+kIf1NxyE7CDbFRhSWM
         GoDwf34xtNIQE3sHgo4fRWBzCuIaLf9dozxLXmVQZK0F6ASHShTGCosYu6b8rRtKmioY
         pHiC5joInCLaVKVk9sNuJXpF6sV1kFXpgVw5+DNC8OGoJbVSFgJ0EhgdUR0L6+vxwHa6
         dtqIqeCyzbc7oKG3Vw+S9x1H6gKgy/mZG/Y9Axm+lxbqcue6HDDc05tV7dEww7h6dhP3
         q2dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634887; x=1797239687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HD5ziqmEGAh2TIP2KWiq+2GFPDj6HeA+6q504J+pOQE=;
        b=tV11xXxYRogriqI+PaeFmAt0U7RIwz0dyspcbIlCK4eejfc73xZ2khM9qlNGDUbkP0
         aq48QvfnOSB0gad8Q8RVqFpLTTxztWZxwHoYQGZuvfRvblTk5viFXSFzCTgSU3nTUx02
         Ucd+XB74W2PIuO5os92q4N0nXGiClu1K+NPnbduewxwZMXXqrIKBCS8+DtswzMhNH9MZ
         QTSwN/eR/OxWjUaKJr5DdDeXHhYEKq3hEoxbhfnc2dKVi1psSpLIP4L5lsZqR5OFcyaL
         JjUlXYfTfoU0Pi7wEM3qK4EzIC705xCGry6IVt5rvOuRdlsP5S1vvm0OBY8oO985cNU/
         JEMA==
X-Gm-Message-State: APuU4Z+iMJtdQShDvCkazn6in3u3SncMrboudHV8cZ6qIUxwpVFZP6X9
	gtIn1l+8eT+ke699CEJClr6gGzRHS9/EbNNVWtHCFPdo3Tpt8m8pk+itIJjOgphgy98=
X-Gm-Gg: AZFdTZcXBZI5gpVHZLa/2a41r1VtALoO0F5bRwUpJBkbl7sHx0m++iJ1XuCzqZbi/uM
	A6a/9sO/OkHkt3iUYSMR0xmh7Bp6JT2f/EaV0215kqprsxQZMTVCmY4lgMvunTaTP2L3wnYnL7y
	qnt6ujZZCcHQnhrC6G/AqIa2Gy9FKBGWAHfqBbTulqEF5nQSN7M1zIP99oMCLZRprBmAkqQQzLa
	ai75lC1fmIjHPOpx62tqW+WG2Qa3Pz4X7097Oa51VQHHVIGMyrH/VDIQBjnaY1EFlbyud5J2ggq
	FGZaoupnayRmHeMLJW/1AYVY/JeDQQIyBYdaXircD8Yy34QkGQ7zg8vLV/DJrf/HX18avDYeY0c
	wNf6PAkLBJuQX+4I96QhlsMhtQst7XdzPO2tvPlP8ajJCs4CUJVeXwqEdIlPbqioB24BHkMWsjh
	vqNtIjB4BYK+lPAnJ/iSm6b408NsqRG/gWV8c7I59N5f2Tfyqpoc1tH/WXpXOI5oSnMdIKilPw1
	ReRXXkRN4R5wdNAGYF1HGSFGPgR0PTknNTSeSAr5yucWJwue4jWf6vG0sDY4ZvcjC2uzuyegyss
	lGB+1ONBNdyCMVmxQc5Q4kBf5sD6+WKm16tlh1MNsmu8POcoCtPvoadkkNlp+uMtVyi3wXz2Ref
	9ULYzFCrHEL2iniU2FN1DD+ATwEAQyENHuLz/++AmNmDauuBUAtEKcLtbnTOX6GdK8SX+LMSBnr
	OqLqZ0IYKdzFRF8IsA+0CfZgC74fUsGhPRXONlgRJaihS2d6nGWHL5Wyi1PE1+3QCE7U08uPa1U
	4EjEPdG8BPumORHNbx7CBOuNRoVaMVJJpiWQUg9WRCH0iZlp5iXdHUdp88/lNPr1o279XMdkj+p
	yLIE
X-Received: by 2002:a05:7300:b214:b0:384:e31e:3c58 with SMTP id 5a478bee46e88-38752173748mr15292542eec.33.1796634887036;
        Mon, 07 Dec 2026 01:14:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm43967421eec.25.2026.12.07.01.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:14:46 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 1/5] gensio: Upgrade 3.0.4 -> 3.0.5
Date: Mon,  7 Dec 2026 01:14:39 -0800
Message-ID: <20261207091444.3768187-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207091444.3768187-1-khem.raj@oss.qualcomm.com>
References: <20261207091444.3768187-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:14:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134177
Content-Type: text/plain; charset="utf-8"

Upstream calls this a security release ("upgrading is strongly
recommended"):
- msgdelim: use the proper length when allocating the receive buffer
- mux: set all transmitted data lengths to zero on a received close
- telnet: range-check the RFC 2217 baud rate and startup position
- error-path fixes in ax25, ll_fd, net_addrinfo, telnet and serialdev
- OpenSSL 4.0 build warnings fixed in ssl/certauth
A Meson build was added next to autotools; the recipe keeps autotools.

Add UPSTREAM_CHECK_GITTAGREGEX so the -rc tags are not reported.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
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
