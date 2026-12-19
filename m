Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10301.1797657135796222330
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=euU1CoAX;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-389abda70cbso3849789eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657135; x=1798261935; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUvrrEN/8D3vWWF6JH2gcIzJJ9SKZfmO25YfSuXDHNE=;
        b=euU1CoAXk0xGolwMMPVtujFCze+EBuOHh7qNrSLOf4ofc1T8pGmQ8DirQSay/psnU7
         2NBkvRx1drIWfqkMwHz0LP0uCc1wmNCuGYHSiYlkV/6VxGT9ECCRGi7esBHnhVskfo0m
         IMQusGtQ8RU0/HNtzENtquuPSxvZ1KcO4/r4ynjTXYaiG3ItwFkwvLb7vEkM+tVRQwLT
         ksw1yfxQrBXM7a0jjX01knrDrLPHdChCbujemvF7jZ9+7O42+Zj8vjE6OK6WGVj6XsbQ
         1UWjiFLko0gKFx5Z/omfPKoqPyAyfmEOU0H/wqcgwjzb02fF/E9qW1K2gBI22+7/q93B
         B4Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657135; x=1798261935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FUvrrEN/8D3vWWF6JH2gcIzJJ9SKZfmO25YfSuXDHNE=;
        b=HvLswPDEzd1lnnQWR9mwPpKfwVzWovDZbDNsgPah6XtnMXlI8fPGDS2wW9SiWlXMHV
         BoceRgngox+b2FyOwJld1UMSC6s7jVpPVmTCnBThfcm2EtY7YIuVfMjkgDgKCuK7Y/ol
         H7iAcMemqK/osmUPs1ZRpNmvBl0MDFDbeg5roU/rk0yTCguZfnCA4yjmAQplAJWotSI/
         NmhLpt01V3yvunX1dh/2F3sA09fpCvWBnc+avk7N28TL1BPjpxgYkHTHU57gJ882R6CP
         SmlQHTL+8I46Lh7bZA+KMw009kA2VIoUKY9F5IP7nhHxUNxmZumDChqA88u6An6a9pvM
         AzdA==
X-Gm-Message-State: AB4q+uEib23h07+jkIH7k1CtQQVJs2qLVRqOSTbDTGdbLWbHnYfUPgkJ
	40KSEhTSzgo6K+tkq2y+V0Ky7RQZt0qLdWMwD4oL354HX6XPF5qSIdBB7F+MIeqd5II=
X-Gm-Gg: AZFdTZc7w3rtOn9h7KHu5D+oQKdAEwu2kjfWB9YnOrvz4q3+H90UpEEhlRsRvnqxg4z
	dKYwBurgTnZWQmS2Wb7SyCfb5ZAFdsDq1HUwLZ7pahLwvH65CWDvxMiWumJwz1x4cXODZKk9H6Z
	gg50zupQyGFR21V11FmcyZVCpEd2h2lLKMlnpboUvxjreEpf7LMcQSXEwETHtrLDOUStFykRM2t
	TMA92laI3MKAH0LfvmazlZpJcJgI6q5ab7uRszXowPk01sOe0G9LuRt51uTwFpS27V7wdXv8oai
	m8pVhba1NKgBumYvWpQw1Eo55S6almaPlKrEH5VcL0tGOKE4/40fQlYYF3GVhB9oIwTjE1bFVwj
	AzWb/uo47bydoTd9wuBFIyobB3Wt8tL9vBefLsGTsW3FR25e1weXFvbhARxqHRRWCqUPjehZjh8
	dfzTYl4XbSAOoFsQUZpi4bRFtlG3ALC+innbw2icYVlOuYwjqvtov9u7etBnW0nbAhPyG76uZzN
	8FVPt9mqxK2jVDY9P27QLdNxKDx7DR2DZT2BZxy7j/YMsm1akgeXiWcUQJA812Ji2IbLbEGOssL
	ZjDJ1ygcrRuNEfRPnGyLYn6iqNQlDDpIugfBuK6Wb7cbibmUjmmNU+nL2YXTnnE2bdvI2Jcf4B4
	m2Fj4r90Ftc6NN1id38WKAqtUuWfUi56vYNQQkPrCmbRCEAV6QShO3rwyvGfo9UlfuZJ2w/+FKY
	La+6Pxasjyz6yvwJA5pWv4AaMB6GQethooYOnepenob+Oyvs10xCYNxdcxcW9QkEUFVqLNpooqi
	UrXMhF0275HMJZQ6PKg2Qcmzk9aLbdxIA9nxegul8VbMBBxlFVFozJKI94DyoxUagsUIKmBE4jW
	9FdJLU5SCQw40NnUQ3xeG5kpYsJKZx0MJ+hTHSvlnCjdGRI=
X-Received: by 2002:a05:7300:6145:b0:387:2e08:8085 with SMTP id 5a478bee46e88-38a9a4d9148mr1240227eec.31.1797657135171;
        Fri, 18 Dec 2026 21:12:15 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:14 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 29/32] python3-tox: Upgrade 4.69.1 -> 4.70.0
Date: Fri, 18 Dec 2026 21:11:41 -0800
Message-ID: <20261219051144.75146-30-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134696
Content-Type: text/plain; charset="utf-8"

- INI values keep an unescaped '#' between two non-whitespace
  characters (COLOR=#aabbcc); inline comments need a space before '#'.
- Security: mask URL credentials when rejecting an invalid dependency.
- Fixes for overrides with spaces around the key, py{310-} style range
  expansion, --force-dep with deps-only packaging, label output in
  tox config, recreating environments under search-only directories.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-tox_4.69.1.bb => python3-tox_4.70.0.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-tox_4.69.1.bb => python3-tox_4.70.0.bb} (93%)

diff --git a/meta-python/recipes-devtools/python/python3-tox_4.69.1.bb b/meta-python/recipes-devtools/python/python3-tox_4.70.0.bb
similarity index 93%
rename from meta-python/recipes-devtools/python/python3-tox_4.69.1.bb
rename to meta-python/recipes-devtools/python/python3-tox_4.70.0.bb
index a0db14a777..43192280fe 100644
--- a/meta-python/recipes-devtools/python/python3-tox_4.69.1.bb
+++ b/meta-python/recipes-devtools/python/python3-tox_4.70.0.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://tox.readthedocs.org/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
 
-SRC_URI[sha256sum] = "06915b403ff4823a4e882f4e6d90cf1234215ad9d4a64439ee116a34785dfe8d"
+SRC_URI[sha256sum] = "d08a8a5d0f21687d9c31ebf94ad3b95e896e5102c94d10c660139c5c5bb42cf0"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
