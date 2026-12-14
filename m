Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88525.1797289577564229470
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:06:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=cOxVKusj;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.49, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a32576da88so71216f8f.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289576; x=1797894376; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Bw3pjX8BKrN9Yl2fuwwfYITd/34YbUWccrekjWa1GjY=;
        b=cOxVKusjG2N8/+guIV2f0AWO/kLInFEWDnNmtLbp5BH10x9hWluVBw55K43vA+tUEN
         QVO5x3wCdT1yhjpXhZiG1ed/cSbl0ZILCVcGPtE3XY3F2QOWT2BZA74QRyggmODUeFnc
         G/8Yt7az/rrT8q7FtORUaU7oEshP0tH0/4g3E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289576; x=1797894376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Bw3pjX8BKrN9Yl2fuwwfYITd/34YbUWccrekjWa1GjY=;
        b=aQYWaRfKQHGtDnaCn3aXOsNZUykKDE2JYzNA9jn2O+o1y4g38WbEnOVDtNA0NIjtS5
         XH7eHFcILD27vwuZ9OPnP4UeFHMxCy53SpiBF/LQ9StfckqstWhVoZ0ni4lC0B0HFRGt
         ZJZJxr1GT+kJuyduWLwdjKbJC1KHHK6L/Ngco8YXEtEi+xQgjWYcsgf9GwUUV+ms95FO
         o25p7yOIwi8/eoJNsKpeqN1KjEwCNAwaJnwtEaAW1ClFJ8RoGl6aulwbYHEQOr5i2qP3
         Sczc5cT+Gf57QtyTqQ8n/5R2+wGfD//ajxICJOUrNKTHAkBqZmcKtuzw9h/Ru3xy5/kL
         Z3HA==
X-Gm-Message-State: AB4q+uEP8atOVoxn28aQitO1qbz03BdYLADysU01KiuJ8/N5T2PomFzw
	FRtYTrdhswBujuiaLYKlGYNsN6eYJoeUh+hRxPOxMzKHvgIF0Bp610Fj3pUKSBGbgbJY/BNB/Pt
	WPFKZKUw=
X-Gm-Gg: AZFdTZeL5lozGu6RHUqBcFM5tO2EYN0IwyOGVFM+VVwDi/1tJZ9UYJ86h4Hnji1Swq2
	HX/zv1mN75YaBEdQ/m6dsf0hQLnufky2yp0BmthLodSKuVFIaRj7elV5RQwrOJQ4007qTkVBy5R
	OvIYbmYYaJgDBm39anWAXuN/+g7U3GLbJlG8/66xKSOQSI0R0dtUrh+xj4aM/OWZ6Ox9XK3YvaI
	DBKq/f36AqJu1/7viQmjKuWoYef+gQBZBqMk0K7hlYQrQmLgDjkPRXtWBv6xUiZk/qeMU6ILDx5
	BJMnQSVDSxH/Z3kpe4M5zxvkhnG8S2FOXRHw29oQAg84xucaGK/8n5ayYdJtchjK8p3+m+PKIOu
	svK4Tsk2lXa02P7VNqHFMrrqRPE9rgzxyoufFL994r/cL+rVfzHq9jhP+v9xcYn0gD6soTS+Urw
	taekRbrdUlVx7gu6InjKiW/UnU0S7MkwwZc0flXIXlYUwc2ZZv6RuNq0IFMX3rUVtO2JGXjJjDX
	QG9i/qtimH08BDLbqyw2AU3iQHuIcMI3Rn1qeA3N3rmdmkLXYSXpyu9AiR8l9dTOAHsezSB5uW7
	R5I4i40FAuzvzAud6VUmk2l11ZTQndtBal/vaBxkv8GfGiSTleV8/NdgEQ==
X-Received: by 2002:a5d:5886:0:b0:4a7:790c:4a56 with SMTP id ffacd0b85a97d-4e55b35907amr13454065f8f.33.1797289576029;
        Mon, 14 Dec 2026 15:06:16 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.06.13
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:06:14 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 19/21] meta-python: Use booleans for boolean variables
Date: Mon, 14 Dec 2026 23:05:38 +0000
Message-ID: <20261214230540.44986-19-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:06:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134453
Content-Type: text/plain; charset="utf-8"

OE-Core now reads CCACHE_DISABLE with d.getBool(), which fails for "1",
so set it to True.

Also set PTEST_EXPECT_FAILURE with an unquoted boolean to match how
OE-Core now handles it. The old forms still work.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-python/recipes-core/images/meta-python-image-ptest.bb   | 2 +-
 meta-python/recipes-devtools/python/python3-grpcio_1.85.4.bb | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-python/recipes-core/images/meta-python-image-ptest.bb b/meta-python/recipes-core/images/meta-python-image-ptest.bb
index 08e5009540..37d06bdc42 100644
--- a/meta-python/recipes-core/images/meta-python-image-ptest.bb
+++ b/meta-python/recipes-core/images/meta-python-image-ptest.bb
@@ -39,7 +39,7 @@ QB_MEM:virtclass-mcextend-python3-pydantic-core = "-m 2048"
 TEST_SUITES = "ping ssh parselogs ptest"
 
 # Sadly at the moment the full set of ptests is not robust enough and sporadically fails in random places
-PTEST_EXPECT_FAILURE = "1"
+PTEST_EXPECT_FAILURE = True
 
 python () {
     if not d.getVar("MCNAME"):
diff --git a/meta-python/recipes-devtools/python/python3-grpcio_1.85.4.bb b/meta-python/recipes-devtools/python/python3-grpcio_1.85.4.bb
index 5e9f637fd4..a9978e4bc6 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio_1.85.4.bb
+++ b/meta-python/recipes-devtools/python/python3-grpcio_1.85.4.bb
@@ -50,7 +50,7 @@ CLEANBROKEN = "1"
 
 BBCLASSEXTEND = "native nativesdk"
 
-CCACHE_DISABLE = "1"
+CCACHE_DISABLE = True
 
 CVE_PRODUCT += "grpc:grpc"
 CVE_STATUS[CVE-2026-33186] = "cpe-incorrect: the vulnerabilty affects only the go implementation"
