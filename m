Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34422.1798721610198304119
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ihQQeAdL;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso15342193eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721610; x=1799326410; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+EglCwIK+Ae7iUn9B9foTxtbGQjn4Mxg9e5tyzgfebE=;
        b=ihQQeAdL4YheUrD2WxxFokkgrmx/w09mkSRJYkZMKRGp4qPyN/oW18k2t/vLzApqLB
         9Y4Nz67iOj+jYxROejp8oycgIjQNA6njGBwxxvEzQLzL/4EIJN+N3wGZIBD6CjdIYcP4
         viSTEYac48iHkunNpEKlzqo2FtDYvayIxtKI07cvLkZ4/czVGS9O7ASbWo86cegpVC90
         xUYyl7OKQo3MnxRUQoV+ZiKjRgrmv9pecCOWtD0oREjpq5ro86wWNi+bi7F8bbJokPqx
         8HQd+jnEw4/NT3C1a99cecWjpdZ5vZ5Iblq7dW7u3PG2rNstHMXtF6oxeCFTUNniXfHF
         kkVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721610; x=1799326410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+EglCwIK+Ae7iUn9B9foTxtbGQjn4Mxg9e5tyzgfebE=;
        b=NRBHiEYJHc/P8WKUaA6I59uCNvMVKM0iJhpmRLg7eQjDPdrNNVFQ5OMzIo9IGMPuZK
         awXlKJ5CSu5mT51lE94YhLqiz3ppDmtXrHlX6MAAfKyqfliRdggcS+izy76U0QEJbA6k
         HvYJ7AeBQuDUj7XV0x8bSDZRsMdkBvvsVKvGio4EkUntBRt+3uw8oGESY6ycnsCIn9XX
         9XPeiPFj+UAag9J55ZccokmuJX1U5yftpACUa5UVAMP3Ib14Hk9+Af0chmc92VP73TNS
         zboB2IPGlq9fFivIazZMo1LwfXRH3kv9qScThwI2FPsEJ5CDVMUWVcHJoGiA2WVTOFKA
         d1PA==
X-Gm-Message-State: AB4q+uG8ThTIRrbk4Z89rLT7bT7QIzLUZkBe0i8OkfVAG6UuSqz0QAWX
	Ur0dyORd6Ebm62/06kK81CsDqMXaFXTg+/rpAUtV2y2pm3LqDP/WCSg0C7Xp8wAL0pg=
X-Gm-Gg: AZFdTZc1QzqCjL39Tg0O+B5T3FLauswJgogRC6ztaJvVGtX3DmXGoVcmADWtNIotjuz
	UziVoylFeCZrEvKj0WH/ywKR3CgtDiUdATshXJ2gbo6yfAKZ99jwZb0ssUMnWPXnRWd1xP7qQOk
	UfMd/0zt1+5ro3JUQozjNSk1fvYeh3dOH6ueqtVG+zefZp9an5dqZfTPW5FNGw63+3q2RmhwvRw
	jJRqbIcIQMw/LJt58hMM+GFErOAQJ35Lj9DWcrbcv1u3jchg40R6uKxa48XSD0FdcwlTdY2SKoT
	FSKjIzG98vWCVg2/su0JZjukITvyx4lISUuk+7o8ncwt/FM+4OmZ6hiCC3+MzH9xVUowJ4T4W6o
	fCazIlI3Un1dlPGQ0KqAMwL2fsbm1yUxb5dohrsi61beZj7laFwpOB226E5+HrGjrZ3TaiM/jS8
	6RgVQtB/Fm7yBsdobM2oEItZjFZTiEwiLToZy/e80hcX9KUZdrDG4bF2b2HrkfD2ZXGCE/l04Bv
	fEZwicC2vSPEy5WoipaF7Psvj4eLROZTrPXZ8rVSUSfHpBuTX1LEgVNdhSpvJzSeYh9FlnXgcuP
	WOefjU0nO5fEomqKUco4pKrM7KsBfrbE6Mh0ZeuiAMXBasdIwqUWkPUwyXLHj0sOaFCsRf5tJTF
	xSDjj/yEy6fp1rpbxZZ03U0603re/6mUoUg9JcILxqCcTEHoRn2dLjPs0HYounleylJ3Xu1Mrgm
	I94I27TC6x8zZJyc5tq6t6aPGjFnBmu74DdpHXRXtEuFfVFXPjMlHGHvmPJ3Vvj+QfqhWBp+whp
	RI6KyXJBfRngeyJoFkhyA5E7f6Qm54sVZRWYXk6s5gXWZ7DmkbW1/SSBuNrhq287du41cUC75s3
	8n62a6XYlutXs8lpzCr/8mC0AA==
X-Received: by 2002:a05:7300:fe0b:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-38b27880f0dmr41838840eec.31.1798721609472;
        Thu, 31 Dec 2026 04:53:29 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm52376129eec.10.2026.12.31.04.53.28
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 04/11] inotify-tools: Upgrade 4.26.334 -> 4.26.346
Date: Thu, 31 Dec 2026 04:53:17 -0800
Message-ID: <20261231125324.167838-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
References: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135213
Content-Type: text/plain; charset="utf-8"

inotifywait -m no longer reports writes to its own output file, which
could loop endlessly if that file is in a watched directory. Recursive
watches continue if a file disappears during the scan, and the fanotify
debug lines go to stderr.

The crates did not change.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{inotify-tools_4.26.334.bb => inotify-tools_4.26.346.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.334.bb => inotify-tools_4.26.346.bb} (94%)

diff --git a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.334.bb b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.346.bb
similarity index 94%
rename from meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.334.bb
rename to meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.346.bb
index 5c7a5f52c0..73aa71e778 100644
--- a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.334.bb
+++ b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.346.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=ac6c26e52aea428ee7f56dc2c56424c6"
 SRC_URI = "https://github.com/${BPN}/${BPN}/releases/download/${PV}/${BP}.tar.gz \
            file://run-ptest \
            "
-SRC_URI[sha256sum] = "3dcf6b99f0e182351d5de47bbbac389fe6d9d3a7af42b7f3c8c9e450336a3f26"
+SRC_URI[sha256sum] = "8a07bf0e0a30e098a22463f3630e2bc67c4acfa78a07dfd9dac24eb1dd2c12fd"
 
 UPSTREAM_CHECK_URI = "https://github.com/${BPN}/${BPN}/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)"
