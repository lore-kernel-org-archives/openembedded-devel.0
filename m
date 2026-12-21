Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47391.1797848274860752513
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:17:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FyE71mde;
 spf=pass (domain: gmail.com, ip: 209.85.215.172, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so1905039a12.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848274; x=1798453074; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kxbLqPZy2E0Lu4YhyiXoWjRSjdzt09f7AfQN9tZIKjc=;
        b=FyE71mdePNpSevMrbscImpBG3YoPsWLpHqIUJwSK39OVTwV4g81582dBP6lhC2X/YP
         D/LVBP/+Pz1C2m5tLQpGqWld4a76hsdWQ5KeGKUoffrccFQTtmeoyfqX4PJ04PlUyzIz
         C+lR7g44s+XHYe6FojMTo/bMToK70m3x/+HhyZBbOg5U2FiLpytJsM7CLbrOX4RJnYqx
         5a8UXK35MOzyzJgx86C8zkVzWq+FijAKW3SPEzlLtkII+wR1gKoTOomS7ZbKcfnbwE7o
         2+FJD5P/TTb7sGMDGDampwsozRoEQwqOAxhsc4b1F3Y2NaTxiAEbu1bbIbLVlN4XiTNs
         oS5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848274; x=1798453074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kxbLqPZy2E0Lu4YhyiXoWjRSjdzt09f7AfQN9tZIKjc=;
        b=HqurY/CPgLP7cSqDepOWpT+or/L7m1uzXkaS50Zt8V5ac+dQZnVyAHRtLlFebnnz2W
         ruze8TPOA+SDCbq3nkLy/txGoJLQZ8xJLZwcmz5RcvF1AaYUJIl1ux0hYlKcOJlfjTVP
         QavilnfdtCwJWb6G1NvQmB5nfoxzk/Okv0s+UwABy5kOBYWgAxdwiGJ6fl/MrKoS4qix
         D4cGyoBDkB1Sle227FsArTc9tnEG019S7KHKozkY6onQQor6IeDQqLlCeLEo7d/ClW32
         Uj+e+xyAb8ypwdLDLo/Gz4q0S8cYtASmwMmGJiI1FNEOtGC0wRrfrka/QvFNwp2sP0+6
         k9tg==
X-Gm-Message-State: AB4q+uFx8ljr566ec489D8/BYIHYemx3cxUhPRrD0Qb34+yKTjtDjRbM
	rH1H+7MkWorgsU+8nEhX7O18yYzfdusYAX0gbDTCxzzfJrDwojzInmA8ifi2FA==
X-Gm-Gg: AZFdTZdPtpt6TwuZc+njHnPInQNeZxUJpgOS+Z1rK5Jw5xVtD3AKBnbAuCMueTC68kg
	ULnhB9dbwnwpa/bzLRJeapWcKH2sIxl0NlCwlPY1MGh6aelmEbEj+IyRl7caqiEs+ygFOlV0vG5
	xe359ox+dVg0mqBPjHRhsf/7CiCg/2TjdrTMXrtC6gxwaZ1jMEzrZNwA/cXjJ01VYLxmzOYQVtI
	ayp8kOLuTctOiuAm4a8f1nMnjAhfb4rMLfOBQoHQFE2hS5Dvv7bWpa/Kuza4wxa8HLr3zpoSCZN
	tlJd11LxXEHmVu+4wTl+h51Ru6dMZsEdkWP+LoxIgtCnatJv6LRYuyuFr4yxLB0SUL1Gj+GAICN
	Dx5+4p399lUoASB0SQAE7XQNLRFISVnFwpaMr98+79lVKieOU2xYIqaZtqA72glvCvqJwi/1qyh
	6oEK2PZp1WS6byG9DTMqBWl64B+cHRgP8LXh6cjsP/ZkJ/LcBD5O6bU1KulWj3CAT3LyBxn0383
	Dp/UzET3mAWgNTB95CdIVfva8wW3z2dJjhrxHbxVN0tZ3wnU5FOGnkLLW8Ns8ZhGc20pmj+2g1M
	Eg6wb5iqwjd6DAmCW4iHrQgxsgMazss12GH+XtOXeUtfL7aEA6EyEwEXLe/rLqFSsIpgrbv6X4D
	zV5DK4H9NWEZSCVD/0G/LkKmsJb52QLcBJypUdVxaH1Qk
X-Received: by 2002:a05:6a20:734b:b0:424:7416:6e02 with SMTP id adf61e73a8af0-42cb718ff93mr5957407637.34.1797848274169;
        Mon, 21 Dec 2026 02:17:54 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:17:53 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-webserver][blacksail][PATCH 4/25] apache2: Upgrade 2.4.71 -> 2.4.72
Date: Mon, 21 Dec 2026 23:17:14 +1300
Message-ID: <20261221101736.2032361-4-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:17:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134735
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security release, fixes:

- CVE-2026-58577: mod_http2 use-after-free in nghttp2 user_data
- CVE-2026-141404: mod_http2 reachable assertion in stream setup
- CVE-2026-140065: mod_ssl per-directory SSLVerifyDepth bypass
- CVE-2026-138785: mod_http2 race condition in the allocator
- CVE-2026-138782: mod_http2 NULL pointer dereference on an overlong
  :method pseudo-header

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 1e38744904889561de9829f8cc8b891c9b1e621d)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../apache2/{apache2_2.4.71.bb => apache2_2.4.72.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.71.bb => apache2_2.4.72.bb} (99%)

diff --git a/meta-webserver/recipes-httpd/apache2/apache2_2.4.71.bb b/meta-webserver/recipes-httpd/apache2/apache2_2.4.72.bb
similarity index 99%
rename from meta-webserver/recipes-httpd/apache2/apache2_2.4.71.bb
rename to meta-webserver/recipes-httpd/apache2/apache2_2.4.72.bb
index 35c4b2f8b9..f8684d62dc 100644
--- a/meta-webserver/recipes-httpd/apache2/apache2_2.4.71.bb
+++ b/meta-webserver/recipes-httpd/apache2/apache2_2.4.72.bb
@@ -27,7 +27,7 @@ SRC_URI:append:class-target = " \
            "
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=bddeddfac80b2c9a882241d008bb41c3"
-SRC_URI[sha256sum] = "2bc5da5a33c247341de082717d4ebcb5cb49e8b73a05b7fddf7d5d6dc2f8de62"
+SRC_URI[sha256sum] = "da1f6afbe82a8f4425a0b1990c7faf1f8dc0432e12ed540680c6d9054ec37051"
 
 S = "${UNPACKDIR}/httpd-${PV}"
 
