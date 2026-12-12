Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32495.1797073469734499722
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hBOSdZE9;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf36e63so2638786eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073469; x=1797678269; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BNG3K6zV6I3A3NZuwLGdvVp+iKL16RsF4CO81iKIYTs=;
        b=hBOSdZE96RqmN7L08p3c6H+KN+bFgdvOzMf9uGhxed+lMRIALRdiH+lkfY+ZLUt6sj
         2G6arCOS9yC1s+DHiWeE+Xku8qJVaM119zWiSW5xGJe/UooJcHgGpt6nipwHLv/W1K/z
         x6cHr69raluEDV3tddkfyF9bFHGtDgnp0gkHhSKgRqLA6sDhPU9F2lYtyv8yFP11cez9
         DtAgOrQr27K/e4V74ara3sjx8WHdkeLrYe/+RQ5qd+JVG2iFZ+gd/9BKzOWPTon1wJEg
         dqhbcFH+ZGlBf3laGre6N7UKF326Sz8vi43pGXpuejbDVNyFXkC4mFZRJROPocpZkE2O
         sAHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073469; x=1797678269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BNG3K6zV6I3A3NZuwLGdvVp+iKL16RsF4CO81iKIYTs=;
        b=uA+DDvCIF0QC3fqppMt9e3+N2jSo0UR27kgtvCwjiRQ4++LYHKKlj5s1b42Xmsj1wu
         5HsLX0hrq8jadFP87Y2x8MsZF8ZT9j/hZrqibvmLa2Owa1oc8I0QnLsB9MdFKv/GYqvf
         9MhnpPP9S4Znn9RP0mMGCkUfaelSpMyi5hzZ1Hx+BjjGWsm9i1VfhAWGbDoPRL6dHfvu
         acKCLcg+TiHyiG3YK7Tqy4cRgW1ApglVz2l5aPD5afwLBtT8m3fPST9PmcJ7UUIlaZzA
         VuFPRscw1SSmOGjrHLa0LMsx86ZHiTqT0CM80dugQcsJcC0WSWiujLFANWddTKp3v/Pw
         bEWg==
X-Gm-Message-State: AB4q+uGpCNbTJjb+7QlACuEhHjeqLwH+YKXUwql39jSFfoWi+ZcX9Ej5
	EhhE9FhWytzEXedD7KlIfy3P3B7ccR/yyLagQCEHBF2iV2F/aE2qw9s9jyeIVnjfTZo=
X-Gm-Gg: AZFdTZedy9nPMpLPosqNqOtxjIurHCG48sCzxHEVdpRtcaFdJ2ZNlEoKNUGS5zElLQP
	dNoIFfHzaFWhwLOYw3E/qLbBi7F+7A2XjJHTNCxGvP8lYtfF06dnXctsORKzridvDCSlL+5PdTI
	hCbo5pqjmWaYMBJ4EbXZoQ/p0csebj7+IEa2qjY+rqEtvFB6u9kUCm790AVvju5PlX65y3oqbQi
	yO12LU7fRE2f/8uZt/V07OgiMe+KvJmLweH+hhjw3UjRiN4+gzdIieOMZCFOPIBxHXj/18W51IY
	DEmWbWTX6vD5i/pbQjVAXDul5XG64bHoM4dn1o+oK74Z+t4sGtxhTBTpp7JqdjYJi8Gm5hPtgj3
	VhHj9KKlPhy5cF2sujfPu00tzeZDeP2YyXz72aKQDPgbg+JWGYgLcm28ilepXGc+SFvNZdccqov
	xfrvykByBygvqvlD6qaFmEFbK+9cGROkbJyHaNCjDKS3AZYHkfW5gG8UAmV93pvciuIdSqx6Je/
	e7aSfM2UrSJO/GXj7b5WM9KLeHKd1cxp2niHyHq95QRNgJGYomy58u3ozbC+mQo+nkdipSG4meO
	Xivh2xKRtqIA1q+t9gkYx5+IostMkN+9BxuLOTyYgwIm8ez1xegJfsFQByANrPM5UZ+sxnpUUGg
	0Qs/8wU5HQ6y5ZNv4BiWIEjxFp0Xh9GkVQTP1S1r/qeKxUzmiZBXjTPSIAlko+Jid3/bq8MFCLl
	hL9nQwhJgL6ghS9vwwQUJVK4w0zGZIxqvIRPpraNdDoBAZdRVxI1j0/3vlg79gg9VImA28hQzzk
	li49XcVfVmrsFEJGzaa/I2PN/+SzbB6jOwtrDq8m8KiMRyue/fidtnTBA5B9a8yat62AKaTkCHL
	V7kGjKjFyH+qVOT08VgucQ7I0vU=
X-Received: by 2002:a05:7300:f602:b0:387:1743:6bb7 with SMTP id 5a478bee46e88-389fc99043fmr593136eec.41.1797073468934;
        Sat, 12 Dec 2026 03:04:28 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm5814397eec.24.2026.12.12.03.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 3/5] hypopg: Upgrade 1.4.5 -> 1.4.6
Date: Sat, 12 Dec 2026 03:04:22 -0800
Message-ID: <20261212110424.3650877-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110424.3650877-1-khem.raj@oss.qualcomm.com>
References: <20261212110424.3650877-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134362
Content-Type: text/plain; charset="utf-8"

- prevent hypothetical indexes from exposing protected data
- fix a use after close in hypothetical index size estimation
- remove all hypothetical indexes during DISCARD ALL

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-dbs/hypopg/{hypopg_1.4.5.bb => hypopg_1.4.6.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-dbs/hypopg/{hypopg_1.4.5.bb => hypopg_1.4.6.bb} (91%)

diff --git a/meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb b/meta-oe/recipes-dbs/hypopg/hypopg_1.4.6.bb
similarity index 91%
rename from meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb
rename to meta-oe/recipes-dbs/hypopg/hypopg_1.4.6.bb
index a1fa8892ba..1688f05696 100644
--- a/meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb
+++ b/meta-oe/recipes-dbs/hypopg/hypopg_1.4.6.bb
@@ -8,6 +8,6 @@ LICENSE = "PostgreSQL"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=fd5e330374c6705d84fcf650c9daaa1b"
 
 SRC_URI = "git://github.com/HypoPG/hypopg.git;protocol=https;branch=REL1_STABLE;tag=${PV}"
-SRCREV = "9ab5c4fd3701b14ca3c996da360bba9fa5e9b970"
+SRCREV = "32e0f751ef2bda3fa94ad1385604bf50b968d6f0"
 
 inherit ptest-pgxs
