Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9386.1796284327062371502
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=X2+xWUBu;
 spf=pass (domain: gmail.com, ip: 209.85.216.41, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso3521363a91.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284326; x=1796889126; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F5Rhdsx9gLjmRpiOK46CowhFP0dWlj0KzjkUHQfAYH0=;
        b=X2+xWUBuaqtF4zsx3kqDF/JjBw3FGAZvTR8vqp2ldXE1qJfhKwjLXz3qehYJa4ScpR
         08CwHsZC+W7fGJlyDZ+tA5Z5vWRoZRvmMIeRXYOrJt+iwZgEx/qb5F5yH8OnATlE+8uk
         kig+mAvX36PXtXI26VqHg2isjivfdZcycDHV5cDu0NC7G+QfjeKBfammTG3WJSg31QKU
         YPisyT43b2XzuxyfESxJIh2lcrTfEqPuE2pqlXRcgWF2hiXk5bB7+bYAQCjftIZ968hY
         J0p4603qScuwJGKTV4+/pXuM04Px40tvwhKqN5IPTKLSpOMeKwidhBS/CnO7Ywvd9s0y
         Kerg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284326; x=1796889126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F5Rhdsx9gLjmRpiOK46CowhFP0dWlj0KzjkUHQfAYH0=;
        b=kyrkQ+4avJy+yTpeB5nBJOUrZqDL9z8NRS+f/wCJCpYYKvOOMb1ZQU49POwhGMRe6H
         t4nkB8vtQZ2IpEMs4NrqfFdQj0HFts3j+H9jHNWlTYzRmB2lIc8wNfAecq+SKZuvAd39
         GcYCi7asBd+cH3u+JUtde5bP5SDurzIjpyYZMiV6eLH5h6uh2VOCHydbNgWrpjpNBEv5
         RRrznkbqsIWt9kaViPNmWss6YgdYCZfPL+bPI4FdE7LpKf8wrNuNqvJO4IBebdMul0ed
         13WWv9uydGFSC9LDIoEbES4+LMdlEN36f6XHiVP35O3N1gWECegUMA9UnM4SKqsrlqee
         f1xw==
X-Gm-Message-State: APuU4Z+uQ8uACKjwoz9F1GOx77frbChodiKECdXl1lylBH3xTykxxdt4
	2y0EtOHFjRTofoIlNRZNOMucwN2HqkXFaBJxs/7nY3p+f34JkHyqhpdFG8yPPRHA
X-Gm-Gg: AZFdTZf+c3EWLIVuoqxHziOayWilYMSqdTqO5j89WG/ltwGQMopiaK1cOQXwU9WP4V2
	2iW2CL/9AQAknbPQwBoZA1nMQXdTEbwaSSHTmNCcuSUmpfUCqEECb2Z0OTObI06pJ6HokDsvZ4r
	DYhUj8+yVqASxPjd+fT9xKKMcj1NUXZEGc0+7Vqotb8gE3lB24G8Xk1zs4p8mfwlH8quPegfGaZ
	PqdfVg18Td15ddH0hvDpG/SZ7uz2DSt7yHK+e1XKt+RrB6kwx11fEA+85BiWvFS7/iZOyB2rKWp
	IOkGsIzbDiRjtBfF8eCihcpX4KQyxGutBU7BDzrbFwpWcvd+/yGbOk1CA/3xsJemgYT0d7EyOdV
	LGVsxXNuivZ5IOJTVvY8lcvwXl0nuh1TxdOxfI4cQYE/iWvOwOApVdXB3MC/2lWJVNLKJVTKH53
	hFyBs0gGvrthsgxCIzQkjYas+6V6xOMvMr47HnhQ60B5cbW7TmFNYw+LN6EExV2qUOE2ohR1+ck
	c8YGY0Kxa36igbyiF8XDWGP337pJEXW8EKJhDgGpxBsCkr5Her2CP+j9HVB2mZ2/UbvM+TRHe1k
	PjBm8maCMeq4U8TNPgkereID4k/jLYLMuSFxd7h7MfQy49lT/ZUbgNQSfZ+vwj2pcYrWKZmuqbU
	5CH5k0owpLtFB27FhGZdERsTXdB8ILJCk6AE07ohBetpK2Cnyd1ZKztNLDDPMmAEoutsBm87B6i
	8JgSerKDklCh1jXerTP+97PxG9ggOnTkCsTuPOx4yJm8PcxXYAWjnYmShLDhty7votmeaHFNwNS
	XQAzP1OuS7dBo8Z+S9tTMVFcOuBeIlWZ9+E+JHNUbJLFu00iEN1/hoP2Pu38CPzHHlX9KEPRivA
	Hok0
X-Received: by 2002:a17:90b:17cd:b0:3b3:ab8c:c7e5 with SMTP id 98e67ed59e1d1-3b41c95f65fmr41807831a91.56.1796284326397;
        Wed, 02 Dec 2026 23:52:06 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm30558208a91.0.2026.12.02.23.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 02/13] cmocka: Upgrade 2.0.2 -> 2.0.3
Date: Wed,  2 Dec 2026 23:51:50 -0800
Message-ID: <20261203075202.3404502-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
References: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133866
Content-Type: text/plain; charset="utf-8"

Changed:
- The count argument of functions that accept EXPECT_* values is now
  signed.
- CMAKE_COMPILER_IS_GNUCC replaced with CMAKE_C_COMPILER_ID;
  -Wsign-conversion added to the PICKY_DEVELOPER build mode.

Fixed:
- assert_string_equal()/assert_string_not_equal() no longer crash when
  passed NULL; they report a test failure instead.
- Access attribute with GCC 10.
- -Werror build failures: clang 17+ warning about the GNU
  ##__VA_ARGS__ extension, clang _Generic C11 extension warning from
  glibc's strstr()/strchr() macros in C99 builds, and GCC -Wclobbered
  in cmocka_run_one_test_or_fixture().
- -Wsign-conversion warnings in the library, including __LINE__
  handling on 32-bit x86.

The recipe set UPSTREAM_CHECK_TAGREGEX, which bitbake does not use;
rename it to UPSTREAM_CHECK_GITTAGREGEX.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-test/cmocka/{cmocka_2.0.2.bb => cmocka_2.0.3.bb}  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-test/cmocka/{cmocka_2.0.2.bb => cmocka_2.0.3.bb} (93%)

diff --git a/meta-oe/recipes-test/cmocka/cmocka_2.0.2.bb b/meta-oe/recipes-test/cmocka/cmocka_2.0.3.bb
similarity index 93%
rename from meta-oe/recipes-test/cmocka/cmocka_2.0.2.bb
rename to meta-oe/recipes-test/cmocka/cmocka_2.0.3.bb
index 26f872a701..cbd8156c98 100644
--- a/meta-oe/recipes-test/cmocka/cmocka_2.0.2.bb
+++ b/meta-oe/recipes-test/cmocka/cmocka_2.0.3.bb
@@ -6,12 +6,12 @@ HOMEPAGE = "https://cmocka.org/"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
-SRCREV = "fefa2b8a023121f7235e18ed17249e4012dd144f"
+SRCREV = "5bfa0fe0fcd62fffc6c14b177ef624f1c95561b4"
 SRC_URI = "git://gitlab.com/cmocka/cmocka.git;protocol=https;branch=stable-2.0;tag=cmocka-${PV} \
            file://run-ptest \
           "
 
-UPSTREAM_CHECK_TAGREGEX = "${BPN}-(?P<pver>\d+(\.\d+)+)"
+UPSTREAM_CHECK_GITTAGREGEX = "${BPN}-(?P<pver>\d+(\.\d+)+)"
 
 inherit cmake ptest
 
