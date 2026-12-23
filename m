Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3861.1797998883237140616
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=EF40C7GD;
 spf=pass (domain: gmail.com, ip: 209.85.214.174, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f554371927so10793685ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998883; x=1798603683; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gN+1dqK4TmNDszJoIo6yLMUaTL69sAlZ9sRspqC+Jho=;
        b=EF40C7GDN9K0DwQvaEy6bzH51cVnbbowTWf0hFV2PLbvMEyE9T0esbw3/297nt5Gw9
         8nvK33aKN7Vk4E/1EY8aai4CD3FRra8UFKtC4hcAwOfSlsO6E851vo1toljQP/IFqhuL
         A2nF6Gu/nuJSSPYb9j/1sdI/H/aei5jma9y6ba02XbSzlTOEodxeydnROGfedO4oNn5r
         g0MbFww39JlEgCatfCWNWEUEt4cCZ9wHA4JH/qvGUsDqtpBJ2mlovg1ORc4iXF/sOT+Z
         73SGCBFIeMFKZFyOno+gfTrVquL53Phtk+uzaVSAkZt60RML4xleo4L3RRHaFv2cRKHd
         +Brg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998883; x=1798603683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gN+1dqK4TmNDszJoIo6yLMUaTL69sAlZ9sRspqC+Jho=;
        b=0KPDnjdJwPEvDnBsKA77NUjhpdIzEHg/3zudtsUWA9vg6pIP/MZanPETBHEap6D1gS
         jS7g/Q1fclrCLVZHS9PNd114T/5kImj+2c/ngccOr0OAjpMgtHyY2nuoQnltwmkXbHPa
         +JdSLdmgbH4Um9/yqWx+bpbcw2Gv3Qg5fLTbMF2v+jV3q1ykDoWber4vg0qYdm5Gca+m
         Z2ZU5j9M4mHwKMp+1jMPP1eRR7GALHkwoKoot+oLBivpXWJfL8buJZTYGlSC8dN4uIWE
         gN5EBE7dZsyLM7/HsqY2wXRxLi1wE+1M1Jss7akjY2NqIFoeNQVyL9qP/hkwT4ICwQpQ
         1+Ww==
X-Gm-Message-State: AB4q+uEa4ovj850m6ZSiaq1purtxpjuOJS7F6fKlOHOBMndMK/z57w8j
	22J6zV/JO5Jed2rNgQBTrWn62LIQYsVySpVsOCOOMmZbFncw1nznG6JUfH/ymw==
X-Gm-Gg: AZFdTZcVVtlKTODC9ouNhl8RBf9o38bXvtyzLV7Af7sP4EXzyJ3GFuJ7C3gp8wpQJtV
	lT48wSJ9e5jL7KekGrDxwbYdULakAZPXJ/XmsogJ5HjIOnvFuK7Iv1iAUhOajbZXgzLqRJFqSDF
	s3xgYdyqL58JFV1opIg5u0mx7nziUtIC6xeVMtHMYSnU66871xYKquNIkfrgAlnPJoUf23uEJOX
	s1FHpG519laeYmGTUqpwKv+pDTbebWxP7z6S68WxDLKnIvPjhEELvx0iBy3Rg6d4fCaHmbk5t4M
	9YSVTHFvlTViMRrqfb3TOF6vXkivE9qDui2JaVEaoTSyHgbBXN9C8TW25GSRoNSFzI7WDXuR+Mh
	XSjt51FOjpQCeOjwrgPwLyvz1j5gbekl9wZZyQOrz4TUc5xWruljlGSC4Y2s/FN8C6yTonImWgG
	F3NhWMAoQBePNi8VFXwKw/ZQd3sEiEZ7pmOzQdx+DYkdAZ7coOmv/tAhqNIkXwNrxxpjPspaN8/
	K7EsIaNSO1kpQLCIviBXi+5qJQaO8k6+UR8+8SaAeBex5R2Be9txd/36D1Bkrfhq6mW+rqn4xaH
	CfD5fjKC7VFKjMYnjHK5ChyfTeqGI9TCItQWo3QoT0TNf78xra9nJVwVZARE3nD+A1RH/t0RP9f
	ZQ2serqoXOISyEoll30IQUCDb9C7Ylrmz178xGMxCW25Jrg==
X-Received: by 2002:a17:903:2352:b0:2e7:67ad:8e9d with SMTP id d9443c01a7336-2f77225aedemr30229515ad.30.1797998882572;
        Tue, 22 Dec 2026 20:08:02 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:02 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 8/39] iperf3: Upgrade 3.22.1 -> 3.22.2
Date: Wed, 23 Dec 2026 17:07:02 +1300
Message-ID: <20261223040733.814184-8-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134901
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security release: fixes an integer overflow / out-of-bounds write in the
iperf3 server (CVE-2026-148288).

Add UPSTREAM_CHECK_GITTAGREGEX so only release tags (no iperf-3.0a1,
beta or branch-like tags) are considered.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 3538e904df6b53a48e85ad28c9509a0646ea767c)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../iperf3/{iperf3_3.22.1.bb => iperf3_3.22.2.bb}             | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-benchmark/iperf3/{iperf3_3.22.1.bb => iperf3_3.22.2.bb} (91%)

diff --git a/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.1.bb b/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.2.bb
similarity index 91%
rename from meta-oe/recipes-benchmark/iperf3/iperf3_3.22.1.bb
rename to meta-oe/recipes-benchmark/iperf3/iperf3_3.22.2.bb
index 84a1bbcc09..e19f4d356c 100644
--- a/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.1.bb
+++ b/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.2.bb
@@ -17,7 +17,9 @@ SRC_URI = "git://github.com/esnet/iperf.git;branch=3.22.x;protocol=https;tag=${P
            file://0001-configure.ac-check-for-CPP-prog.patch \
           "
 
-SRCREV = "acc0ed500fb2c421999948a72bb6a9e05af528d8"
+SRCREV = "ab79e91524349878e0aae209be436606a4676aa4"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 RDEPENDS:${PN} = "libgcc"
 
