Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1964.1796453674805030461
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YzS1hIgS;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385d8a00598so2354987eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453674; x=1797058474; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGtnWkSeYYsLtqMO1eH+T/TYLrVdbUfpuHKXyPcf/sc=;
        b=YzS1hIgSfDjXBXY2WQhGgex07hSg7RL7MZNdtnwhwU9Hil0jljVbuswQNojj4lCxB8
         VowB4F0xT7PR4va+b9ZzJXvW1BiegnzuKwG7sxwRzlzDC5DqAcX88u5vLJcyVLvQnivr
         2QTrqnhlzaEuPtOwhoQrWok9VVPHIqCv268wIT0fdpw8G5Go9LD2wVW3gFEJ7ob+y1Q+
         hy8GTzr3Nu1l+GlHRpjpi1seEARLqvcWUwzCpbP0/BlBnB32XQD76/iLYpRJXTKqyxx9
         BZZljjKpZrIs12zqI5t9cUF5M/i6QAgJam70LKK/qFdPxhYIsayR8QBCBpk4aCn7gE4K
         YHRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453674; x=1797058474;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGtnWkSeYYsLtqMO1eH+T/TYLrVdbUfpuHKXyPcf/sc=;
        b=i57uqIlz/xZ643jS3ZOvO03ZcPWeT1zOnO8mLWIrVxGIMiwOPLo+y216PM8yoUVdjF
         2ObvXwcZNcz3qBdT1pZ8Lu6b5hZgaiKWnugJ+w5iG7ZGIR2KyNuJ8Xm4V0CF+bk1KsQ4
         XRikNksjhXvGX/m4WP4/qnw5Ykqk1ROxCKhvG3OlbXMEVbr0PoXekzKoB5gh0I6p0jgs
         UXl+uD/wINEY4gTbdPPK+6Vk2g1HqjM9AomV/8gJVQJ3GlrH/FmOE1/eI+LmsGNvYm1H
         mxnBMtEIs6jx89X9933XdzHxhBa59EEtjCyndUVFpmeTXY6Q2f++RV5Dt06OfrLPMAnD
         HYeg==
X-Gm-Message-State: AB4q+uH/rNxV5BBY/fVX1npGHrtcphKQJlev5EHWyJpcODFOHvhr/IFe
	SkSbn2CZIjKMhXoLUhBoe00s7q+ZRz9k2yta465U31Z3fnxk7bXAnndTxAswhzxkr6A=
X-Gm-Gg: AZFdTZddBinQ/JR8po1SuVsaKTSLW19G+cEUFB0P6sw9+uZpLtn4rOltV2MQvLN9ke2
	/LiNrATgNS4o6wTUs8IUkK0a39KemB5/lYCFGUmF2JBv3nmMqCQWr9Uypuuz/k8EcFlg0I1P7wv
	2CIBUQ+LKhqL36uFiAYFDYXB9tUEmVg12biwm05eEDxwcWp3ylHcfx92QAuBQ6fJ0W0WinpBKyf
	DMZ1Jx/c0wilSaycJg12GrsvS0kRuJmJhwZgPMFTV1r2sWXJxRQ0To8szozc6mL8D4TAsjCvTfX
	K1wfM8uvp3oYva7vfObNs5O33loO/1uln5w/AnhEEk71GKCvzi7miMf0MagvoaFVerpeUY8oyrC
	lme4zJOm9XyO0FsflFkAKdT3bMUVCzB3QuZO0HdTQXX7zpbAMYgkphCCW8DhJTjz4x1GSacSfhX
	aTRGlgTMy8S43mqcDdJC7L8sEzYT1yxndklsF4HMNeNAI8rP757M1lvxBcfMjq8S45y0qN1BRsC
	L/ZZeQfq/Alkucd03mnOJlsKTP45/qYn8b7m2fe7nI803Z4fWtBfhsi6e0PiTZjyiFM6aNRKa3r
	WjkSqjB1ujN6g68q0ABIIsDzi86HwKRfMqAsOK2W2ge5mDwRa2hfMQ9VaVPvwRcZZ5Kt80QTO10
	R8i9WTwRx6Vrq5qw30eX7aTZ3gVgsm2687T/E6deU9tdZRunfdfZt2IyovPAVE2LxzO4260LD2w
	YBjbyQok50YTmPb+H03pDx+i3b6d2ulBm37hLjW0aiUYIV/Tl979aRQqhqPHg8WpLyJD/zO5hgv
	sMYLpyuX0Hq3sDbp688gREDoLFQN3ugY0fLGztUvga9KeLCx1bgpmgkYX1WiRpvrZf+5CSrn6wO
	IP37MC8oEHNXqQk0/zqr4ce7Xg==
X-Received: by 2002:a05:7301:550b:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-387521e7a98mr4309221eec.33.1796453674102;
        Fri, 04 Dec 2026 22:54:34 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm24139220eec.18.2026.12.04.22.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:33 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH] nss: Upgrade 3.134 -> 3.135
Date: Fri,  4 Dec 2026 22:54:32 -0800
Message-ID: <20261205065432.1022825-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134105
Content-Type: text/plain; charset="utf-8"

Tightens TLS handshake state and record protection checks, rejects
trailing data after an OCSP responder key hash, makes
CERT_DupCertificate() return NULL when it cannot take a reference,
protects PK11SlotInfo token information with the token lock and fixes
dangling pointers found by a new sanitizer-based detector.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/nss/{nss_3.134.bb => nss_3.135.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/nss/{nss_3.134.bb => nss_3.135.bb} (99%)

diff --git a/meta-oe/recipes-support/nss/nss_3.134.bb b/meta-oe/recipes-support/nss/nss_3.135.bb
similarity index 99%
rename from meta-oe/recipes-support/nss/nss_3.134.bb
rename to meta-oe/recipes-support/nss/nss_3.135.bb
index d575178642..973704c757 100644
--- a/meta-oe/recipes-support/nss/nss_3.134.bb
+++ b/meta-oe/recipes-support/nss/nss_3.135.bb
@@ -33,7 +33,7 @@ SRC_URI = "https://ftp.mozilla.org/pub/security/nss/releases/${VERSION_DIR}/src/
            file://0006-Fix-nss-multilib-build-on-openSUSE-11.x-32bit.patch \
            file://0007-freebl-add-a-configure-option-to-disable-ARM-HW-cryp.patch \
            "
-SRC_URI[sha256sum] = "bb3b300b457f44da9a9486917c3b33bbc5935ae3cdf60aa759a6880889439c50"
+SRC_URI[sha256sum] = "47d7eee0f01d71180545ab3f20b55bbfafca7420ae764b2e0ef3cf5fbf93f819"
 
 UPSTREAM_CHECK_URI = "https://ftp.mozilla.org/pub/security/nss/releases/"
 UPSTREAM_CHECK_REGEX = "NSS_(?P<pver>\d+(\_\d+)+)"
