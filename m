Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.49608.1797142145748955823
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:09:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UQzoy0UI;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so5763128eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:09:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142145; x=1797746945; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CIgnPPwQJ9qgt3iPPQF71oahG9p4ZRIdgi/iK+/UGU4=;
        b=UQzoy0UIOIUj7hkG2bXDwYasFZmNhkInhWD3o3Tutc00cczq5JxxI+asJ0CbzAIrfx
         +X7NJHjr2EekkfkwLQFzgGgABB2lSpEuTv2le4Ve5DNRzY9lUsYZzmzsKTYXPtLp07Kx
         rRS1Ou9LaYWv3IhoZQY1/eoZCm+zvEARCV0LLz4mPiIA4VZrJVi1y5at3xiR07OAmwoA
         jFapDzJkHyUelopBZ49H77ZytJ1t+YWYaQN6xiujMj/sxJhVvkkvugFuRHGVjzSJI3EG
         dQahyAL1D6daMtJJDUCS+SzCT1DflDpfwxlflPbd2/76trzEcAN3k3sfoMK8t1utxli1
         dt2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142145; x=1797746945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CIgnPPwQJ9qgt3iPPQF71oahG9p4ZRIdgi/iK+/UGU4=;
        b=OrWoWPAs4yFfFK4QLWbassIYSxO9xIKhJ9F6oioVI0KsPJlOyYPUDeHjSvnhjZDmDP
         uuPsGzSdhhYopCDgayadjnycWSV5loQz/WTC0Q/6+Ulk7SkJ/4USLOaJ/GfwWcy5up8S
         kBm7p5kLWEGSadAZoJf55n3ENz73S+gpbF9wLvW5yodIP6F0nGJwZBixpThpUi0+P6Sr
         wG0alA5N5qQ766pc9NhH4efKKINfwRNEoPyGnTjaJ5nP2cbKUkWVxNwIO92KQt0XsUcK
         9xHcxTD12CKj3aIN5nF9rL2ps6gdW6bE0VXJ5j5kcy1z7EW7XiK9eiRJ1N8C5lUJ0l5M
         Oewg==
X-Gm-Message-State: AB4q+uHlKbZZJLEFaWr5yTHg30fBgzGjDafim04vPLmDBnnC8NJLJeit
	uOZ/F6MPMTItyXxqaRw4pTHg37Hw7LEawOK802Jlz0/zVYG/wU3Ujn9/jdgx4PwhsLI=
X-Gm-Gg: AZFdTZcnQptIocmce1KRG6n9yS/jhBuB5943V49tE3KVwdzgmGTfbc6owakeG59OH4W
	ZwleN6DUdksenbusMMJ8+AjASpqRrgk3qeY+xVsQcOSKr0NF2HBFB/dslYhAD/7m/T/qNf08PsZ
	eifl1NZIcYCII7nav6poCZDIfMtm5unrOphHkTzIqCwsaImzathq+GHIWCpMIilP3Z4k360fp0H
	hfES71k6VNbe3B+qQdDd7c7lxTyKJSkjCz/AX8+EuYhB/CZpNMDYgvpreKEdoREHgBIokmyiHPs
	NHAL92Guq+NzlwiL6JdDS8057crquv0KK0Pwx9w0/VaapcpsOAE8t7Lw4nxQ9lP0573U7a2UovM
	9806bgWuw9JEeak5hYOUXCRohAewvmGoe+qMPRQTZ0LeQpD9Sx9ECkgPHludF+xjLQuEGLzwude
	S+cOGAV0P7CyyV8gcvVcD08/YeIUtmZ3pdltPhmSclv4TB1kC7i6pM7SqPwVkhz7N78sKggqT3u
	4STvVXPU5VqoVhLS5e5nZ1MwL40T/Cxsqw4lUCcOE2L2mpCpiwpvbkjcF+ccZZh/tbq/hIrOt60
	RjXf8EBKvt+LQmnUhoWp3spT4R1edwfQ0yq8Gg0NWsdkz+0K6Qq2su+U8KBy+YHWj5bl7UUiyMj
	qOEAiyxzfiaxpAcWO1yhIBsOsotxYf7dGrMcVPVU+we228GFci0iak/yVx0wR5uU8NLgL4FGbPa
	6vm+uP5nf+YyEtXFdOZew4qwpvfZWIHtieQHrHfILZY9drtyQidjebhXn8XZFzas0gQvY7stXof
	cUgwUrCmhXIj0EWfYn7ELkQy5ACT+3m7LzIH1VwDJt5AaAvewHypLzCKdHtOP9Qt5aDoydrrrE9
	xZiDP1z9TAhyV+ncT5D/JniXsQ==
X-Received: by 2002:a05:7300:2d08:b0:387:4b50:f0e7 with SMTP id 5a478bee46e88-389fc97c606mr3543111eec.32.1797142145076;
        Sat, 12 Dec 2026 22:09:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm17079692eec.7.2026.12.12.22.09.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:09:04 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 4/7] python3-pycurl: Upgrade 7.49.0 -> 7.49.1
Date: Sat, 12 Dec 2026 22:08:56 -0800
Message-ID: <20261213060859.1403123-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060859.1403123-1-khem.raj@oss.qualcomm.com>
References: <20261213060859.1403123-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134403
Content-Type: text/plain; charset="utf-8"

Fix a free-threaded deadlock when a Curl attached to a share is
deallocated and a CurlShare.close() race on free-threaded builds, stop
POSTFIELDSIZE from reading past the POST data, keep the closesocket
callback alive while its connection is used, and fix cainfo/capath
autodetection on Fedora 44+.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-pycurl_7.49.0.bb => python3-pycurl_7.49.1.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pycurl_7.49.0.bb => python3-pycurl_7.49.1.bb} (92%)

diff --git a/meta-python/recipes-devtools/python/python3-pycurl_7.49.0.bb b/meta-python/recipes-devtools/python/python3-pycurl_7.49.1.bb
similarity index 92%
rename from meta-python/recipes-devtools/python/python3-pycurl_7.49.0.bb
rename to meta-python/recipes-devtools/python/python3-pycurl_7.49.1.bb
index cb24dce520..6f16857f81 100644
--- a/meta-python/recipes-devtools/python/python3-pycurl_7.49.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pycurl_7.49.1.bb
@@ -12,7 +12,7 @@ LIC_FILES_CHKSUM = "file://COPYING-LGPL;md5=4bf661c1e3793e55c8d1051bc5e0ae21 \
                     file://COPYING-MIT;md5=be42e1b1e58c8d59c2901fd747bfc55d \
                     "
 
-SRC_URI[sha256sum] = "d4327da9dea72768f942f831bbaa5a64adca4d7c89f3141da7a833d3c600ab90"
+SRC_URI[sha256sum] = "585a18be40347ac9129efa41dec37e7250fb3f204d88be91cee77284e327a899"
 
 SRC_URI += " file://run-ptest"
 
