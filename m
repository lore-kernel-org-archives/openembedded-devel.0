Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.43054.1796073577156637021
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dBfsUbz9;
 spf=pass (domain: gmail.com, ip: 209.85.214.180, mailfrom: raj.khem@gmail.com)
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0426a65e0so62565155ad.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073576; x=1796678376; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3lEtX7OadFfOTbTYItnElrG4rAkLDaDQzgYEAmQ5A+8=;
        b=dBfsUbz9zFZNdPDN7z4/ORfXyMVGNTph+J6ztL6YcZNEnLNJtyug9Y9d2uHYlYoaDX
         5z+CdxMM2PLlaTBGkPYwqvV2yp+D1yTUBGJw96OcuKWNwebLdfIFpIzC9kIEPE6yU70g
         k4Glgg9f9WdxPPnjxes0CohkmccXa4tptEII9uO8dZ9VmClUxn6MLjio1Yd7kq7jeL5a
         /rjDFkaQNuIER3cQLYW20GsF1yKA2gp+n9iZJQ5trq9VAki6QYBo3ZTNdRi3WGuqrWq2
         ge8xR38QyeO1By/7k3g/y6SJLWyfnIG6ZAmr/J4hu8g2fdabSu5sG9UBcAB3XJ5d5+6C
         sgGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073576; x=1796678376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3lEtX7OadFfOTbTYItnElrG4rAkLDaDQzgYEAmQ5A+8=;
        b=Qiz1N/jX0MnIkJIWEWcwbydeqvi4W+KVYQ3U2Oo8uZhNmJfhai8fU4MtmhgwDOw3M+
         4L6xVR+3GMOOwi8ye4M5FLjtgCMh8InX6ZZJGoMR1KV/yIILXnIzTJE1mEhWr2DzTKa2
         kSSuHB/KhY7xWWOA43Orlb0MgLt9zGYsFMfdvu93YZ01XGFXwW58I3PiX8iusCMHy7Ua
         WC0FeVZocCCvMbwLDpqERDuazCDIuU9aIvcPFeTcTMsyY5RJFGSHL5TPSScALZizPAFi
         IqO5lVM6Air+qIb2Ig0T72vt2R3JRKDiWOAsk582wyXYyJnpEdUgdaeUAUjL9IuQVUIo
         KAXQ==
X-Gm-Message-State: APuU4Z9gfU1wnJ5LnNQFOqp29dCabrkjIUwQwcDrsYMbX5nHBmu74a4/
	qHVas8f23YETiJEqJqDWukKEbX32WYuEK3pQa9vh79Pg0VXjmNjX412+sLTnX8Rx
X-Gm-Gg: AZFdTZdC3qgUlmmmcputVigOiFoDZY00fK7U4mIkK0sE9Bp8EknMM5wubZeRX1RI0/E
	IJleILZlvoy1uw4ewhY6eXXmRFPp3j8gf2kYl9dMr/V7gEqA9lLrfJhjQ7bQm5fTMv8W1U+jZoT
	yM3sFJXSbDOt+quuNWQooqUg+N4ka4PdCIGH8mfoPcwkwtN9ByItfou7XnQerIh4siktyYsYkGs
	cj3p/Nsgc/bcF+4i/7JGIZPfypHj+xMYVDprm9L24RNe5bCHsXBRl7ZVKIftj/szIezL8llcwVX
	qUtB2GQ1kSJHWYlJNI8Bm6X6I5k1mNQUTjiP5/37DfqXMIYq3YGOV63TFVKdXorUMF5PNSb/PFt
	KsfPXTJ6U6eQQD+Uxi2f6c4JsY06Z6aHzW50nJ7QGWhDtAE5EhUnwQWWMLxFGQt31gpW0wbnipI
	SwnocWNSOXFQ61LQgTkooKrBn9Kgg4UTwFHLDEwHCIGc4TsPWArpCxtsH9F3HVPLpSfTWr49OaZ
	fodym1gPOVQ0RIKcjVDMKemFeXjhZAHx26ciGmBpbqHrDGAgzdOa/slT7WY2kgHDvLHbsXIcECr
	KrK8160v0CaMRm+RfdgWleicYatLgKI9edgiG3bWZz5Ee7jnIPF2uecm+uZa7rLxPBxJtk1oL7L
	/C+KZOHcC9XLmtJsd11k76crg+iZc+2XuJuDuE6stVc5XMtVQR6ZIyjT/pQGyNXlZeXgKWN9/je
	EeAaIHOv7t+7NfiE82DUiYvc9Fx2NF+mQWKjHA4/ZVPR/Jqj4YgysebNQiib+kC8nQs7cRnspyo
	vD+z8SUJmWEzVU9MQWDe+rJk1ilm/ontHGkgiuaXir0lEek7DA+dcs171V2l6/wMacFCx8ilz38
	OFZftmstR+wyzvGhgZWjK76VkQ==
X-Received: by 2002:a17:903:38c5:b0:2f0:b7be:24ac with SMTP id d9443c01a7336-2f0b7be3331mr218441915ad.17.1796073576447;
        Mon, 30 Nov 2026 13:19:36 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f13aa98101sm33997205ad.28.2026.11.30.13.19.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 1/4] python3-icecream: upgrade 2.2.0 -> 2.3.0
Date: Mon, 30 Nov 2026 13:19:28 -0800
Message-ID: <20261130211931.1887381-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130211931.1887381-1-khem.raj@oss.qualcomm.com>
References: <20261130211931.1887381-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133608
Content-Type: text/plain; charset="utf-8"

- new ic.timer, a decorator and context manager that measures how long
  code takes
- colours are turned off when the output is not a terminal
- fixes an IndexError when repr() returns an empty string
- the sdist now ships the tests and tox.ini

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-icecream_2.2.0.bb => python3-icecream_2.3.0.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-icecream_2.2.0.bb => python3-icecream_2.3.0.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-icecream_2.2.0.bb b/meta-python/recipes-devtools/python/python3-icecream_2.3.0.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-icecream_2.2.0.bb
rename to meta-python/recipes-devtools/python/python3-icecream_2.3.0.bb
index e307311834..3a508ce229 100644
--- a/meta-python/recipes-devtools/python/python3-icecream_2.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-icecream_2.3.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/gruns/icecream"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=eca5ce1610d64ed40920efdce85ff8d1"
 
-SRC_URI[sha256sum] = "9d7f244187f00a13f4ac77d176990e187e9c279d6cac4f7548e338291ad97343"
+SRC_URI[sha256sum] = "5fc512b2c8b858e9b2daf32fada338f1f0c2615db8a2e39fd71c633a0dc6c907"
 
 inherit pypi setuptools3
 
