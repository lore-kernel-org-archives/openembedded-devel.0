Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8641.1798599029956320343
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 18:50:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PmRo/e3W;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso2086316eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599029; x=1799203829; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uh24a8QxwYmzsK3bYEOnZVu+59xVqu2rHDj7Vn3c5Rk=;
        b=PmRo/e3WSpYh4iOMSMrU9rDFApQArD1aSvpfOBZ8z/KCJKdLFjeqcfwkFbizHee/Qc
         fdvAc4L5Kz3NlRMkOwn8JJH5CWPn+gnNbHNk52psNffLGR8p/OG4Pn4YM6XLyIfBZzZQ
         XkQsdWE6pHjxzKc9okBBfghajQsaIYNa4b+DY1xK0JghKcGtF5f8ScgYiQ+qghiIHW/L
         MZhKDOUSZwA91phWuxybLvYD74bUrk6rNzdjyG8FIE67x3TzXDokTMsXMbJbiKr6fxnv
         dPVsm9id0U1alXLlPPDUSM/IfE3ycR5q7qoJrQ02uTO3gOe5lmewSViWzO/73BUz0LSK
         3zuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599029; x=1799203829;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uh24a8QxwYmzsK3bYEOnZVu+59xVqu2rHDj7Vn3c5Rk=;
        b=KF4W96SgFzVbe9J5mb25weC+C/rKVjITasU40VynE4hoqsaRZTqUulrQLVg2/APRoD
         /ou70p+JCxGNMV+EUom8gL9JxmvJBLcAbdqDywvIdSbOVdd1y/SZTbpysZ5rBfOGbDjh
         YtoytH48UAxP1PsmjDu+Y2no5d2eLEbFPx8syqyIGQcIDm+B7vxH5xXPuifJ6fZttI6+
         wz8W+Hyq3XOadNVQEvY38eAdOZdhpTSRWravZO2RK0LOLb6M0H8emvLHGfpTkuk3sNCH
         oxrTACNyT9kRMFW36zkGXNfXUe19BDpSu9YecatXv8PNbHQh4pXOnVJ0ud1k/LXkkRaE
         S/oA==
X-Gm-Message-State: AB4q+uFHVLaSgogIwdx1Xm8J9UILru1Jt8VOOg6Ep9fOL83kIkvAcWaw
	NYQz9N6sGco8A3hls6Wou/F8uY6I14pff6bQN/2Y5+g+VZoi3qvtAMs5YvozOYH8BbU=
X-Gm-Gg: AZFdTZfpSHrkft8OorjPJM62D0MjLunygQJHdgwnFP75n/yTd7yjMQQFChs6oDfZ21h
	Su4ui+8Jkige1BbywLD93NDRJ115gkOP3Wfuwz47xlgx1TgslwPxVr/vG7QgjmiSURdqccBiBqO
	WYvyRqTWRkBAVpDKjtbq2DFbsyrLp8t4l8kKd6Yx4TK4XRTCexcPBibKkgbXfKvABTNlh6NCH4r
	x9OfgLlE4CFL5VOFZVubFBZay9Crv+v+YewaXizl3MbW373vpHFcZxCTOCCR3Z6QituXFPfYrSk
	samBWn+Z2X105LPu2JY4TTJ2lmRYkbqedoEK36QZYrd1W0LWlSqh5CXSlOw2XuhKNnEGAfOlayu
	35QIco8mOuCysJ8ZoKzJF9NFI0kSXcOCnhhIv893sQB/4Nzs2H2sbkg8ri7Hu/yY55sGmXhbHfj
	4WxKhX5mX40AjNjhNFtpL1UGm04P+iTIQEijak+un6FeONBRGFSUZnVMwmxsl5Hw47MR+3R1sQV
	LJyYlpWQyEdpAer1sCEEQowBITmTZLzryWFJop++V/VwXi6uMwZpkXOfQZIee4rWgyHk3h6ZrcV
	ypu/myuneaylPSsK28B2LWB9o8SMVov7phWilwDBjOB0+QcTOvd0O4d4zC5YkwIL66OcY25Qb7o
	JgQ5w8hcnHBkVbueJrqjTdv9WD+pbB9XLbp5z7IflXOfnYWwUdO4fC2aoHoDy6vF/nR2zT4BzOG
	oL7x0Lt5OJKu427UZ6OYMmTTfGvE6kabKDkWRwkR/i7fEiZWJ705M9AwAxLIrzOxsC3jxhDLoPY
	cjGrq9H0uRauLlBhgV5Gq+9IWBPf/kEUkJWpstEQys/QR4J1TAZRhsPnpi0B1umykSrYHMiW4Mp
	atjK1DtiyP3O6gQ98r8hLCt/WtVjnDPwz5yCWpQ=
X-Received: by 2002:a05:7300:d709:b0:386:b089:3520 with SMTP id 5a478bee46e88-38b182e03c7mr34184578eec.19.1798599029311;
        Tue, 29 Dec 2026 18:50:29 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm36914816eec.19.2026.12.29.18.50.28
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:50:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 0/6] ledmon, gensio, rtorrent and other upgrades
Date: Tue, 29 Dec 2026 18:50:21 -0800
Message-ID: <20261230025027.67153-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 02:50:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135154
Content-Type: text/plain; charset="utf-8"

Six point upgrades. Worth a look:

- gensio 3.0.6 fixes many security problems. The certauth protocol version
  changes: it still works with older versions, but upstream says only
  connections with 3.0.6 on both sides are safe.
- ledmon moved to github.com/md-raid-utilities.
- libtorrent and rtorrent have to be upgraded together.

Built for qemux86-64, qemuarm64 and qemuriscv64 with glibc and musl
(ledmon only for qemux86-64 with glibc, which is all the recipe supports).

Khem Raj (6):
  ledmon: Upgrade 1.1.0 -> 1.2.0
  gensio: Upgrade 3.0.5 -> 3.0.6
  libtorrent: Upgrade 0.16.32 -> 0.16.33
  rtorrent: Upgrade 0.16.32 -> 0.16.33
  tree-sitter-cmake: Upgrade 0.7.6 -> 0.7.7
  inotify-tools: Upgrade 4.26.330 -> 4.26.334

 ...include-sys-select.h-and-sys-types.h.patch | 34 -------------------
 .../{ledmon_1.1.0.bb => ledmon_1.2.0.bb}      | 11 +++---
 .../{gensio_3.0.5.bb => gensio_3.0.6.bb}      |  2 +-
 ...rrent_0.16.32.bb => libtorrent_0.16.33.bb} |  2 +-
 ...torrent_0.16.32.bb => rtorrent_0.16.33.bb} |  2 +-
 ...ke_0.7.6.bb => tree-sitter-cmake_0.7.7.bb} |  2 +-
 ..._4.26.330.bb => inotify-tools_4.26.334.bb} |  2 +-
 7 files changed, 11 insertions(+), 44 deletions(-)
 delete mode 100644 meta-oe/recipes-bsp/ledmon/ledmon/0001-include-sys-select.h-and-sys-types.h.patch
 rename meta-oe/recipes-bsp/ledmon/{ledmon_1.1.0.bb => ledmon_1.2.0.bb} (75%)
 rename meta-oe/recipes-connectivity/gensio/{gensio_3.0.5.bb => gensio_3.0.6.bb} (94%)
 rename meta-oe/recipes-connectivity/libtorrent/{libtorrent_0.16.32.bb => libtorrent_0.16.33.bb} (93%)
 rename meta-oe/recipes-connectivity/rtorrent/{rtorrent_0.16.32.bb => rtorrent_0.16.33.bb} (90%)
 rename meta-oe/recipes-devtools/tree-sitter/{tree-sitter-cmake_0.7.6.bb => tree-sitter-cmake_0.7.7.bb} (80%)
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.330.bb => inotify-tools_4.26.334.bb} (94%)

