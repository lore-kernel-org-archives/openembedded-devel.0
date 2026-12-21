Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.53138.1797869137468898474
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:05:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=gOYE0PCl;
 spf=pass (domain: konsulko.com, ip: 209.85.128.53, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so31519675e9.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797869136; x=1798473936; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j3kDID7us3UB9tlH8EtasTbDq+ZAjVGOQtjsmvimVxA=;
        b=gOYE0PClkAfJRatVIoF/KCvSy+CQkVYCI/rjWXz9hQihhcLum05vISOo+v5aXr2Lb2
         vhhi8MOqTw2a4/b0V2Ge4Ghu/je7OyfrMoSAUHjfGxCz71FfSVKhRpbk5C9/NEdj0R48
         LQF72VohQMlFVQVsq9JNgBR9EZPO+ehb+k7Io=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869136; x=1798473936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j3kDID7us3UB9tlH8EtasTbDq+ZAjVGOQtjsmvimVxA=;
        b=haRfY6AZWpdoS8Ygg97vHkKqsLjnaxyi106M6SSEMvQK7bt2K1j162d5q+YR6LfLet
         9Ys2dlc/qLLZd8XeIuPuwh4YoTv8Q1cMRNaxlI6uo9M/dElZEg8dzsyZ4o4WGTqlLabR
         f4ZJa+rKZBnlKAX36LzQQoVVB2rpaslaJ6kRRm1b3cbZsyZDS1zM6Vhd4OudV+s9P/PU
         5ouHuwVxuiVxmqdUnkTAGkg0O5a0ucRILVzRqYouPGijAGJthd5CbCNCWqqrTcaOXbf/
         uTewjbgw2U2Nutdp7uiZyHqWU1I/4Lpt+faL6btetefXwqbEBTk3QGvsHOShYRep8FP5
         llkQ==
X-Gm-Message-State: AB4q+uGmCUJSeeDVAlioAlUXSckv93KbyVTM2xiukjMh6huYqByXKcbH
	n6ZG/4DJg5knfFo+4umjGNXpvSwANYfll2TX+VkzOIP36Rkk8RSG4TwZN91vcATV6eKNntZROcp
	f4mZWJCU=
X-Gm-Gg: AZFdTZf/ic+kZSsoOQs6eQTRxe7ZkwOies5xzweDsELnu+HiKmW2jHOQF4iAtdG4BAJ
	m/Q4JLXBvnXknjGfErxozttdJemzvQ+Bw0E3of8W4T0ScRqPy41twTr5nne/PHyDWQ21z3633u9
	xpAfA8WEfUs455HfMLGXKPmrDz1n5/aMu9k0OiCF5RvI2t9SK8tsreGS/CrRkKAEQS4ufNKiBLK
	M61nosPQbRd0KO0NhIXkXQKSqApzIfQ0bPZLsLjx5rFPGin1tbsGby5wFubVKvZ13HCAGGyxtnI
	CHk2WDGQpBKeO+zTYs52Ge2BJedftLxfUpUAW1yDpxPjGYR+wLaGn6wZcibJ0wcyujCEbRXac9F
	6lQP6hNTJRaaBeLoZPsJEoz0FoX+9yUOMCCPWox7e2PJcE9ijVjC9vfHjaD/nSxXg8pg5rLFB81
	YLUs15gUQoIcD1/NkD76zNZ6l9Kg2hRxDi2uVJnUQz+7VVAJsxNpFPqYwjs7wvuoIeflOX0WC+w
	6Ne/wq7rZjQ05prOhY23wFpiQ1cAaZSE3YM7+3pTMW+BXH5LdsLMkmPxdPXsN125AGhs1Snrw/U
	nMHr4eFWpyFoQRt2cYyZ1twZ76uBePlE21jaEs0MAQOkNttdbPqveOiLrUkky72kFCgnpTo+MSv
	DQPUJm2hE5idklciVzn4iUUhxPj3ZZ3Yy9pQf9SOcMr/2n8ZmR6N/vWggAgusAjReFhVB+F+HhS
	bO2ICQW/ePJi/hgjiUghWs
X-Received: by 2002:a05:600c:8597:b0:4bc:3a74:5cda with SMTP id 5b1f17b1804b1-4bdb253364dmr98968545e9.10.1797869135835;
        Mon, 21 Dec 2026 08:05:35 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm206619275e9.3.2026.12.21.08.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:05:35 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 3/6] libtatsu: Upgrade 1.1.1 -> 1.2.0
Date: Mon, 21 Dec 2026 18:05:28 +0200
Message-ID: <20261221160531.164329-3-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221160531.164329-1-leon.anavi@konsulko.com>
References: <20261221160531.164329-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 16:05:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134786
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.2.0:

Changes:

- Add tss_set_ssl_verify() to the API to control TLS certificate
  and host verification
- Enable TLS verification by default; the plain http URLs are no
  longer used unless verification is disabled with
  tss_set_ssl_verify(0). A custom URL passed to tss_request_send()
  is always used as given.
- Embed the Apple Root CA and use it to verify the default TSS URLs
  and custom https://*.apple.com URLs, since many CA stores (e.g.
  on Linux) lack it (with libcurl older than 7.77 it is passed as a
  temporary file)
- Preserve optional Rose live nonce in TSS requests

Fixes:

- Check the results of curl_easy_perform() and plist_from_xml() in
  tss_request_send()
- Fix memory leak in tss_request_send() when allocating the
  response fails

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../libimobiledevice/{libtatsu_1.1.1.bb => libtatsu_1.2.0.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/libimobiledevice/{libtatsu_1.1.1.bb => libtatsu_1.2.0.bb} (84%)

diff --git a/meta-oe/recipes-connectivity/libimobiledevice/libtatsu_1.1.1.bb b/meta-oe/recipes-connectivity/libimobiledevice/libtatsu_1.2.0.bb
similarity index 84%
rename from meta-oe/recipes-connectivity/libimobiledevice/libtatsu_1.1.1.bb
rename to meta-oe/recipes-connectivity/libimobiledevice/libtatsu_1.2.0.bb
index 5eff8c8693..3661dfe16a 100644
--- a/meta-oe/recipes-connectivity/libimobiledevice/libtatsu_1.1.1.bb
+++ b/meta-oe/recipes-connectivity/libimobiledevice/libtatsu_1.2.0.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=6ab17b41640564434dda85c06b7124f7"
 SRC_URI = "https://github.com/libimobiledevice/libtatsu/releases/download/${PV}/libtatsu-${PV}.tar.bz2"
 UPSTREAM_CHECK_URI = "https://github.com/libimobiledevice/libtatsu/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)"
-SRC_URI[sha256sum] = "18f471f131c1d55ccc02fa09565d870030c6ce92f737b89fe1b3849941ebb303"
+SRC_URI[sha256sum] = "db7aa8129d942ab176391eb8e175f7bf514fedf738adf7a757e85025bbf28796"
 
 DEPENDS = "curl libplist"
 
-- 
2.47.3

