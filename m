Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13712.1796875499348736640
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VVol2Lkn;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf7625cso262274eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875499; x=1797480299; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ivjvy+QfxK8+ftXhRh2tZt94WnWYgRzC+Ct6RzmcZhM=;
        b=VVol2LknPuxB5HKSt9g/zCzpnHn8GkQFLCo1Woy1WwwLqvd1ycShry3QdguPmREwts
         mOe+8RfxoJyPI+8uFjS+KfA4W/xexHvZcgp1tt+bDtTkyaEH3de15d+pzDtwWgw2oxKM
         hKoECswM7Uq7o+060i46ZtkeWAFON5n4NTOJl5BuYb9cMK6YA8RkvpPUNW67yzRxedkA
         TJW/tdaw6qLUfrFRGhQYfZ8a+idprd5INAuyQejibTKODCjxuLyn9MEnjuj6xfnJZy8h
         q3L3Zv6im89PQt26vJG9O9DUvJK0M8jIQIJB4Xp3YzamXiQYw1ZeN7w+vIhoCI/3Wu3F
         kqCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875499; x=1797480299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ivjvy+QfxK8+ftXhRh2tZt94WnWYgRzC+Ct6RzmcZhM=;
        b=kDA3TNfGNgHbYql5f6mUEbiGgwSZB+JHJg/uUQ1oVdApR6lkXtc5/hbZcBK/X9sm1q
         MpnxQ5YO3FqaIsu2AgpJQFve10ppFHELwOfZRWZYgEZ12x3e7Ucg+J9paqcgF88w3Syz
         zv4/pPI8k3UqxwNukT4CLH2QLSDdolsnWo9KTIbnwtNyfXTcokVMZDDKabY6VQt63WE3
         /bsHPoD8SRtpYxjo1qe7AJTBwCALDoHR44tteucwrkvemGkLjAZ2w7nvoL9zOKh7ZNiD
         k/04DoUoT+gyl9rhWJqWSuvjpn2A9coF89A5d9HaWLYIcGbLzM1Xyj8AJoejDfvqV68U
         Ar+w==
X-Gm-Message-State: AB4q+uF6jwCcbS6yd91VjIAKHpPH42LKUUUTeAEkk11S8cWs6vQXPbPa
	AqRe6ZkN4ACPE3nDnxlk8wSN0/WrxuC0E35ejiHi1hQ41vCSY6KifZatB3WpN/INURkejg==
X-Gm-Gg: AZFdTZfkLqoSns/2kk+1EHb2qRKOkqvsJg37S3YW7VFd92MTMQqV6YejIUdsua6VuIx
	nclBHFghyL6884sgIKSX12MgQXDarpXfc+UgTUmmgy61Ap0fqspcXaXmg3yxyLz8Aocw5n+o7+M
	dSso76WKvkt2q2zowU+e26LOLC/DxCoeozbYTp7LZWaC0v0RZra0DA5d2jXzY4VxbrJHW+Nbthd
	PTTcY/3ox7AGL4dhEIs2y5dOmSKUZV5LKA1Lh3lOgSE6fUIuN5G5IzmMJtUtvI5mVfdM3Oo8Gee
	db6sGmHtWOE71btu5wSS1gdrKYkW/fpR0sYHbykQtAlOHgVvuo+3Mxl0SYF6orbpWzsHWRWV6FH
	UEKenXu3vU4+JFAB48Ks9MvmpjFIixqvKjnzZ4LgE/JFMAgxjAoqLihX7YFolyHBTq49tzZnBo7
	xZ3pNC7Sn/JEyqTTGa+fetip5mR7GAjpQhz8W4tdkm1WQoMFB+asIT9Tna5vHZpT3QFp7FZNf14
	UycyHGcVvDkvOXWhfQEyB1/Jijpp7f1R8OizJtZh5DVb+TgICMbGbCfYgsAVOvm1ws7xvOMwMoJ
	wc27B9ui42VThMEmN2MPzydWauLUoaGwz2n9LXfRijh+980k40gLyGwihiEVqfzaURxMN5maYUF
	e6CPk6liDrKD4csM4qtmuLlj2uK2750UZq+GAv2Mbo37dJO3a4TihgCOZGsGKax5QQNBqJpNTwt
	WL6TTbeo7HadVVxf/gMVsuELEwXWWM8bE55P9w3/Eku0IpYwlufx1xrW4NMg+7dasN5nDS4sZ3R
	O+N4YLpc9sigPxRFcJqhtkg8SIugvCmeNClqv7oj4F4mil6i5zq3zPebVNtd3Q11ovtghywlhSm
	clkO
X-Received: by 2002:a05:693c:8948:20b0:386:d917:8d8a with SMTP id 5a478bee46e88-389bc59fdc0mr4458988eec.27.1796875498728;
        Wed, 09 Dec 2026 20:04:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm15441673eec.17.2026.12.09.20.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 12/12] python3-zeroconf: Upgrade 0.154.0 -> 0.154.1
Date: Wed,  9 Dec 2026 20:04:46 -0800
Message-ID: <20261210040446.1701695-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
References: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:05:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134293
Content-Type: text/plain; charset="utf-8"

- bound the service browser query scheduler under PTR floods
- limit decoded NSEC type bitmaps to window 0
- match browsed types case-insensitively and treat a peer PTR differing only
  in case as a name conflict when probing
- fire Updated when a flushed record is answered again before cleanup

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-zeroconf_0.154.0.bb => python3-zeroconf_0.154.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-zeroconf_0.154.0.bb => python3-zeroconf_0.154.1.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-zeroconf_0.154.0.bb b/meta-python/recipes-devtools/python/python3-zeroconf_0.154.1.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-zeroconf_0.154.0.bb
rename to meta-python/recipes-devtools/python/python3-zeroconf_0.154.1.bb
index ae86cc9b6d..0842964634 100644
--- a/meta-python/recipes-devtools/python/python3-zeroconf_0.154.0.bb
+++ b/meta-python/recipes-devtools/python/python3-zeroconf_0.154.1.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/jstasiak/python-zeroconf"
 LICENSE = "LGPL-2.1-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=6ede793c8b5508eab1acfad7c0c4e335"
 
-SRC_URI[sha256sum] = "830315497af9bbd75924c2218cd3b64f0bde0e808ee316aabb5d9288836c0c43"
+SRC_URI[sha256sum] = "2fca3578ef75cbb4d623b35679849b7dfbb2ed956910153039354d297e1910b9"
 
 SRC_URI += "file://run-ptest"
 
