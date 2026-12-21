Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51526.1797864970566144620
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=l9XOK0fv;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38abd922fc3so1691212eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864970; x=1798469770; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=apDAMNfQKXiA+TBQVkFiXuQulnCypWvKKW/jUGCOA9c=;
        b=l9XOK0fvKoL7As3czjcl9Q+9zx+sse8wi0BEN4E4irG/SabQbAW/DhIHIE/OEa7MmG
         kspEouDXStUSR7Zx3Y5eLZL5HNxS5H6poaUNCLkq80cjMenlEgbJHtt1XIkNAqc/hfuC
         bFNWaGeGF3NQdm7JRTdQfbie2q6MVY5RZqkfau2naYvCePGg45Qx3StgwzTaEK7Jf0oF
         MeCrFvYL5aUKLnx8yfpg9TgitmV2fjFGMQhEfJsOIEY6PG2L831/FzkP/3Fa3NPLPpaz
         pM/MVkaw31vXlazWSp4KdyOerO7MNUuCQUIMT/xdg0ZmqDMZrkK/Qn0cIZBpHiu3nEZ+
         XVFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864970; x=1798469770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=apDAMNfQKXiA+TBQVkFiXuQulnCypWvKKW/jUGCOA9c=;
        b=bK6bKyfeLQ7tYj5ZL3hLpz4Kn+n5l8oFpF2AbC8Sf1UX+0HZZy8FyG9Zjx6ld4sL+6
         uGsaSlCYWbtalnGV14rhD4UzD0FOPghj0bkZv4v4tza1w7y53xgTX3FAq4St/htgfUDZ
         JFxS3b65IuSSoplPA9Y4m8tYkmAT9u7iZWKFtn8xMn30DcExomDiHcOIPzTqPQPgArKL
         VzJuxat1hmmcojmSZ+59JzTHsyVgnCamk6rOtP1tNC+i09srtYq/x2btkQL6whQyeJER
         srApFLf2EwCrD5E/hj2gR6nI2WlK+Xs5Kn8CCIDKkc/NXtstBAqd7Nfd15fK/3y/ZU4B
         uzmw==
X-Gm-Message-State: AB4q+uGxsf9C3JWzZUOHg9vVj1ltMQqXkeXVX4RWP+GhiZt4M4oEMHGc
	J1TacOiHcwaBXtBN2Y2j21WGUncldkG/Lz9RDTuA9gubU8MQZZpzLrFl/t1fpMGlE8h57ubH
X-Gm-Gg: AZFdTZcE7La336xGCDVhFnMEqD6pKPQh8zcnWhV6EY/m2zDZg6u5kBcsQBYAJ33DAOa
	PBf7X9IVqe964PXTHBYY1650ylwRVDVeTl5zlfqYzTh8F8ynKjIOWePJAnn5CV5JHfT0auLrxul
	PfiO9r3bce3FaaNfy+kfia+5lcBdZwJ8vRjcMUXmuxZqgC7+Xo70JIns33wFpvb4wcfOUMxbkb8
	7VUGXzNHfJdSIQvxmzbVH40osGA5K7hvP4goDKKJRRAigXO80LIQ6ov2e1Zlhc/7CFSxhp/M6zG
	oE9iNntg9GVoRwhJLxCKu6fUVnvb4+pQg5oIOTPwr5zLluBMZqrFTpSUjLN04zM9cKwtq2a6AN7
	Zd7pUtSypAmd1bXv7WBmYwjSOwEtt/vs4SEtmHyGIs7QvJZv/bv0kzPkHrJhUpiQrrcNZiy+6nO
	xSQ4s3wOrnIt0kplguLXW/Tluj1spAtoY50b0gu58f2JrE6u1vxk6/XlFBRdFPiDMSN3+Q7ygw/
	1d95pLWVhXAfo81tQjs0/ggq4rKginsnOZJRMhI+m0UBwxMQ+HfJyIMER9o7ury1eUkfb+l0RHn
	OCzuZVzpGdlBnfseU0qWkEYMAsRmooTTFc9x25loaLVjrFxNeBm5Gm2lvTbP8NvDLGwTBjVSHcF
	VWd6y3JeqxVtfvdpurMjBhBAFVGXQVoiEB35YvKv1hBkH/K8JCm7Rn21xclAwbm5B9PuxVn8alj
	SmrgrA4VDrPnk2XmXXzXf5jrXEFobCIfmYE6UJNRyAHWCrILbao9RGqgOWtFnVSY2pyNTbRZmTm
	3gObCzA2FaejIiqMEKrB5xut/a3RJK2mcsGExW1IVER0vDRso6NPrcbcIAiMK7qZeSeG6VKB2d3
	KK/f3gsojJk4FRbm+RF8tH1gJQ==
X-Received: by 2002:a05:7300:1907:b0:387:435c:c223 with SMTP id 5a478bee46e88-38a9a3900d2mr11448619eec.32.1797864969684;
        Mon, 21 Dec 2026 06:56:09 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm24349362eec.0.2026.12.21.06.56.08
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:56:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 1/2] nghttp3: Upgrade 1.19.0 -> 1.20.0
Date: Mon, 21 Dec 2026 06:56:06 -0800
Message-ID: <20261221145607.4042757-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145607.4042757-1-khem.raj@oss.qualcomm.com>
References: <20261221145607.4042757-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134776
Content-Type: text/plain; charset="utf-8"

Hardening release, mostly against misbehaving peers:
- Enforce max_field_section_size, limit unacked QPACK encoder/decoder
  stream lengths, the priority field length, the number of streams
  (also those created by PRIORITY_UPDATE) and charge the glitch counter
  for more protocol abuse cases
- Fix QPACK table index overflow on 32-bit systems, QPACK encoder
  field section prefix and dynamic table eviction, memory leaks with the
  direct QPACK API, pointer arithmetic in nghttp3_buf
- Validate :protocol, content-length handling for CONNECT, reject empty
  headers in requests and responses
- New API nghttp3_qpack_encoder_set_max_concurrent_streams()

The munit and sfparse submodule commits are unchanged. Add
UPSTREAM_CHECK_GITTAGREGEX for the vX.Y.Z tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../nghttp3/{nghttp3_1.19.0.bb => nghttp3_1.20.0.bb}           | 3 ++-
 .../ngtcp2/{ngtcp2_1.26.0.bb => ngtcp2_1.27.0.bb}              | 0
 2 files changed, 2 insertions(+), 1 deletion(-)
 rename meta-networking/recipes-protocols/nghttp3/{nghttp3_1.19.0.bb => nghttp3_1.20.0.bb} (89%)
 rename meta-networking/recipes-protocols/ngtcp2/{ngtcp2_1.26.0.bb => ngtcp2_1.27.0.bb} (100%)

diff --git a/meta-networking/recipes-protocols/nghttp3/nghttp3_1.19.0.bb b/meta-networking/recipes-protocols/nghttp3/nghttp3_1.20.0.bb
similarity index 89%
rename from meta-networking/recipes-protocols/nghttp3/nghttp3_1.19.0.bb
rename to meta-networking/recipes-protocols/nghttp3/nghttp3_1.20.0.bb
index e39a05a755..99e5ed7123 100644
--- a/meta-networking/recipes-protocols/nghttp3/nghttp3_1.19.0.bb
+++ b/meta-networking/recipes-protocols/nghttp3/nghttp3_1.20.0.bb
@@ -9,11 +9,12 @@ SRC_URI = "git://github.com/ngtcp2/nghttp3;protocol=https;branch=main;tag=v${PV}
            git://github.com/ngtcp2/sfparse;protocol=https;branch=main;name=sfparse;subdir=${S}/lib/sfparse \
 "
 
-SRCREV_nghttp3 = "dc83309ca5fd2beb91cc5c030a2d30525e9f2a00"
+SRCREV_nghttp3 = "e06a4e9d4e40880e396484c29db30413ac0ffaba"
 SRCREV_munit = "11e8e3466b2d6a8bdfd4b05a3d1ee7805c5d3442"
 SRCREV_sfparse = "4b313cfd2e1b389ae632b36dcd50402307289af2"
 
 SRCREV_FORMAT = "nghttp3"
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)$"
 
 inherit cmake
 
diff --git a/meta-networking/recipes-protocols/ngtcp2/ngtcp2_1.26.0.bb b/meta-networking/recipes-protocols/ngtcp2/ngtcp2_1.27.0.bb
similarity index 100%
rename from meta-networking/recipes-protocols/ngtcp2/ngtcp2_1.26.0.bb
rename to meta-networking/recipes-protocols/ngtcp2/ngtcp2_1.27.0.bb
