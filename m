Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47392.1797848277362713398
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:17:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KouKtg7T;
 spf=pass (domain: gmail.com, ip: 209.85.215.181, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce420ef6a49so754683a12.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848277; x=1798453077; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekqfrOmy6sO4YKnOoWbsosqhF+J4A/b8pdhie87lbEM=;
        b=KouKtg7T9Ks3yNqHDgiU0lJvMyhRSdB/5rbJUXW29Cm2hghsycAGgVpenI5luPZcTw
         xds4dU6dAutQn532KPBTMU2//Vhrw4N4L3msxx93M3HWUMQIZuc4SGlx2pk+A3viv8kG
         Bb7ByLA/GYo92i4CMXYt1ga8qYivVkM3x22QENY8wlMYs1AipqkIQ2MXvX8+l/jTDvnM
         mTOXRkpc9rFQgWd1ilseNs7r5FOtct7r8xQJv0Gur57nqtO8WF0xh3xNN/awv0LpC4dV
         HGWRMoe7WNzMVvVxuB2gGhxdyq1IxIKDR1TBB9+DIVVEJpt/Kd5yMwVDHqj/UHdxcyWU
         O4tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848277; x=1798453077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekqfrOmy6sO4YKnOoWbsosqhF+J4A/b8pdhie87lbEM=;
        b=SjT8t+A5wmENvFWSYHL8/7/BzqK5hbnab3GxHqkmcX8lGciLpkOUvKdFcIxe8UjNBb
         +1OkWLlp6JHTbg7wQmqW2I1hdy/cvjEyJMDIkzg9tE3EPOzO22k2gRseFhNtJjuRgRlF
         IztIsqsVoGNTzeHDOtXz+PWmmqn8wuedpxMTBr5c9GJdKHhhn4n3Dz+Xtkjqcp/15VHT
         HsK0JyYc2mpdu6YEkHMHo0ofMDLyv0lTsLDAAZliPhATl4ocox9C7+bFWnKI//t03mtg
         zEE4LzG+5KJaUM1kaPhbFszIolWaB8pkwTez/29DLx4iDhOF8Q2GchK+6OchY+KNel12
         lZ2Q==
X-Gm-Message-State: AB4q+uHAytbuebz6xbC/Pqz9zePeBCm5xWy1A/9F4tr/AilqXATnxOoa
	0hL5UjD29PzOtU8lBv2c2FdlJ8ZZMuMlUMHpvQ22I01YxWpylGoEUauu1cZPjg==
X-Gm-Gg: AZFdTZcI9Gh9kWlOeN/oiUtd+bl5yK542WKHNo6IumG8sEEvH0FY1GP1taUTJru7MQC
	Mp8t+wsO9Pwrtyb7T7HqvQGzu213a7RZPL9l18AwYrDhPYMhKET/Ebq4swTgpzyahcM0++ApZ2f
	9aeXNUnHlH3B0Xnw5vf8fa4kulIWFpZTlbCIaHqK8i3BgIEFxClNc/sql5qI/+tV+QMPrQOHnE4
	fG8Lw81rph6BF+jNrvB29QXStrYTxp9EAUcmNtVb7XdQwTNXsgSI31kQTltimWhrUf0LffIQqye
	fmiLURd3nP5HyYfvbCEK3dx8crlXyyqnEcicVCX/OPERQkfyFYviRB/cZQyYlOCop9yGBjQSNpx
	yND+Q5UkdwrJNVYMipfN02vC+DTmWEETPF9P9yWatyoXf5WT3MuIZv7McFQWYHRh8qjzkObCUlq
	jlf0dNcdAc/uBKwJlvJkYvIcJHBD9c+SNeuK2fxQlJsTd5o8C/UBGiEfAVHfIJvBfbHnW3lIkX/
	P9z8JYa4v6qVl20r78hzVa5f1CR092seGWFHHxSj6jiZE8WD3QINBs2zODd2kW/TwxmcofUYDV6
	zTQt9JmnJXEpwGL5pFDI2u7VYXVVWDpJ0HX3DV4BZNnEtBY++wLgEGm4y3+eezA+yS99nob2yXM
	w0YRNjUkXrPaOIJLKP1+fHlEUC97nsxMroesvIN/eVtQE
X-Received: by 2002:a05:6a21:32a8:b0:42f:2215:ddb5 with SMTP id adf61e73a8af0-42f2215eca0mr1466411637.5.1797848276700;
        Mon, 21 Dec 2026 02:17:56 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.17.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:17:56 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 5/25] pgpool2: Upgrade 4.7.3 -> 4.7.4
Date: Mon, 21 Dec 2026 23:17:15 +1300
Message-ID: <20261221101736.2032361-5-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134736
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release:

- fix a heap overflow when a Unix-domain socket path is skipped as too long
- fix out-of-bounds heap reads in the Describe, Close and Execute
  extended-protocol handlers with short or unterminated bodies
- fix a possible use-after-free crash caused by parse_before_bind()
- PGPOOL SET and pgpool.conf reject invalid boolean values instead of
  silently turning the parameter on
- fix pgpool_regclass compilation with PostgreSQL 19

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit d9249449b9b27064e18f0af136e3a9e949e0eca1)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../pgpool2/{pgpool2_4.7.3.bb => pgpool2_4.7.4.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/pgpool2/{pgpool2_4.7.3.bb => pgpool2_4.7.4.bb} (95%)

diff --git a/meta-networking/recipes-support/pgpool2/pgpool2_4.7.3.bb b/meta-networking/recipes-support/pgpool2/pgpool2_4.7.4.bb
similarity index 95%
rename from meta-networking/recipes-support/pgpool2/pgpool2_4.7.3.bb
rename to meta-networking/recipes-support/pgpool2/pgpool2_4.7.4.bb
index 2648cc1f9f..0a381e0c93 100644
--- a/meta-networking/recipes-support/pgpool2/pgpool2_4.7.3.bb
+++ b/meta-networking/recipes-support/pgpool2/pgpool2_4.7.4.bb
@@ -16,7 +16,7 @@ SRC_URI = "https://www.pgpool.net/source/pgpool-II-${PV}.tar.gz \
 	   file://pgpool.sysconfig \
 	   file://pgpool.service \
            "
-SRC_URI[sha256sum] = "4bf9df3e13feb8e64bee486b4ea54c9076296c2d9406165b0b68d32086fce250"
+SRC_URI[sha256sum] = "72de1c034332c70de29a10c43100031798864c418f5a33160919cb65e2695d9e"
 
 S = "${UNPACKDIR}/pgpool-II-${PV}"
 
