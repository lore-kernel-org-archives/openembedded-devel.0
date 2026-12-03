Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11847.1796296626316603839
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0MUKdk+v;
 spf=pass (domain: gmail.com, ip: 209.85.216.49, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso503579a91.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296626; x=1796901426; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMwhjrCpgomZ4KLZsmh/J1lKs8kYt3K7kkNjOa5ZMC0=;
        b=0MUKdk+vV0fbU0/uMmuQwuXgMHEdw8WT4Hm+MXFWoAwAur7hFV4eSbW1xysZNeXKOP
         0EpusveET+AsTS/dQZzi7p9ZZkGXbPQJG94JbyrOY6FMRnXbPhpjB4g8ria3AS4G33vX
         +atEGmCqk5qBY5oyYfXzZesxCj5YFzM5JwlHdW6zTECxUmBwHYUdey3DfiWgIFiDghsK
         gcxaWUD0ZDZeyWljP2LH3EhYpfSLadsRCZ2h+cG5l3n3E3o1+mhvzl7a5i2YlK4Q/OgM
         7dQHo5r25e/WR/P0859Due5rT+M/OUgpsIPu4xik4T5MRAA8R2e3RVJeMx4f8KB1T4xQ
         /KeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296626; x=1796901426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KMwhjrCpgomZ4KLZsmh/J1lKs8kYt3K7kkNjOa5ZMC0=;
        b=ryjWINa35JGxKsl5c9OXgu1EUMBI0gfO+GR7KZJIEuGIXlfLT9JfoY1UZVtM6BoRdW
         Q5SUl453X2RWRltuT/o9aJRFDX80YSHTy+z3o4mn988xgh4I9Qke5G5VnEdItUfzZ/ML
         17TcomNqCa9tcmbBGnCyYPk/plZWahuZlNKCVhInlil4OKZekOcQlYdiJLx6vswgCQya
         sq6cRsfn97OpE9iy7U4mrTDsa9in+UPPWjrjEjIPm3+ZuwV2XziM2XRcuwYzlv08sUlx
         41j2KhGQ8wrgShL/BIUysf56Re6bx4g7puNT02VXVsTTBdnLZ7MJMOCtJ4tWB8wDfkAE
         3PAA==
X-Gm-Message-State: APuU4Z8z37ErazapFU2jspgQFkHnZN0usiEb2KHyun4U4bcn+08PzGHm
	dqi74AHfNFOW5HfDxRlUFIs3cXaIp19mBpXZTF0tuarz7Y/kdqfJ615HT7yQ/eLB
X-Gm-Gg: AZFdTZcvCEqhyMOpLnikKXJ8l6jazrdYnVFxGBy21K/E5vmjLPwriR5/ZD7oASGZDfq
	S+UKWjDxohFThronSan4+crjej9dD1wLm8rGWvjZQN1XFftGfOSXmfgsX6838faxZ6RWPdVRZDP
	FEDUONTMJylaqqKkcz38nSgunGv34o2H9vo+wMarBVSHdJrJbO4tG4N72kdggY1IO6+Q4wnaToC
	/c2hzbc/LUCncMfvNWvHFFnjBeS+tQJ4GSTJCc4PE2bIcZp9ebTR/HTDSOH0VFmm76QL5fB6byx
	e+0zK+Ovz8YIr9cc3GGCaRZrtpkicxxVRlCDOUXv9Wc0QthXvqDgPrlGUaEOzYn0P9P6d2Ky59b
	JoDgC16hffCwZZFNVS/+Fx7VE+YHu58rIoTks7qngtakeeapPYR/EohU0E4/e7CDUjvOpPPFPfJ
	m3t4Z0qJLfvcLXCDGfpWlY/J0bm7pXUUiWdAWkF8WHKCdbkeh9+WK+cre4OSSrdVRZSejIblyRD
	q09H3d2gg97eVvA1kxDixVOT1A79oF1Hh1J5PnG8gKUCZF6WBcjDdhzVS+RT1a6tgIVLE8t0i01
	0aZa3EUBw4X4u7usB9tEfP7r0RoE8xsYnKj69Gr7xjax3zdiKWc9ge2yQnAP9v0UTJMjp8VgXoB
	0YtFqz1DKQCkjZB482jAPpmAG
X-Received: by 2002:a17:90b:5684:b0:3b5:8f72:e476 with SMTP id 98e67ed59e1d1-3b5cb6571b7mr1117348a91.15.1796296625502;
        Thu, 03 Dec 2026 03:17:05 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:05 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 53/95] python3-pybase64: Upgrade 1.5.0 -> 1.5.1
Date: Fri,  4 Dec 2026 00:13:24 +1300
Message-ID: <20261203111406.4182597-53-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:17:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133943
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 1.5.1:

- fix: swap PyBuffer_Release and PyErr_Format to prevent
  Use-After-Release

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 36dcb28f2d27fc9be2684eac61ebf0fe5865eb86)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-pybase64_1.5.0.bb => python3-pybase64_1.5.1.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pybase64_1.5.0.bb => python3-pybase64_1.5.1.bb} (75%)

diff --git a/meta-python/recipes-devtools/python/python3-pybase64_1.5.0.bb b/meta-python/recipes-devtools/python/python3-pybase64_1.5.1.bb
similarity index 75%
rename from meta-python/recipes-devtools/python/python3-pybase64_1.5.0.bb
rename to meta-python/recipes-devtools/python/python3-pybase64_1.5.1.bb
index a07c5042d5..19a8e094a3 100644
--- a/meta-python/recipes-devtools/python/python3-pybase64_1.5.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pybase64_1.5.1.bb
@@ -5,6 +5,6 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=5042ea9bdb8e0560ebab12bceefcd3f7"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "545ab2a433769e3b8e1ce2b4f7b07218bbde202f4954fbfe52948b2522120727"
+SRC_URI[sha256sum] = "aa924f7c2e90349d472d7d57c3680de8d222a32c2d3d07f922ab2f60516e478d"
 
 BBCLASSEXTEND = "native nativesdk"
