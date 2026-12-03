Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9266.1796284314364505136
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:51:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Q3UEhg3x;
 spf=pass (domain: gmail.com, ip: 209.85.215.170, mailfrom: raj.khem@gmail.com)
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cded3aee68bso369838a12.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284314; x=1796889114; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OhOjYh5yu76gMs7oGGoLj8WsxEESyKMcAYqF0pyqhQ=;
        b=Q3UEhg3xiwV/7QR583FprXO0aItgfRZVQJBdwRA03YJNmoiNOKIIM+fXNnmtgXg2P1
         lks/cXDtP2Yo3nQ/gXduolAJJoSLpwTkfpdhX4yqrKEa6clrJAn3cyxz2kHgnIVTwG01
         YEehjXUUTnmHCyq/1W3u+YCtXckq/wNhk81Kpfw2sA6JsyPqzBxoOaqqsY8te1baOotz
         AH9XhjW0NFBU19NjnnQ9t7PF6vykpYB/yM1WBu6FOeC3yV5ShNga6z0W/plESgNfu+zc
         pmT3ZRpOtZzRNMc4mHlb2PVE59Qy1pupUx6NoRZOsalelUs9bFEZvyLp79GT+HgzJvLE
         cVOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284314; x=1796889114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6OhOjYh5yu76gMs7oGGoLj8WsxEESyKMcAYqF0pyqhQ=;
        b=XbTAd4Ht8FqwGjVR4J3Ojkxh/baGPHVsamSfTggRpcdYgB1Fjgz39v7jhtAv3OWObm
         dgTcUvL1na6dJfqlF6lxEu5f0TWE7DUREdmgM7nwIbJaCka7jmAYCBSkDmSwNw2C3db7
         PVhZmHiI1TB9v1F1IGgoj0lzu2Fjz85nXHo6BjHCrRHBFbtuwlMJC1IluNaDb+jiAazh
         NBw1DJduxuGte5tBhluxY8TK5WgN06FcOYUikPgNFFFgPn4W6w2BWS3GQOydb/dhWyOp
         35qeMLDLe4bX0YLHUvQqesBo04a97Y6M3/WH5A5kriqB42vEy6EGtOC9NiEe3xU5CuyD
         ygjQ==
X-Gm-Message-State: APuU4Z+4oglLHc8IpVDz5ePnQF8ZtjGQDF2Fl+/BNDEonX4+5uyse0MZ
	0EuH9gVlaqq2tg5YyD9W52mG72lba3nVYl/N0ySdXUC/AGZM55W3r6jr79xD7nQk
X-Gm-Gg: AZFdTZej59+fxJIs3xKAjWuo7Yzj52RIe+QHDJ375ApTxUsL5m9DMqOTgXCuF4xLA1u
	LClfVlRVZ/vZP8DB6Sb1sXk8UcQUTJIVIlteYqnFuet92g/dX8d9cBI6fpNq1xMAkQ2wnX8e7Je
	baXVXMqsGcwQJvVPDz0eBcIqoHMCeZB+kQpr7MTP8Tlr5sHAZ7Krl4hjoxcF7BUhzEbXZMwQjsi
	IDycmBqKn4QiZLZADXmsSpC1l0gk0ZSwjE3HUuiB6IUUz2geOtlGhMHLL2FqNXtVxohc0xD8wtP
	whjMzVzDqmqB56+rlj3QDk2+Ma29byLFOB02UT1OYk+loZ4Wi4yLKlrx1PT9L2ICzmGlbABduGi
	+AwfzEMJ1uLGoBNu8rdRizhps+dry5PyllAb+DUyr3Tdde7mow1qW1K5kfqrTB76yFZVY0qe7zS
	bqK0qEtyJvCY8yTD309XHDWCNIGtGHHcO581wlhKLnM7mO+PZejIv5AtqbLaFrSz7WZl8fsfmUn
	Fc+u7O/pBykdIhjm9TsAUn11s4HvMpLQw3n2eSjyEdg6EMNk2nn47FF7oAUjy9Mp0m2DavHRNRz
	XG3wHF4G0T28bbAfb2jf61urUec8d9AAkN18qkYgdaIfG69mwkvrxDH7yHYE8IVJQqI260qOTGG
	++pV+PGvRel5e6g4hjo4rxEYkvnBimX8mOq5T4QB5D9DhTMeGlZwYErYw+SR81BFUuBCnVy4wBG
	YpBsbo4nQ6o1ChdqmO27CEo5mf+hKWlO934cGNkdVnsJpi3VtNZ9MGqDKj46HFOnX8u5iYQ9XDd
	930ptoeDThDM+FgggUHlSwiV6p7S8wWlNYhGVJz9siajSN2xD4lnewtcekJd1nTtUNxdXRWEIFj
	lgm3
X-Received: by 2002:a17:90b:394b:b0:3b5:35eb:5ea8 with SMTP id 98e67ed59e1d1-3b5cb6e4f15mr950304a91.24.1796284313627;
        Wed, 02 Dec 2026 23:51:53 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7996864sm3055198a91.14.2026.12.02.23.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:51:53 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 1/9] python3-cachetools: Upgrade 8.0.4 -> 8.0.5
Date: Wed,  2 Dec 2026 23:51:42 -0800
Message-ID: <20261203075150.3403376-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075150.3403376-1-khem.raj@oss.qualcomm.com>
References: <20261203075150.3403376-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:51:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133855
Content-Type: text/plain; charset="utf-8"

- Fix TTLCache raising KeyError when setting an item after its timer
  went backwards (broken since v1.1.4).
- Add the "Typing :: Typed" Trove classifier.
- Documentation and unit test improvements.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-cachetools_8.0.4.bb => python3-cachetools_8.0.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-cachetools_8.0.4.bb => python3-cachetools_8.0.5.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-cachetools_8.0.4.bb b/meta-python/recipes-devtools/python/python3-cachetools_8.0.5.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-cachetools_8.0.4.bb
rename to meta-python/recipes-devtools/python/python3-cachetools_8.0.5.bb
index 480dfc8aa8..f2339a33a9 100644
--- a/meta-python/recipes-devtools/python/python3-cachetools_8.0.4.bb
+++ b/meta-python/recipes-devtools/python/python3-cachetools_8.0.5.bb
@@ -18,6 +18,6 @@ RDEPENDS:${PN} += " \
 	python3-math \
 "
 
-SRC_URI[sha256sum] = "ce520d6f857f34d792847328f1a55f567650c34f86be6a99ba720330f14b9abd"
+SRC_URI[sha256sum] = "cc2dbc2ee6c37e275b479eb2d3600582ac084a2018c19d2365be32f039264300"
 
 BBCLASSEXTEND = "native nativesdk"
