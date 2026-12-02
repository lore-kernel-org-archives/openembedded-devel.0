Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30595.1796191578010801221
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lszO+QDH;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b546061d58so4795202c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191577; x=1796796377; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fIeffi2yx3YuJc3mB6oYwmC9+x5fMpA35i6sEtf6s1M=;
        b=lszO+QDHzeX/IBXiTK+8Xe/gBIUNrqM9lEl99YMSt3U/IdOniOYrxYPjtzzMAIhqR2
         pKuBQ/UZRHZO6HYj64s6Of6grLI1pSyIO3gdp10thlmluZKcNpyzOGH6kWGVyp3ktGac
         XEOimqQQGxDaFYlDv4RtYsIc+wbtY4mbK17QR0G9ePgLnrOny+dT+mGfOoHQcXkj6NbG
         hRDmGVz0Ncpby/7uKp67uzm3vQGks5dkK775dtmvO1xEM9PerQRkzb4p3JTAwPkixmIx
         k1i1i4PqLUJiNSGfQNIl/0urYIUyOoSQW/HhmvMKOxSblVxgG2056FB5sxV48P2oJTlx
         ZbBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191577; x=1796796377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fIeffi2yx3YuJc3mB6oYwmC9+x5fMpA35i6sEtf6s1M=;
        b=PGDWgnpiwBj5zAQX9c41UkUNhYKHPhIWh0uAKz5PmCojhB/I921+5YGspPm0+zWAr0
         HbbSdOQJ0xrJRcrf/tPuy0MbYK0RCA4SrgdJKvNrj04GzAP7tmA/FSZOX2JRXzXDfgWk
         KQuMPReuYh+uYFptpbWGkgpZHawtpwaUt9veKQk4EojfZMfxKC/7LE27usIyJ6rcH+/C
         dmlPJwO/UoLFjbNIVJYP7nuKGSohPa0mmaJrxHMy8p3oZTCRKDI6FPruEgdjc2Z7IgCF
         LWDGQlt9HIG/M6g173HyjtmYKXn3mZyHBiowKKGmTTgjz0A/SVdPztw4dFUChAV9ptzC
         J9Zg==
X-Gm-Message-State: APuU4Z+Ep/iy4i9fysnwgGL6J+InBTicv4nSY8H5S/mftEFNfPnEMpSW
	gW8Cye+5XHDSyd6xalyaHK+uIyIpoUxythmx+2Jj3YIW1aGQbw4ydEXkLQSkVR4w
X-Gm-Gg: AZFdTZdzjqnxiTw8gJipAcl9SjBUk+uxKRIWpFn/rC5RTp7oLhIbo0cYxNvq5vLZQo5
	R2HDZpSLoY0IXYUU3KnORK91jALk51tnDJomFRcgLlqL4F9Ofp1lNkVTsWuUuOfjhRh0zCt+/AS
	ZhGUJhF4+mPar6bf+Vjiuv1pQzsBVS3hC0q6lXuwu2nmONy1nOymaVO9nxjQzf+tH9Elvbnl9ME
	42ZpKk4VKSTwbna3nOaFw2393R7eQ4EeQuhO12FNfHuPZ4MF7fg/oQyrXrQHqlKRVQaIOsvUgL4
	HVbg7/kUl92CMAnVFP8f3McILw8MSMULzTsgnrudenX8NCSeMZ9NQi7I5r2nuX57LHQ6plQsY0j
	3F3+g34W6da+oFiMfzH65vwRu7JoGRhxXbP31HrOYjpfKtDPkUzr65e3R6IWOzUSOFPIwN+jYjd
	1kWmAmSdcQpA9WLMnkz7mypwfpY1tAfbGu4lCn8hdRkZzF/4Bn5U9O72cJK6y2UTyur+P0IAB31
	aeAaJCEeRAJmIO35Yd70UBeM4++xHdpnfJDqzgnZGjenvWoELLZXUdn5Bisc7hUElVC2JdAhuXY
	8+OawIN5fUVcXNujXMjNVFdLVHWyBGHU5ZjpF96HLDakFkZEIFlo87keb6JcOHILfGFyF5Awo7o
	b4nBlLcs7ZqSG1K2aD4PKojVMLyHCLeKn51mNG9pfRhqI18hIw+nhCtQSHhE97YEWZxRV6ZAfI9
	LSfZfDgGTyNAEQChFbY1QLzXm+2UabkTXG6OTIGDaWKt6+u0HMC/ad3/CH/RNTDnHNt9z72ZEyz
	AHuPwSWlIDdO4cEO7qLmvz+SeSiU/mP5Aob2EqyaETjUi3F0JDl9S1pyLVJSVaqDX4IUfyQlJJG
	WJlY
X-Received: by 2002:a05:701b:21cd:b0:1b5:e9d:c641 with SMTP id a92af1059eb24-1b5568bc08amr38216964c88.18.1796191577310;
        Tue, 01 Dec 2026 22:06:17 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90498541c88.8.2026.12.01.22.06.16
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 04/12] wvdial: Check the Debian pool for new versions
Date: Tue,  1 Dec 2026 22:06:04 -0800
Message-ID: <20261202060612.3378528-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
References: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133814
Content-Type: text/plain; charset="utf-8"

The Google Code archive has no HTML listing, so the recipe was declared
UPSTREAM_VERSION_UNKNOWN. Upstream is dead (1.61 is the last release);
check the Debian pool instead.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-connectivity/wvdial/wvdial_1.61.bb | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/meta-oe/recipes-connectivity/wvdial/wvdial_1.61.bb b/meta-oe/recipes-connectivity/wvdial/wvdial_1.61.bb
index 5d07ec8c3b..76d0dd8a6b 100644
--- a/meta-oe/recipes-connectivity/wvdial/wvdial_1.61.bb
+++ b/meta-oe/recipes-connectivity/wvdial/wvdial_1.61.bb
@@ -18,9 +18,10 @@ SRC_URI = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.
           "
 SRC_URI[sha256sum] = "99906d9560cbdbc97e1855e7b0a7169f1e11983be3ac539140423f09debced82"
 
-# code.google.com/archive page is generated by javascript from JSON and does not
-# allow devtool to find the latest version
-UPSTREAM_VERSION_UNKNOWN = "1"
+# The code.google.com archive has no HTML listing; upstream is dead, so check
+# the Debian pool instead
+UPSTREAM_CHECK_URI = "https://deb.debian.org/debian/pool/main/w/wvdial/"
+UPSTREAM_CHECK_REGEX = "wvdial_(?P<pver>\d+(\.\d+)+)\.orig\.tar"
 
 COMPATIBLE_HOST:libc-musl = "null"
 EXTRA_OEMAKE = ""
