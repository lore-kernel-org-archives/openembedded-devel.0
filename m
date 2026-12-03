Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11881.1796296717955978737
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:18:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dCDU8nu5;
 spf=pass (domain: gmail.com, ip: 209.85.214.172, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04ad2c46dso84091315ad.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296717; x=1796901517; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SKXbozK3n6JdYeuCwKIJChvZeu2rKt7W9lHc99vH0YA=;
        b=dCDU8nu5QX7Ca9wWzofF+b+63v/Im92sx/jemC6zURDpNGw4iCP931uNAZT431HB2A
         VS5qCVqROxQXuGh5JBhfIxiVNvDn0ngBmNbqtyaYb9BNs1sC15eaksslUmIDsyPlTmQ0
         70veazjxufreS5t2DbGHP63GG1kQD8/uJPbqbt5DUN+eqhD6q7dLNwSbJcXg9wqcHnGg
         b/Y730oMHwZODLv+Y7SG1puzT8PzQPCLca7yIgJsWRvXCZKsGhEPpFddNy6nwt9s7ac2
         M3AOvUsqtxfeFAQiOUv7HWdY/rgXjNyoTPO+ee249cnnp1geDEz3ZfCoCofTK6E9ZbBm
         9YOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296717; x=1796901517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKXbozK3n6JdYeuCwKIJChvZeu2rKt7W9lHc99vH0YA=;
        b=UJTzuWZGxnlJuWCpRmomS/t1kpf5TDCFdiZa6fymVFIdGlKnObtDhyrQ0HLdBpKgkk
         tUsLnpJae46adB/d+/hfOptaDXOX30htAIqcOJQQfxDxcWklzFwNytpFZBN90ChrBUiG
         KCOdonxWyNtYdSr8ZMhhobQ2v7wj82hSNzuu/RctiDyRxjoFq1zHy3LFT01OYQjWii8J
         qFr5jDKl42v27h0kBEc5xPqLsM+5CUxLZ/HzoTmWLj63sjpzL3MosToBrnJhMoTdI4q0
         uQRy4XU7649x8Sx2phwbX9qW+MW0LXR+wY0rgQdTSqqS8ft95AEXKS7F3vYXuR0KNgRa
         rvdA==
X-Gm-Message-State: APuU4Z+Qt+SA7AAHPq/PUK4eDeqACMNEZjy1sFp0d+z30C/H9gqUkZmL
	K1AWvfar1zh0tRQSOSMdv+F5/nCbSuXnnJ4UOyKJNyvpGSYtDmNYuuqHVjuFQZVe
X-Gm-Gg: AZFdTZd/xBP1EjvK/nTDFDvRFu+M+1tge7zDBmK0PPjFZBfUbYZTdm1kJfOB2I58o4L
	PSed5ujN9cwLe+M2+gfyBhwprNTshPZRhwzR4bIeczAZT9WWp5k3FrGfpPCUQd5rBjwCeogOgbC
	BqBke6ihblQo6neh2I9VRaWNVLu/DSHWxqmKxqINY8xDkWVKkZKaKhI4OIy5uDpKrkPqqQmc/4m
	wMxBLPU6nBcafqB4bZeXU2hzrDebZ9xhKf9FDXod8ZgLukapeYroqwP+KZYfa5ThzFNxIeLZ9y8
	PPC1DUx4CbtdDc0dm037aW5Fy2ap08g1Zl4bjbSTtI+R/ydi0UWNM/+iopWnHc6+Kl8Mq3KiMTS
	r8KJUSjWCFNtoMyKmyTTdnPbiggcyqW3y7N9hDk62GNRMKl/xL6g9h0GH39Z86XGQE5JMz2Dqeu
	yd+RyapkBC8ZN/JfAN1fEtxTfMQAlk7b9gSxhPqkIQ4nQlMI6HbrBz9DTcwWmHQwjXwgkJ83Jye
	7uuIytpT/gmdN/xrIRWOAyMzcSez3BBr+coMs4t6lZBbiDjuEDDGVff3HqEb2F5nYfqNUUS+7iy
	yQ+WjZcM0K1ikel7DPIUamzE5VOGSM1aePTIernP2oBxstBmjKphH1YTJmxB2fy6PZdQlVf0Qod
	vUAFMD77XPaN8ta1OBl7r8w==
X-Received: by 2002:a17:90b:2cce:b0:3b0:9a1b:b709 with SMTP id 98e67ed59e1d1-3b41c95f64dmr45404850a91.54.1796296717368;
        Thu, 03 Dec 2026 03:18:37 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:37 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Johannes Schneider <johannes.schneider@leica-geosystems.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 81/95] neatvnc: add nettle PACKAGECONFIG, disabled by default
Date: Fri,  4 Dec 2026 00:13:52 +1300
Message-ID: <20261203111406.4182597-81-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133971
Content-Type: text/plain; charset="utf-8"

From: Johannes Schneider <johannes.schneider@leica-geosystems.com>

The nettle crypto backend (RSA-AES security type) has no PACKAGECONFIG, so
meson auto-detects it from the sysroot: non-deterministic, nettle missing
from DEPENDS, and broken against nettle 4.0 (split sha.h, changed EAX
arity) which neatvnc 1.0.1 has not adopted.

Add the toggle with its nettle/hogweed/gmp deps and default it off, so the
build is deterministic and green on nettle 4.0; gnutls TLS is unaffected.
The real fix is a nettle-4.0 port of src/crypto/nettle in neatvnc upstream;
this only keeps the recipe building meanwhile.

Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit cd6cafd1040df1e974e0dd9033355ea764823b19)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.1.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.1.bb b/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.1.bb
index 5946994b53..ab462bcf08 100644
--- a/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.1.bb
+++ b/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.1.bb
@@ -13,6 +13,7 @@ DEPENDS = "libdrm pixman aml zlib"
 
 PACKAGECONFIG ??= ""
 PACKAGECONFIG[tls] = "-Dtls=enabled,-Dtls=disabled,gnutls"
+PACKAGECONFIG[nettle] = "-Dnettle=enabled,-Dnettle=disabled,nettle hogweed gmp"
 PACKAGECONFIG[jpeg] = "-Djpeg=enabled,-Djpeg=disabled,libjpeg-turbo"
 PACKAGECONFIG[examples] = "-Dexamples=true,-Dexamples=false,libpng"
 PACKAGECONFIG[benchmarks] = "-Dbenchmarks=true,-Dbenchmarks=false,libpng"
