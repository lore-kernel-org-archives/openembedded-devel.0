Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12574.1796634888600251700
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:14:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=j9ptLjdF;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso6985310eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:14:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634888; x=1797239688; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pfzr9W81u1xtgWT8ChR+Xt6v01otpLft75R2svo01lA=;
        b=j9ptLjdFA+LDS6GPP6C7nsJcO6UJfzxwmi23CjFboQ+gg/BgMLKrAi6nCO+xWAqsqa
         HM6bAX3ZlIZa52to0IBODPXyzk0JvAevLcEVd1bxhwzV5UKdkfTzg4LcSSoih3t5KEwB
         S3nTSySBRsCHccozLAVozMw1saavh7j3VbcKRULgEEE2YjOyVHj5Fg32KuG71bRI+Ebl
         nnBecNiQdxsxx0GtOlJKtJeigFUqoIZJDjoS2edAwwM1hCGisavBpJZQAu56m7erIrua
         Ywm8fKA/MWlB22+GFHXbU5XPl9zhmLm8W6SSzaodSiMhe1LYNuQhWHzPOAKeFupD2Hzd
         umpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634888; x=1797239688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pfzr9W81u1xtgWT8ChR+Xt6v01otpLft75R2svo01lA=;
        b=OKqAfzyWkqQH19w43G0cONH9tNLum2NqCBxjCG6rkNJKBozqv4W13qXdtcvxpjY0ox
         USdeTCkUhq9MH9CCfxaJCEGIk1hadP9kyUhVp12e/ixA3N91B/24k/4wC69NLuUMdiJ1
         kRMzgXrcrMBhPz/iC3ac4AkgKYs0TbTzqYJKUkh3LhiXRfrIO081gNZ1D4CBT7xXwSV6
         +Ml6zDV+91K9nYSQiQD9yBL+uPwWC6CE1U2wKqfmykxZPQ1iCujyxHgq8EZKixg6rpge
         5LL2AK9xIh7xtlviq/BA5m2NeDQVogxyZmLnhS3Z/ttkOTTP5y0P5Or1F7Ea2NWaHifY
         pyDA==
X-Gm-Message-State: APuU4Z+YzJO9oVt/6Vh6ZKYJe7o7diWRuXZ2lHrlgZlqaBAZpFB6osuB
	iUxqDlCmI7wQQNFVbFcSc4j8ElDgf45CdBIJf72IcjbHmfMYU8a9t2J4F9/1T6JhL9U=
X-Gm-Gg: AZFdTZdmsopNIE/QKuU17cLBqG8HkhdTm0aGcOdEYSp9baBVQKimGO4AvcXucWZfHeJ
	lhvY4iS+8YsyZe2EPuARXiM1Fm8rctIIitFbLfQlVaiSfFQMASKu3K7DRzdjrqsM8Y+NhDd6RLy
	z82fdWXRjfO/db/xNl4c/tJSHlgE9da36nq8fjcL23hthXC6T30Gc6Rreu3n8qDTOtrZvCSFODG
	br03xJvg9lMQm4FB8UULqP6ZjPLuvjsICLLaZhbxG47/0XSxb3ufgqAHoG0unp636GBzwLcxAt4
	T37u+Xn1GvIfWlRKbM+Hcg5/fItlWHU2C3pHa1Z5wFL+KoOAazyECXNesw8SYVp5cqyGFB3YGdW
	+m0eNSfLKpQBtHIVZDLLZiOo9eGrbjwS1igw3vmZS/7CAMS1c1ALUogMCeT3RKT1cepKnvRur8L
	/tb++PME09kEnmsYE6UJDaZfBv4/xaTcUXY+WL9Z/DCtMg3YaT5qAr/NzC6QGanOiBAw+/75+7h
	7BYvBQJB8aRsztFbLFmdsqt2+hZIrK9S1qwNMIv/Khsva6oI0ODCdvXIhjWpytwKl4xUZBkcoA8
	hRlFIO/DO21Y1xIi0JBzvbv0OvG3IEZS0A4oRYKGUirQtJxeu16POpxe6bAaYKXafn2HMGFP0Ub
	RzDuqRAZiEj0p/XCfyfXaahesfmddC+4jIdMR4h4XH+MScc4c28mcKHiKyGF/K721B08nZEawsX
	m3kvTlDkJZ9yLPoflDsDJwCdTmJJEq45+qW95HYD3gu95ZbgrV9g1t954IM/AO8ZFZuhkSBGwzF
	CCws28yoqvE3JykPnzKthWxYuWX5StPhK1i4Wwdzr3m5JMYyLDlUL9K9KqAbx4YOIIZMkGthCl9
	zz8M
X-Received: by 2002:a05:7300:c019:10b0:381:1eb7:938e with SMTP id 5a478bee46e88-38751fc9377mr11281967eec.4.1796634887892;
        Mon, 07 Dec 2026 01:14:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm43967421eec.25.2026.12.07.01.14.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:14:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 2/5] ser2net: Upgrade 4.6.8 -> 4.6.9
Date: Mon,  7 Dec 2026 01:14:40 -0800
Message-ID: <20261207091444.3768187-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207091444.3768187-1-khem.raj@oss.qualcomm.com>
References: <20261207091444.3768187-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:14:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134178
Content-Type: text/plain; charset="utf-8"

- controller: print user-supplied strings with %s (format string fix)
- auth: initialize cdata before use
- fall back to crypt() when crypt_r() is not available
- a Meson build was added next to autotools

Use an https UPSTREAM_CHECK_URI and add UPSTREAM_CHECK_REGEX for the
release tarballs.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ser2net/{ser2net_4.6.8.bb => ser2net_4.6.9.bb}           | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-connectivity/ser2net/{ser2net_4.6.8.bb => ser2net_4.6.9.bb} (79%)

diff --git a/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.8.bb b/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.9.bb
similarity index 79%
rename from meta-oe/recipes-connectivity/ser2net/ser2net_4.6.8.bb
rename to meta-oe/recipes-connectivity/ser2net/ser2net_4.6.9.bb
index 9b6094e0e6..7f8776946f 100644
--- a/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.8.bb
+++ b/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.9.bb
@@ -11,9 +11,10 @@ SRC_URI = "${SOURCEFORGE_MIRROR}/project/ser2net/ser2net/ser2net-${PV}.tar.gz \
     file://ser2net.service \
 "
 
-SRC_URI[sha256sum] = "e651adcc4cc0d0ceaa36e5997dab9ea7f8aea732b4c87ba6018d2dcc88fbe8e3"
+SRC_URI[sha256sum] = "fe1db70e9d4d1ee425eba01634c6ad3c381968595e32fb6e3ebce15dd1616ccb"
 
-UPSTREAM_CHECK_URI = "http://sourceforge.net/projects/ser2net/files/ser2net"
+UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/ser2net/files/ser2net/"
+UPSTREAM_CHECK_REGEX = "ser2net-(?P<pver>\d+(\.\d+)+)\.tar\.gz"
 
 inherit autotools pkgconfig systemd
 
