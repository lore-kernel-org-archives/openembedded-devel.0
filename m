Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17962.1797503785409555446
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0CG7u+hi;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso943826eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503785; x=1798108585; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZxkaATKT4cRks73cR6N0BjpD1QuRm1sjXrivU//Sw5I=;
        b=0CG7u+hiOW2aU3kimRvipXOFJv4LVny9iwdW3R1IyisG/ISMh0auSkSxfNW3Z+jChO
         6tn+V/G84R+3dxzXk0qpP7MoPn002iBze2m47hmYu5XaoiBd69AqvMUCx3sp2trqJ4gq
         sBqa1PAPxieXwlDI9rbfb1mf1QEHE22eciKMPlRR9+9qbCw4kcsR6wMN0o373JbK899f
         7y5b9gHfIgQQn8Qc1W8mLQFcj+wyCXEEnEyuHjvA5VHduG0qJ/z0vUjpFWp+f37wOiNR
         y2ttaQ8VCxjHfgXy74heORZOfucbCM9+17qtaVYoctTqZsXzTxSsLb2wPSto2nrK1IZu
         +zIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503785; x=1798108585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZxkaATKT4cRks73cR6N0BjpD1QuRm1sjXrivU//Sw5I=;
        b=YrIE9qTUJi1u/G+v7oPKWSUYII6nEN7XH+0jy8O4zlftDOCfpectSlGKm9usYC+qCP
         FrSFqeGgMvSvqVSZPubba7WdvRYiGh7xaMPFxNBWLjDReWG8c96rA4NbxBWQxWQRXNwk
         ERwWUefoXTHDczguQGoeVnGJTd09yfUjFki4bSYOnrzvdrAYzm6DzJ2LR0iXckCRnFOG
         1KghD2wps8fTn/GCJZYnPQGHca2qTuiDAvm66ZmSoLyEUuFhcNIO78v506z1XSAXwuNi
         b9Ym24RB8dAlPxERwKRFA3ypsQ1v6vESG5+yMdn3N2+Qm8hVAksn3vNYEGi3SoG+3s6i
         ZN2A==
X-Gm-Message-State: AB4q+uGiCEUtZPtJiHU8t11Ll9QfK5fb5xzQrcdTczdVt3jgQ6LcnSN2
	La1WVV5zlSA/uf4n9jVRpXY8ucSJ8VA5OUIG8NwqXrPY6U4a0Dj/aLRwrY/XAKVDoMQ=
X-Gm-Gg: AZFdTZdnhM/y3u4CYFaR7lNf7Z/+z5bRKhfIweGv2PYkIFIAwH2ntb+VpHdYcnrGsba
	bRMYGSH+wMMwQqZ2dU+7wjcbk35BqZdExhOmSby/OPRnquy8DdYfGPa/K69xdY5rU+QewqAcXPk
	n9hCDRYBmHvcCPYyB+OciNDUnmspYxH/dQPIOT5DuQMH+RIycqqAv+lK87woOksQf1zFyMewrll
	zXygUpLEWWFu/zXRxV5UyiAleIej4fwPuXvZCd5ABKQclVhISHgHt2qVO79Gw1dWjdHI4goiwbS
	YzIGvoxk2hvTwFcDKUCrYrwX0BUDaPLcwmIZJGcpE6HlICf52v4ZuPwYBt34hu87Zk5v+lOLqxx
	pkvnsISoC0u58GIzZ/Inlz0HEJsGyPJwwjkBlphgxsAMt0hYE7ML8vO4oOz0td3g7QLyHauwzyV
	YIjngVVP2+ejs9KuaHaz4yPFiSn5hpoIExFhXpebUzJGG0jxdiSAIPE8rciLQBLT+r1Q4dBLczA
	GLRUe7DWpds4I6+jQUAibSAypMWns7FykAiG9tH6luSymlYw3sEtPG3JkEpcr9Q3c3VuGMjvV3a
	woo2UhueqXo6bm7AGRuHckior03io/a5zXMYW1giLFRMzHaaE9t1J7dCv1dUFmvKK/l1LMICt/f
	JOMvBxhGTRlLydF+8tZJXrFAoShR43D2boV8+27F5UfsNLMjf05xElaw2OxE+8mp2d82OR+3YTW
	CIW8xTS4juRsKmka9HEctxkXt2Y3pZZnfFWWlU6xek6OMHZsR9hYihNB0Xf2rEqx9PfRNG3Dw+k
	8cB9JPW56KK0sbQSQgUjXzVooYp8JXoYbXBWU3HG+V0NuYo5VF+oQmCDU8tZNXnVQdmJkSlvsGS
	tteUjmeVDWG+ORd21LWB9FhIwA==
X-Received: by 2002:a05:693c:290b:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38a7261e536mr1458946eec.24.1797503784567;
        Thu, 17 Dec 2026 02:36:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 11/30] python3-google-api-core: Upgrade 2.46.1 -> 2.46.2
Date: Thu, 17 Dec 2026 02:35:51 -0800
Message-ID: <20261217103610.603544-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134577
Content-Type: text/plain; charset="utf-8"

path_template rejects encoded, backslash and unmatched dot segments, and
the operations_v1 REST clients resolve universe_domain.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...gle-api-core_2.46.1.bb => python3-google-api-core_2.46.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-google-api-core_2.46.1.bb => python3-google-api-core_2.46.2.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-google-api-core_2.46.1.bb b/meta-python/recipes-devtools/python/python3-google-api-core_2.46.2.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-google-api-core_2.46.1.bb
rename to meta-python/recipes-devtools/python/python3-google-api-core_2.46.2.bb
index 55b8db4a70..49f421e7a8 100644
--- a/meta-python/recipes-devtools/python/python3-google-api-core_2.46.1.bb
+++ b/meta-python/recipes-devtools/python/python3-google-api-core_2.46.2.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "38799a020795873a0292d5a0a9d427639f35d817c42e43d67de06c7cfe4b4b4c"
+SRC_URI[sha256sum] = "5904871e1779d85dbf44768ec8f3927c736816bc4a18ad824e2aa18e9e91623f"
 
 RDEPENDS:${PN} += "\
     python3-asyncio \
