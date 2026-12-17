Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17770.1797503763304179760
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZOdpoRkN;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3869f03af6aso553456eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503763; x=1798108563; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vWEKHoxOqUOFbgBMplBQsMMlUgBEobFgaVs5RwRE92I=;
        b=ZOdpoRkNtImCinGERsGgZaF/sEAlpGqPW4VgtQUWL+T4u8Hb4LVdVE8Dqur6A4jlpX
         fCJjY0o+Orxkjx84jE1+VQnPjBQVJItklc4ZJDk1Bpu8VWA2DzZ2B8rMTlW7HimWOlPj
         /WtAK+QKcrfCZDnm9VQiCfNvA18eVVQ6KQLPKlnNJaPh3AaIeF0J3h0uIu+57ZEbStq9
         0+0mC90SCqy0ueoUobN8N2PQsSs6kQ0JeXZ3WT3hbe3APEgQ/J6uYk/SgzFTsZj+AT1i
         KCkwSNjAr1MCgAXXH+fpJugqAl4kgOP8GFFNyUBWvKhd0I+xv+SKaf3qHlYQYjmX8Ohk
         Ck8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503763; x=1798108563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vWEKHoxOqUOFbgBMplBQsMMlUgBEobFgaVs5RwRE92I=;
        b=Ek/xWKMLdXurHt81xcahuhRM2DixVW1gx8Xvdk5hkboMD5M/jDoFl3jxIIiQfeCioD
         Wg3rnVXwAlQs3YHuO5ZK+AB8iFfli+9ulxS8h5ijW4d/bs3qu0/OAxENfLFj/24uQ3ws
         U7zjeQV+Gk2IHYQS5Qyx2kpsBstJKVuktmk93Y0ans48kHBaAbRkj7kJvQJSA/ZA+SIR
         10wXhVALN+OZVWhOQ4wxfwodB3d9wwOUIBokhirTHgsN1HAL9GrqmLk08aa3smEL5Oy1
         QmiVkrAF1SAVNdD/ys7iq/lGj1YWDplEXBoEcw45K1CLQptG0cY0ykm0508KmVtxvYso
         mJ5g==
X-Gm-Message-State: AB4q+uGJf49fvmaDupA+A+ujgeZ1DwgKWp9IvTckIjkNG80Y9Tu6jsj7
	dL7JsesuHcIPoQddRLEulaipuSRg3qjw6/psWbxpfSylyrHiqNz2gd5gu5qdKmaYOlc=
X-Gm-Gg: AZFdTZcEw9e9TWk4nDQ7+K4QLYsc5fdEWIpcqYU5u/j0HBx/KC3sNqKtmi6FFq+npzp
	ps9PCLSIlMJuY4YAF8kTXBals1zaFzma5Ggf0F7X1suspxM1ybVb7I9YQKm59ZD+qgFJpRy6SO7
	esyzPoH1FEfL/xScuPaYn3kd8yaMbWGoSSWp3pEUckRBcwml+eh9oABFwILAes8KpNhJSSBvgV8
	0eovV2WZIEymScD0OSQ+T9n1KvhUO27PiTwoKPre3h2mEkDiTwafIqRERNKFGDiIyb41wt95KLj
	EWPeTbP3y9n38UX1WuFUX6RwoAmvofOBdKyxzOqFLteiWfIQNJI28zU1b3LXVGy5Hz/LmIdwGxF
	zmO8ZAUxV04qKEQzWpr0cjpi1d/nMRTqLm2yubUgIjK8Qr7PM+UKVspHLThLEOT95aEEqqRx3R+
	ybY63USqZxJkubkZKJt57rnXdGnzmS6XnESpiN+jStHayRGbPP8M0LTrqT+f06nDy1A1ad43ONa
	QIya+bRRMWWbUKl2K9XhJVzKQGQ9QoYzfs86IN+3m0KutlMM1Rwozx5hV1cnGdEP5KVLfQ8gL8Z
	0c/GWkMN7HqmxRwiUNQQFvR51Ww1/Xt7b6sPgF4C8cSm8mr/uIon4jWkxDyWTpqZri2e9AJ8ejC
	Zw7lXLdzsM5rrhV+p2B4oiCEq8yHCJlnsAC+1PKet7rO9UXn82Ut1TDjiWWsDnrGL42p9wGd8aY
	a4z9MNdZvAECWX4tDdD4lPvWaZZz2xjU9PhgQ3au9rh8o0EjMhqKsn33dgOcpTPF7Gr0AtclVDF
	6wHBRL3f2x7PO58hGY5dabM1lH2S1t8nA/bRxO9uX5Pv1V0L30ypG1t/x3ykdXDZLFxEk601epP
	L6JFXXjjvgFmZ0hlQo/B6i62ag==
X-Received: by 2002:a05:7301:9f18:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38a71e7aaddmr2297935eec.0.1797503762476;
        Thu, 17 Dec 2026 02:36:02 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.36.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 17/21] inotify-tools: Upgrade 4.26.291 -> 4.26.298
Date: Thu, 17 Dec 2026 02:35:35 -0800
Message-ID: <20261217103539.603366-18-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134560
Content-Type: text/plain; charset="utf-8"

inotifywait gains --oneshot --exists and --type, hardens --exists
watches against EACCES, ELOOP and self-moves, reports directory events
that match include filters, and keeps the timeout while filtering or
batching events. fanotify can watch a mount and keeps file names in
delete and move events.

Cargo.lock is unchanged, so inotify-tools-crates.inc stays as is.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{inotify-tools_4.26.291.bb => inotify-tools_4.26.298.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.291.bb => inotify-tools_4.26.298.bb} (94%)

diff --git a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.291.bb b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.298.bb
similarity index 94%
rename from meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.291.bb
rename to meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.298.bb
index 75f26e8a97..260fb707eb 100644
--- a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.291.bb
+++ b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.298.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=ac6c26e52aea428ee7f56dc2c56424c6"
 SRC_URI = "https://github.com/${BPN}/${BPN}/releases/download/${PV}/${BP}.tar.gz \
            file://run-ptest \
            "
-SRC_URI[sha256sum] = "633c012d30a0f66770454ee15e6d5d24003a61206b4a698cc4b32e6715855667"
+SRC_URI[sha256sum] = "f3864ecb73ebb95cec034bd1257d2c268f75ba4b25c93a7e59147fbc17eb4fdc"
 
 UPSTREAM_CHECK_URI = "https://github.com/${BPN}/${BPN}/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)"
