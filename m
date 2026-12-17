Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17782.1797503788813815785
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=EyO/FB5f;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386bd881d39so1193388eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503788; x=1798108588; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qw6dGBtyIl6uS2FM7toNpXGzeRAu3IzBUN/hb40xoOo=;
        b=EyO/FB5f3wn8ODgTuQ9K1cAV0fOn5sb/dTKwd3LRqi58NwGps05i3YR7zHoAE/7qQ5
         rHqoYagReTkAq29fxO/MQ+ILH5kcWQwUeuAa4s3uqSMuw9Bh4uaTggVMJs1Q+g7ozBhw
         yz18o3B5JHq/6aDSV7QViNJ1Z21xcls7PWbFMJ4oEGTOVfl4e3YBbqSlGLkmp8HiZMU+
         2xqkFaDC4WMqEQAusORnIelGQKHrCFKpfA5U4io+B+CdONTlJ8D2q5IC74Nl+8W9CL38
         oKsGGVKnLpxthLd3tug2R4qr1CZe8WWDk45HdAQ6AnQjtjhZtzhaxSnfiGXqIBZPEXvi
         +ESw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503788; x=1798108588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qw6dGBtyIl6uS2FM7toNpXGzeRAu3IzBUN/hb40xoOo=;
        b=p3PtqVc90T3jgMS1UKjVonWtO2IWHUPvUR2fcHwxMwLoQ5Gqyqsikac++5ru/AUQdp
         6TtnL3tmIPmdoBoCYnZQ6aYHJg8JkeubEdKxrAbNslMevprRMImzW9hs2CssiXH/8wgq
         S6xagysEdrQZEmaPPSeo+wjQvLUEs2G+0MKvy+GU2nGzjgKA8/GeJF7Jqm9Zmb2alfNX
         20ea/z9tBnddlgZhNWJiWkrQUaOjisxAmaTrJg2mNgJ7YQZlH+iP54yey9yuBwGnM2JH
         sUIe6ThNs+nuASv5F+JaTRbO2fHw+tWaLblGzz8R/SE02y05Ml59dthpfHk+CFP03dED
         rUyg==
X-Gm-Message-State: AB4q+uFvEBVdEpKdX6vTi2Akr+tUnfrFIdkbgxEcG3hntOHYAEz/k7mm
	J/LctGKW6pbQ1PNPZoDac6ZjHyhCHWLaM7ppUUW6ojCLxb9uNWRDBZJietTrGqH1TbE=
X-Gm-Gg: AZFdTZdQ2OCiYEwYYCRdIo9XT3hGeECvWe46CrS9Um0TA+uvwcPilIrSYsmOVF7kg25
	pI/dBMjJoTPbxQjUWEkmLGC4a0awrcHxbqYJHsOorBVF0JDLat8061X4cu2bTYl9Wq33HwqiE1t
	ky3TsTxxdXCufyNUYfFnIe8dvSIRSMZyRU0lc36owE0YIGC4W0iEav5t1WZZrVpBr2IAzHlINnb
	uKhva0SUc0ATMH4bW5+qCYiUoZn5ivWWf6hOnHolM5iyfy8jURiq4prLHJKOPnJwwxLZjPzBZH0
	x31c7Wr6ojDKFUnI5by4mqkwWMsQj6D6nPzFwH/93S6F2sINCBVhpOl6SUoVB8gNQHHa5j6Bm4v
	YehcZkEV3yVyuK2/alLphcTILgD3vblCkRF0rFLbGwtbMOa5WKOVxF0KXj7cxJPZa2q5tL4SBF/
	GUQ66yFFkuhddtfgN6ZdQWXx9eQlahf/EL/z9aT3HV6LMOWn8dMkcVLNapDh/7aHr2j0QwTI7ld
	pDdoX5I0x45LMljiG2g1OYZEtHu5WW+BnjgZxebkK/D30kL8P2cCVPwpnfZP8U2g4+YMDsixC6s
	kzyNBTuE8XbRzQAKm7KIqVSVMkVoxDk+dHHRKy9z/XsXmyt0mOg40Iiq1uYS8jhpJsc0uD57dC1
	pdU0jyFO4nQV8P4KN4QaI60C2JwGYf2BUSnYUsmFcq0teEg3s/MbB9/vWBB5eW9WAHdAhwVKgIK
	3gYitVjnPlpR/mS7wSbp1nnfsmTW5KOHMmCzzgB+Frl76CPNBoPGDtC8QVIbwXc+JJLJCmZx/g7
	Ah/+1qkXraXiJr8R30dz/7Yzm4nSQYqgvHhQq7YYxe6aP7JA4P4+Fl58w2igXeSk+TSWoxkfIaX
	iPG0Rn4NlfECuotZiPNIDDBgCzCfiubB3dQVVsI2eg0DZZQ=
X-Received: by 2002:a05:7300:691c:b0:376:6530:248f with SMTP id 5a478bee46e88-38a7261a7admr1596878eec.24.1797503788060;
        Thu, 17 Dec 2026 02:36:28 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:27 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 14/30] python3-markdown-it-py: Upgrade 4.3.0 -> 4.4.0
Date: Thu, 17 Dec 2026 02:35:54 -0800
Message-ID: <20261217103610.603544-15-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134580
Content-Type: text/plain; charset="utf-8"

- Security: fix exponential or quadratic parse time on crafted input
  (HTML tags with non-ASCII whitespace, inline HTML comments, linkify,
  smart quotes); the linkify extra now needs linkify-it-py >= 2.2.1
- Fix an IndexError on short quoted input
- New Token.require_map() and highlight_verbatim option
- Ports parsing rules from markdown-it 15.1.0 / CommonMark 0.31.2, with
  some output changes (non-ASCII whitespace kept around headings and
  paragraphs, backslash before a space, reference definitions)

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-markdown-it-py_4.3.0.bb => python3-markdown-it-py_4.4.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-markdown-it-py_4.3.0.bb => python3-markdown-it-py_4.4.0.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-markdown-it-py_4.3.0.bb b/meta-python/recipes-devtools/python/python3-markdown-it-py_4.4.0.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-markdown-it-py_4.3.0.bb
rename to meta-python/recipes-devtools/python/python3-markdown-it-py_4.4.0.bb
index 31b6a0573d..cb360863f4 100644
--- a/meta-python/recipes-devtools/python/python3-markdown-it-py_4.3.0.bb
+++ b/meta-python/recipes-devtools/python/python3-markdown-it-py_4.4.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/executablebooks/markdown-it-py"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=a38a1697260a7ad7bf29f44b362db1fc"
 
-SRC_URI[sha256sum] = "91a58fa5b72c71a40cf7177250fd767480d7a2bb3ac426ccfb76fb90305fdaaa"
+SRC_URI[sha256sum] = "fd3818d620986c906b06e15cd8d2013a55fe58c948ce1fe6f2ebf926145a0503"
 
 inherit pypi python_flit_core
 
