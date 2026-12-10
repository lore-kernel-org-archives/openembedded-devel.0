Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24264.1796918687313070972
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 08:04:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=tI+kqBTM;
 spf=pass (domain: konsulko.com, ip: 209.85.128.52, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso9246305e9.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 08:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796918686; x=1797523486; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+jPqFxbndcwSZAyY44i05uIepcZetPO1rx+h23tLHKs=;
        b=tI+kqBTM5jVbODN/SvH+PDiZijamgcvG5G8+uLslaF6TORKoCap8Xinviy4PobhddP
         7bk/FsCc2NVRgzdhTa5uL6WBuXSz8/SO+sMY1LPUb47ZymSUPz130gD/urUF+Cymw7nD
         P6VQI87LIMZHBGu9ksMS/xmQhCpQq00pMSyWU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918686; x=1797523486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+jPqFxbndcwSZAyY44i05uIepcZetPO1rx+h23tLHKs=;
        b=itVNXWmOPiy6xbJI0wkRScNrOGh6fKSVM5w9O669gSXkrFEjmGhnc/ckiYblyaUz+h
         BW2G6kEm62ZWSk6qiwzR0qoELRprLB/WpspFu8V3tL0JbBuPT9U4b5O7yQb8L8EFQ3f4
         A+vDUoqrBHII6Gp+EkjyC6biPbp+V4yjPI9L6HLH7bkr5TmiExnG1F0thNAy88R8Tbo1
         i4Qot5V6I0PTPq9soGSIKZAGGUqo6IsSFTLmYVAtmf65BPXwtT9DSf/LVtCoUlnauNoN
         fjoWgN7bM4TcatX0bniBVCo4SH57GeC9k688DXfBHla8ZaEHPhUsRDT0kWFcXMDWrxO/
         NOjg==
X-Gm-Message-State: APuU4Z9yMrtS8Kw1sMi99tOq8LXUoTnhKsBU0pl9W2eiVxPaRERWAuY/
	99aGJ43OiiPUuxvNxJ3G2FCvh+8+gj7HAxgLlSulUKXypRofGxGTvwbhyQNLrtCj1Ti+YOO9E//
	iwlq/
X-Gm-Gg: AZFdTZey4yRjETFVZ1XXa8SayGxlosa+wXK9kU+JsQRuAOHrJMJ6IkCT+MnuqfL9e1V
	C7nLd1fj+pqwT6bXRd9BFU69txZB5XwTk+Tsxfzl4vLhp5X2y9qrW4Qbd10rEpNx3Ss03mmreaQ
	T3wYQDUyHpCylmK3froIJkBk//2qpZBCF8u0A+nQNDFa8W0ngRvUsk1ZyT+JBBkg1pfIjFz5HoA
	Xm24uQ/cXG7U7XkvwIHSU5mPsfrfpsXzeH7p6qWNNrBXc3oxov4//x9JIH+jdLYlKxceQMjlPQz
	uHj+WtCeGtJiqWD+xtrCRiFB1+3ZBnXF2Qwmvy9bes1ItYU4VeGeLTM/FZXahhGO0Wu+b/8B0np
	8NK581zJUU+ZrkGxqq+xfjnnD2aSE02eSNe9UXJgQuABWVZm9+Zi2KdV1XO0nlx7Qoj3vBUH9hY
	exaI6fqTK5csR3YwDxDS3MAo353IK9xCgO7cKeDfLjZCemCbzc+3PhH6gh+8VrgPLFpb9/wK6Cc
	VxbUbK/STy93McRSIjzummBnfnVCUGDqHXvQuDwMhoo9wW1yNkFRjd3udYF10AOUbPZOTNmzIc5
	xzBtilD9s8XL80yq3G/nf8ceHQvZVCyOEYfXKr2elUhbK9AWKNnbmZDhLvKXLy7XNWiYIu4otXC
	8coKosWPDNnx9YFoQiAUVf7LmNGr2ztjEin+tsvbQL/Nr8KZl6wwnPw==
X-Received: by 2002:a05:600c:5246:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bc1e19774emr38943335e9.35.1796918685951;
        Thu, 10 Dec 2026 08:04:45 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b6dcbsm70465385e9.6.2026.12.10.08.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:04:45 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 3/6] libspiro: Upgrade 20240903 -> 20261208
Date: Thu, 10 Dec 2026 18:04:38 +0200
Message-ID: <20261210160441.1619112-3-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210160441.1619112-1-leon.anavi@konsulko.com>
References: <20261210160441.1619112-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 16:04:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134312
Content-Type: text/plain; charset="utf-8"

Upgrade to release 20261208:

- Bug and patch found by shiyuan in PR #33.
- Further improvements based on ensuring a NULL is returned for
  user usable functions.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../fontforge/{libspiro_20240903.bb => libspiro_20261208.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/fontforge/{libspiro_20240903.bb => libspiro_20261208.bb} (87%)

diff --git a/meta-oe/recipes-graphics/fontforge/libspiro_20240903.bb b/meta-oe/recipes-graphics/fontforge/libspiro_20261208.bb
similarity index 87%
rename from meta-oe/recipes-graphics/fontforge/libspiro_20240903.bb
rename to meta-oe/recipes-graphics/fontforge/libspiro_20261208.bb
index 7e07906e17..d7fcc6da59 100644
--- a/meta-oe/recipes-graphics/fontforge/libspiro_20240903.bb
+++ b/meta-oe/recipes-graphics/fontforge/libspiro_20261208.bb
@@ -7,7 +7,7 @@ LICENSE = "GPL-3.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
 
 SRC_URI = "https://github.com/fontforge/libspiro/releases/download/${PV}/libspiro-dist-${PV}.tar.gz"
-SRC_URI[sha256sum] = "1412a21b943c6e1db834ee2d74145aad20b3f62b12152d475613b8241d9cde10"
+SRC_URI[sha256sum] = "26173531494e2da8661f59fde227449bbe447c1b5f88f78b416643be185d100b"
 
 UPSTREAM_CHECK_URI = "https://github.com/fontforge/libspiro/releases"
 UPSTREAM_CHECK_REGEX = "(?P<pver>\d+)"
-- 
2.47.3

